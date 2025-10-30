-- models/output/session_summary.sql
-- Output model combining inputs
with sessions as (
    select * from {{ ref('user_session_channel') }}
),
timing as (
    select * from {{ ref('session_timestamp') }}
)
select
    s.sessionId,
    s.userId,
    s.channel,
    t.start_ts,
    t.end_ts,
    datediff('second', t.start_ts, t.end_ts) as session_duration_seconds
from sessions s
left join timing t
  on s.sessionId = t.sessionId
