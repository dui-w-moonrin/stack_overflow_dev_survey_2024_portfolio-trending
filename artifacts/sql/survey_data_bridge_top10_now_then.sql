create schema if not exists analytics;

drop table if exists analytics.survey_data_bridge_top10_now_then;

create table analytics.survey_data_bridge_top10_now_then as
with tech_label_map as (
  select * from (values
    ('html_css', 'HTML/CSS'),
    ('bash_shell_all_shells', 'Bash/Shell (all shells)'),
    ('c_2', 'C++'),
    ('c_3', 'C#'),
    ('objective_c', 'Objective-C'),
    ('visual_basic_net', 'Visual Basic (.Net)'),
    ('f', 'F#'),
    ('node_js', 'Node.js'),
    ('next_js', 'Next.js'),
    ('vue_js', 'Vue.js'),
    ('nuxt_js', 'Nuxt.js'),
    ('asp_net_core', 'ASP.NET Core'),
    ('amazon_web_services_aws', 'Amazon Web Services (AWS)'),
    ('microsoft_azure', 'Microsoft Azure'),
    ('google_cloud', 'Google Cloud')
  ) as t(slug, tech)
),
unpivot as (
  select
    w."ResponseId"::bigint as "ResponseId",
    case
      when k like 'language%' then 'language'
      when k like 'database%' then 'database'
      when k like 'platform%' then 'platform'
      when k like 'webframe%' then 'webframe'
    end as category,
    case
      when k like '%haveworkedwith__%' then 'have'
      when k like '%wanttoworkwith__%' then 'want'
    end as status,
    regexp_replace(k, '^.*__', '') as slug,
    (v)::int as flag
  from analytics.survey_data_clean_wide w
  cross join lateral jsonb_each_text(to_jsonb(w)) as e(k, v)
  where
    k ~ '^(languagehaveworkedwith|languagewanttoworkwith|databasehaveworkedwith|databasewanttoworkwith|platformhaveworkedwith|platformwanttoworkwith|webframehaveworkedwith|webframewanttoworkwith)__'
    and v in ('0','1')
),
top10 as (
  -- ใช้ table ที่สร้างจากส่วน A
  select
    lower("group") as category,
    lower(stage) as status,
    tech
  from analytics.tech_top10_for_cognos
),
unpivot_labeled as (
  select
    u."ResponseId",
    u.category,
    u.status,
    coalesce(m.tech, initcap(replace(u.slug, '_', ' '))) as item,
    u.flag
  from unpivot u
  left join tech_label_map m on m.slug = u.slug
)
select
  ul."ResponseId",
  ul.category,
  ul.status,
  ul.item
from unpivot_labeled ul
join top10 t
  on t.category = ul.category
 and t.status   = ul.status
 and t.tech     = ul.item
where ul.flag = 1;
