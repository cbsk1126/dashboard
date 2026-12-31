-- 작성일: 2026년 12월 24일
-- 행복천 앱 대시보드 Supabase 설정
-- Supabase 대시보드 > SQL Editor에 전체를 붙여 넣고 Run 하세요.
-- 기존 reels_records 테이블은 건드리지 않고, dashboard_apps 테이블만 새로 만듭니다.

create extension if not exists pgcrypto;

create table if not exists public.dashboard_apps (
  id text primary key,
  num text not null default '',
  emoji text not null default '🧩',
  category text not null default '기타',
  title text not null,
  description text not null default '',
  url text not null,
  added_date date not null default current_date,
  maker text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.dashboard_apps enable row level security;

drop policy if exists "dashboard_apps_public_read" on public.dashboard_apps;
drop policy if exists "dashboard_apps_authenticated_insert" on public.dashboard_apps;
drop policy if exists "dashboard_apps_authenticated_update" on public.dashboard_apps;
drop policy if exists "dashboard_apps_authenticated_delete" on public.dashboard_apps;

-- 조회는 누구나, 추가·수정·삭제는 로그인한 사용자(authenticated)만 가능합니다. (anon 쓰기 금지)
create policy "dashboard_apps_public_read"
  on public.dashboard_apps for select
  to anon, authenticated
  using (true);

create policy "dashboard_apps_authenticated_insert"
  on public.dashboard_apps for insert
  to authenticated
  with check (true);

create policy "dashboard_apps_authenticated_update"
  on public.dashboard_apps for update
  to authenticated
  using (true)
  with check (true);

create policy "dashboard_apps_authenticated_delete"
  on public.dashboard_apps for delete
  to authenticated
  using (true);

-- 권한 부여
grant select on public.dashboard_apps to anon, authenticated;
grant insert, update, delete on public.dashboard_apps to authenticated;

-- 기본 앱 목록 (2026-12-29 app-14 해피 룩북 갤러리 · app-15·16 목구멍 삼겹살 POS·원격 열람 · 2026-12-30 app-17 HappyCheon 카드뉴스 · 2026-12-31 app-18 축하영상 만들기 추가 · 이미 같은 id가 있으면 건드리지 않음)
insert into public.dashboard_apps
  (id, num, emoji, category, title, description, url, added_date, maker)
values
  (
    'app-01', '01', '📋', '블로그·체험단',
    '블로그 체험단 관리',
    '신청한 매장부터 방문 완료까지 체험단 매장·마감일을 한곳에서 관리하는 CRM',
    'https://blogmanager-psi.vercel.app',
    '2026-12-13', null
  ),
  (
    'app-09', '09', '✍️', '블로그·체험단',
    '블로그 서식 정리기',
    '네이버 블로그 초안을 붙여 넣으면 문장 빈 줄·해시태그 정리를 한 번에 해 주는 도구',
    'https://happycheon.github.io/naver-blog-formatter/',
    '2026-12-16', '클로드'
  ),
  (
    'app-03', '03', '💡', '블로그·체험단',
    'AI-Studio 네이버 블로그 아이디어 메이트',
    '키워드만 넣으면 네이버 블로그 제목 5개와 글 구성을 AI로 설계해 주는 앱',
    'https://ai-studio2-ruddy.vercel.app',
    '2026-12-13', null
  ),
  (
    'app-10', '10', '🗓️', '일정·달력',
    '2027 만능 달력 (웹앱)',
    '닉네임만으로 여는 2027년 사진 달력 · 공휴일·메모·AI 배경 12장 · 피클 앱의 ‘2027 나만의 달력’ 미니앱과 같은 달력이에요',
    'https://cal-2027.web.app',
    '2026-12-17', null
  ),
  (
    'app-02', '02', '🗣️', '언어·학습',
    '한국어를 5개 언어로',
    '한국어를 영어·일본어·중국어·프랑스어·인도네시아어로 번역하고 한글 발음·음성 듣기',
    'https://cbsk1126.github.io/tr/',
    '2026-12-13', '코덱스'
  ),
  (
    'app-04', '04', '🏗️', '매장·홍보',
    '오픈노트 · 매장 공사 체크리스트',
    '삼겹살집 오픈 준비 및 매장 공사 항목을 빠짐없이 체크하는 관리 앱',
    'https://mgmsbychecklist.vercel.app',
    '2026-12-13', null
  ),
  (
    'app-05', '05', '🥓', '매장·홍보',
    '솥뚜껑 삼겹살 (전화·메뉴판)',
    '청주 솥뚜껑 삼겹살 홍보 페이지 · 바로 전화하기와 메뉴판 안내',
    'https://greenfood-iota.vercel.app',
    '2026-12-13', null
  ),
  (
    'app-06', '06', '📅', '매장·홍보',
    '솥뚜껑 삼겹살 (온라인 예약)',
    '청주 솥뚜껑 삼겹살 홍보 페이지 · 온라인 예약하기와 메뉴 살펴보기',
    'https://goodfood-beta.vercel.app',
    '2026-12-13', null
  ),
  (
    'app-08', '08', '🧳', '여행·게임',
    'm. 머물다 (여행지·주변 숙소)',
    '여행지 둘러보기 및 주변 숙소 예약 안내 페이지',
    'https://travel-plum-zeta.vercel.app',
    '2026-12-14', null
  ),
  (
    'app-07', '07', '⚫', '여행·게임',
    '컴퓨터 오목 대결',
    '가볍게 한 판 즐기는 사람 vs 컴퓨터 오목 게임',
    'https://omok-com-two.vercel.app',
    '2026-12-13', null
  ),
  (
    'app-12', '12', '📱', '콘텐츠·영상',
    '릴스 게시 기록',
    '네이버 쇼핑 커넥트 릴스를 올린 날짜·제목·제품·카테고리·링크·내용을 기록하는 앱',
    'https://bosikcheon.github.io/reels-record/',
    '2026-12-19', '다른 에이전트'
  ),
  (
    'app-13', '13', '🎬', '콘텐츠·영상',
    '영상 편집 공간',
    '9:16 세로 영상(토킹헤드·브이로그·나레이션)의 제목·자막·컷을 편집하는 공간',
    'https://cccbbbsss1126.github.io/webapps/video-editor/',
    '2026-12-23', '뮤즈'
  ),
  (
    'app-14', '14', '📸', '개인·앨범',
    '해피 룩북 갤러리',
    '로그인한 계정만 보는 비공개 아침 룩 · 저녁 해변 사진·동영상 앨범',
    'https://happycheon.github.io/lookbook/',
    '2026-12-29', null
  ),
  (
    'app-15', '15', '🧾', '매장·홍보',
    '목구멍 삼겹살 수라바야 · 매장 POS',
    '수라바야 목구멍 삼겹살 매장용 POS 테스트판 · 테이블·포장·주문·결제·마감',
    'https://happycheon.github.io/mokgumeong-pos/',
    '2026-12-29', '클로드'
  ),
  (
    'app-16', '16', '📊', '매장·홍보',
    '목구멍 삼겹살 · 원격 열람',
    '사장·원격 열람·세무 담당 계정별 매출·매입·마감·세금 원격 열람 (읽기 전용)',
    'https://happycheon.github.io/mokgumeong-pos/remote.html',
    '2026-12-29', '클로드'
  ),
  (
    'app-17', '17', '🖼️', '콘텐츠·영상',
    'HappyCheon 카드뉴스',
    '블로그 글·메모나 AI 요청문으로 카드를 만들고 색·무늬·사진·스티커로 꾸며 이미지·PDF·영상으로 내보내는 카드뉴스 제작 앱',
    'https://cccbbbsss1126.github.io/happycheon-cardnews/',
    '2026-12-30', null
  ),
  (
    'app-18', '18', '🎉', '콘텐츠·영상',
    '축하영상 만들기',
    '사진·동영상(또는 문구만)에 흐르는 문구·고정 문구·지시사항(풍선·꽃가루 등)·입체 효과·AI 음성을 넣어 축하영상을 만드는 웹앱 (넣은 파일은 기기 밖으로 나가지 않음)',
    'https://happycheon.github.io/celebration-video/',
    '2026-12-31', '클로드'
  )
on conflict (id) do nothing;
