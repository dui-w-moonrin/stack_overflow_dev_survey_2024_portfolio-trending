-- =========================
-- 0) Setup (optional)
-- =========================
create schema if not exists analytics;

-- =========================
-- 1) Helper: normalize tech label (slug -> display)
--    IMPORTANT: จะมี "บางตัว" ที่ต้อง map พิเศษ (เช่น c_2 = C++, html_css = HTML/CSS)
-- =========================
with tech_label_map as (
  select * from (values
    -- common special cases (language)
    ('html_css', 'HTML/CSS'),
    ('bash_shell_all_shells', 'Bash/Shell (all shells)'),
    ('c_2', 'C++'),
    ('c_3', 'C#'),
    ('objective_c', 'Objective-C'),
    ('visual_basic_net', 'Visual Basic (.Net)'),
    ('f', 'F#'),

    -- common special cases (platform/webframe)
    ('node_js', 'Node.js'),
    ('next_js', 'Next.js'),
    ('vue_js', 'Vue.js'),
    ('nuxt_js', 'Nuxt.js'),
    ('react', 'React'),
    ('angular', 'Angular'),
    ('asp_net_core', 'ASP.NET Core'),

    -- common special cases (platform/cloud)
    ('amazon_web_services_aws', 'Amazon Web Services (AWS)'),
    ('microsoft_azure', 'Microsoft Azure'),
    ('google_cloud', 'Google Cloud')
  ) as t(slug, tech)
),

-- =========================
-- 2) Unpivot flags from wide table
--    - key pattern: <source_column>__<slug>
-- =========================
unpivot as (
  select
    w."ResponseId"::bigint as "ResponseId",
    -- source column group (lowercase)
    case
      when k like 'languagehaveworkedwith__%' then 'LanguageHaveWorkedWith'
      when k like 'languagewanttoworkwith__%' then 'LanguageWantToWorkWith'
      when k like 'databasehaveworkedwith__%' then 'DatabaseHaveWorkedWith'
      when k like 'databasewanttoworkwith__%' then 'DatabaseWantToWorkWith'
      when k like 'platformhaveworkedwith__%' then 'PlatformHaveWorkedWith'
      when k like 'platformwanttoworkwith__%' then 'PlatformWantToWorkWith'
      when k like 'webframehaveworkedwith__%' then 'WebframeHaveWorkedWith'
      when k like 'webframewanttoworkwith__%' then 'WebframeWantToWorkWith'
    end as source_column,

    -- group/stage for Cognos
    case
      when k like 'language%' then 'Language'
      when k like 'database%' then 'Database'
      when k like 'platform%' then 'Platform'
      when k like 'webframe%' then 'Webframe'
    end as "group",
    case
      when k like '%haveworkedwith__%' then 'Have'
      when k like '%wanttoworkwith__%' then 'Want'
    end as stage,

    -- slug = part after "__"
    regexp_replace(k, '^.*__', '') as slug,

    -- flag value (0/1)
    (v)::int as flag
  from analytics.survey_data_clean_wide w
  cross join lateral jsonb_each_text(to_jsonb(w)) as e(k, v)
  where
    -- keep only 8 sources that we use in dashboards
    k ~ '^(languagehaveworkedwith|languagewanttoworkwith|databasehaveworkedwith|databasewanttoworkwith|platformhaveworkedwith|platformwanttoworkwith|webframehaveworkedwith|webframewanttoworkwith)__'
    and v in ('0','1')
),

-- =========================
-- 3) Aggregate counts + rank top 10
-- =========================
agg as (
  select
    "group",
    stage,
    source_column,
    slug,
    sum(flag)::bigint as respondent_count
  from unpivot
  group by 1,2,3,4
),
ranked as (
  select
    "group",
    stage,
    source_column,
    slug,
    respondent_count,
    dense_rank() over (
      partition by "group", stage
      order by respondent_count desc, slug asc
    ) as rank
  from agg
)

-- =========================
-- 4) Materialize table: tech_top10_for_cognos
-- =========================
drop table if exists analytics.tech_top10_for_cognos;

create table analytics.tech_top10_for_cognos as
select
  r."group",
  r.stage,
  r.source_column,
  coalesce(m.tech, initcap(replace(r.slug, '_', ' '))) as tech,
  r.respondent_count,
  r.rank
from ranked r
left join tech_label_map m
  on m.slug = r.slug
where r.rank <= 10
order by r."group", r.stage, r.rank;
