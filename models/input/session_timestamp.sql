-- models/input/session_timestamp.sql
-- Input model built as a CTE
with events as (
    select
        session_id as sessionId,
        event_type as eventType,
        event_ts   as eventTs
    from {{ source('raw', 'session_events') }}
),
per_session as (
    select
        sessionId,
        min(case when eventType = 'start' then eventTs end) as start_ts,
        max(case when eventType = 'end'   then eventTs end) as end_ts
    from events
    group by sessionId
)
select * from per_session
