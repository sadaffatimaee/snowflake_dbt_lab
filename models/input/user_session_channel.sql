-- models/input/user_session_channel.sql
-- Input model built as a CTE
with src as (
    select
        session_id as sessionId,
        user_id    as userId,
        channel    as channel
    from {{ source('raw', 'user_sessions') }}
)
select * from src
