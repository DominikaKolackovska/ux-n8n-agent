create table if not exists ux_issues (
  id serial primary key,
  product text,
  screen text,
  symptom text,
  root_cause text,
  recommendation text,
  metric text,
  created_at timestamptz default now()
);
