# 공개 데모 배포 (무료)

링크만 누르면 누구나 쓸 수 있는 시연용 배포입니다. 비용 0원, API 키 없음(템플릿 AI).

## 현재 배포 (2026-12-13)

- 화면: https://twin-caravan.vercel.app (Vercel 프로젝트 `twin-caravan`, hoya0328)
- 백엔드: https://twin-caravan-backend.onrender.com (Render Blueprint `twin-caravan`, `deploy` 브랜치)
- 두 곳 모두 GitHub 앱 없이 연결해서 **push해도 자동 배포되지 않습니다.**
  - 백엔드 반영: Render → 서비스 → **Manual Deploy → Deploy latest commit**
  - 화면 반영: `frontend` 폴더에서 `npx vercel deploy --prod` (이 PC에 CLI 로그인·프로젝트 연결 완료)

| 부분 | 호스팅 | 저장소 · 브랜치 |
|---|---|---|
| 화면 (frontend) | Vercel Hobby | `hoya0328/frontend` · `main` (코드 수정 없음) |
| backend + AI | Render Free 웹 서비스 1개 | `hoya0328/backend` · `deploy` |

- `render.yaml`이 서비스를 정의합니다. `scripts/render-build.sh`가 AI 저장소를 고정 커밋으로 받아 오고, `scripts/render-start.sh`가 AI를 `127.0.0.1:8001`(외부 비공개)에, 백엔드를 Render의 `$PORT`에 띄웁니다.
- 데이터는 컨테이너 안 SQLite라 **재배포·재시작하면 처음 상태로 초기화**됩니다. 시연에는 이게 리셋 버튼 역할을 합니다.
- 방문자 전원이 같은 데모 데이터를 공유합니다.

## 1. Render (백엔드 + AI)

1. https://render.com 에 GitHub 계정으로 가입
2. **New → Blueprint** → `hoya0328/backend` 선택, 브랜치 `deploy`
3. `FRONTEND_ORIGIN` 입력란은 일단 `http://localhost:5173` 으로 두고 **Apply**
4. 배포가 끝나면 서비스 주소 확인 (예: `https://twin-caravan-backend.onrender.com`)
5. `<주소>/health` 가 `{"ok":true}` 면 성공

## 2. Vercel (화면)

1. https://vercel.com 에 GitHub 계정으로 가입 (Hobby)
2. **Add New → Project** → `hoya0328/frontend` Import (Framework: Vite 자동 인식)
3. **Environment Variables**: `VITE_API_ORIGIN` = 1-4의 Render 주소 (끝에 `/` 없이)
4. **Deploy** → 화면 주소 확인 (예: `https://twin-caravan.vercel.app`)

## 3. 두 주소 연결

Render → 서비스 → **Environment** → `FRONTEND_ORIGIN` = 2-4의 Vercel 주소 (끝에 `/` 없이) → 저장하면 자동 재배포.
빠뜨리면 화면은 뜨지만 거래 요청이 CORS로 막힙니다.

Render 주소가 바뀌면 Vercel의 `VITE_API_ORIGIN`도 바꾸고 **Redeploy** 해야 합니다(빌드할 때 박히는 값).

## 4. 잠들지 않게 (UptimeRobot)

Render 무료 서비스는 15분간 요청이 없으면 잠들고, 깨는 데 약 1분 걸립니다.

1. https://uptimerobot.com 무료 가입
2. **New Monitor** → HTTP(s) → URL `<Render 주소>/health` → 간격 5분
3. 시연이 끝나면 모니터 삭제

외부 서비스가 접속하므로 PC가 꺼져 있어도 됩니다. 서버 하나를 한 달 켜 둬도 무료 한도(월 750시간) 안입니다.

## 5. 시연 전 점검

- [ ] 화요일까지 Vercel 링크로 판매자 등록 → 구매자 교환/구매 한 바퀴
- [ ] 시연 직전 데이터 초기화: Render → **Manual Deploy → Deploy latest commit**
- [ ] UptimeRobot 모니터가 Up 상태인지
- [ ] 문제가 생기면: Render 대시보드 **Logs** 확인, 대체 수단으로 시연 영상 준비

## 제약 (2026-12 확인)

- Render Free: 15분 무요청 시 잠듦, 월 750 인스턴스 시간, 플랫폼이 수시로 재시작할 수 있음
- Vercel Hobby: 비상업용만, 함수 호출 월 100만 회(정적 화면은 해당 없음)
- AI 커밋을 바꾸려면 Render 환경변수 `AI_COMMIT`에 새 SHA를 넣고 재배포
