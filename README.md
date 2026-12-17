# 행운로또 (Lucky Lotto)

버튼 한 번으로 로또 번호(1~45 중 6개)를 자동으로 뽑아 주는 웹 앱.
황금 행운공 추첨 애니메이션과 네잎클로버 효과가 들어 있어요.

- 설치/빌드 없음: `index.html` 하나로 동작 (정적 사이트)
- 난수: `crypto.getRandomValues` (편향 없는 무작위)
- 선택 기능: Supabase에 뽑은 번호를 기록하고 "많이 뽑힌 번호 TOP 6" 표시
  1. Supabase SQL Editor에서 `supabase/schema.sql` 실행
  2. `index.html` 상단의 `SUPABASE_URL`, `SUPABASE_ANON_KEY`(publishable 키) 입력

재미로 즐기는 무작위 번호이며 당첨을 보장하거나 예측하지 않습니다.
