-- 방문이 없는 시간에도 수집·채점·썸네일이 돌도록 DB가 15분마다 자가 치유 틱을 부른다.
-- GitHub Actions 스케줄(30분 설정)은 실제로 6~9시간에 한 번만 울려, 방문이 끊기면 그 사이가 통째로 빈다
-- (12/7: 11:44 이후 6시간 공백). 틱은 비밀 없이 열려 있고, 밀린 단계가 없으면 아무 일도 하지 않는다.
create extension if not exists pg_cron;
create extension if not exists pg_net;

select cron.schedule(
  'newsroom-tick',
  '*/15 * * * *',
  $$select net.http_get(url := 'https://kbcinews.vercel.app/api/cron/tick', timeout_milliseconds := 8000)$$
);
