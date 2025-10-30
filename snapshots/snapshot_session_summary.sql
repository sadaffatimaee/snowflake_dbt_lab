-- snapshots/snapshot_session_summary.sql
{% snapshot snapshot_session_summary %}
{{
  config(
    target_database = target.database,
    target_schema   = 'SNAPSHOTS',
    strategy        = 'check',
    unique_key      = 'sessionId',
    check_cols      = 'all'
  )
}}
select * from {{ ref('session_summary') }}
{% endsnapshot %}
