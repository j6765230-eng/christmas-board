# 🎄 모두학교 크리스마스 사진 + 소원 보드

| 파일 | 역할 |
|---|---|
| `board.html` | 갤러리 TV/모니터에 띄우는 보드 (1920×1080) |
| `upload.html` | 선생님들이 휴대폰으로 사진과 소원을 올리는 페이지 |
| `config.js` | Supabase 주소와 키, 제목, 넘김 속도 설정 (**여기만 고치면 돼요**) |
| `setup.sql` | Supabase에 한 번만 실행하는 초기 설정 |

설정 전에도 `board.html`을 열면 예시 사진으로 디자인을 확인할 수 있어요.

---

## 1단계. Supabase 만들기 (사진 저장소, 약 5분)

1. https://supabase.com 에 들어가서 **Start your project** → GitHub 계정으로 로그인
2. **New project** 클릭
   - Name: `christmas-board`
   - Database Password: 아무거나 길게 (따로 적어 두기)
   - Region: **Northeast Asia (Seoul)**
   - **Create new project** → 1~2분 기다리기
3. 왼쪽 메뉴 **SQL Editor** → `setup.sql` 내용을 통째로 붙여넣기 → **Run**
   - 아래쪽에 `Success. No rows returned`가 나오면 성공
4. 왼쪽 아래 **Project Settings** → **API Keys**(또는 **Data API**)에서 두 가지 복사
   - **Project URL**: `https://xxxx.supabase.co`
   - **Publishable key** (`sb_publishable_...`), 안 보이면 **anon public** 키

> ⚠️ `service_role` 키나 `secret` 키는 절대 쓰지 마세요. 웹페이지에 넣는 키는 공개용 키만 사용합니다.

## 2단계. config.js 채우기

```js
SUPABASE_URL: "https://xxxx.supabase.co",
SUPABASE_KEY: "sb_publishable_xxxxxxxx",
```

제목(`TITLE`), 부제목(`SUBTITLE`), 사진 넘김 시간(`SLIDE_SECONDS`)도 여기서 바꿀 수 있어요.

## 3단계. GitHub Pages에 올리기

1. GitHub에서 **New repository** → 이름 `christmas-board` → **Public** → Create
2. **Add file → Upload files** → 폴더 안 파일 4개(`board.html`, `upload.html`, `config.js`, `setup.sql`)를 끌어다 놓기 → **Commit changes**
3. 저장소 **Settings → Pages**
   - Source: **Deploy from a branch**
   - Branch: **main** / **/(root)** → **Save**
4. 1~2분 뒤 주소가 생겨요.
   - 갤러리 보드: `https://내아이디.github.io/christmas-board/board.html`
   - 업로드 페이지: `https://내아이디.github.io/christmas-board/upload.html`

보드 오른쪽 QR 코드는 업로드 페이지 주소로 자동 연결돼요.

## 4단계. 갤러리에 띄우기

- 갤러리 PC에서 크롬으로 `board.html` 열기 → **F11**(전체화면)
- 화면 크기가 달라도 1920×1080 비율로 자동으로 맞춰져요.
- 새 사진이 승인되면 30초 안에 반영되고, 바로 다음 차례에 먼저 나와요.

## 5단계. 승인하기 (정보부)

올라온 소원은 처음에 **미승인** 상태라 보드에 안 보여요.

1. Supabase → **Table Editor** → `wishes` 테이블
2. 사진을 확인하려면 **Storage → photos**에서 날짜 폴더를 열어 보기 (`photo_path`와 같은 이름)
3. 괜찮으면 `approved` 칸을 **TRUE**로 바꾸고 **Save**
4. 내리고 싶으면 다시 **FALSE**로, 완전히 지우려면 행 삭제 + Storage에서 사진 삭제

> 승인 없이 바로 뜨게 하려면 `setup.sql` 맨 아래 (선택) 부분의 주석을 풀고 한 번 더 실행하세요.

## 알아 두면 좋은 점

- **사진 크기**: 업로드할 때 휴대폰에서 자동으로 긴 변 1600px로 줄여서 올라가요. (한 장 약 300~600KB)
- **개인정보**: 업로드 주소를 아는 사람은 누구나 올릴 수 있지만, 승인 전에는 보드에 나오지 않아요. 학생 얼굴이 나온 사진은 게시 동의를 확인한 뒤 승인해 주세요. 행사가 끝나면 Supabase 프로젝트를 삭제하면 사진도 모두 정리돼요.
- **무료 플랜**: 일정 기간 사용이 없으면 프로젝트가 일시 정지될 수 있어요. 대시보드에서 **Restore**를 누르면 다시 켜져요.
- **글자 수**: 소원은 60자까지 입력돼요. 길수록 보드에서 글씨가 조금 작아져요.
