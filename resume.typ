// 이력서. modules/는 portfolio.typ에서만 씁니다.
// 빌드: typst compile --font-path fonts resume.typ
// 글꼴: 한글 마루부리(fonts/, OFL), 영문 Libertinus Serif(Typst 내장)

#set document(title: "이력서 - 권기동", author: "권기동")
#set page(paper: "a4", margin: (x: 1.7cm, top: 1.4cm, bottom: 1.3cm))
#set text(font: ("Libertinus Serif", "MaruBuri"), 9.6pt, lang: "ko")
#set par(leading: 0.7em, spacing: 0.75em)
#set list(marker: [•], indent: 0.5em, body-indent: 0.55em, spacing: 0.88em)
// 한글 단어 중간에서 줄이 바뀌지 않게 합니다.
#show regex("\\S*[가-힣]\\S*"): it => box(it)
// 한글이 영문보다 커 보여서 크기를 맞춥니다.
#show regex("[가-힣]+"): set text(0.95em)

#show heading.where(level: 1): it => block(above: 1.35em, below: 0.75em, sticky: true)[
  #text(11.5pt, weight: "bold", it.body)
  #v(-0.75em)
  #line(length: 100%, stroke: 0.5pt)
]

#let entry(name, period, role, note, body) = block(above: 1.3em)[
  #block(sticky: true, below: 0.75em)[
    #text(10.8pt, weight: "bold", name) #h(1fr) #period \
    #role #h(1fr) #note
  ]
  #body
]

#let row(left, right) = block(spacing: 0.72em)[#left #h(1fr) #right]
#let skill(label, items) = block(spacing: 0.72em, grid(columns: (2.6cm, 1fr), strong(label), items))

// ─────────────────────────────────────────────

#align(center)[
  #text(22pt, weight: "bold", tracking: 0.12em)[권기동]
  #v(-0.6em)
  Gidong Kwon #h(0.5em) | #h(0.5em)
  #link("mailto:lucidfext@gmail.com")[lucidfext\@gmail.com] #h(0.5em) | #h(0.5em)
  #link("https://github.com/gidongkwon")[github.com/gidongkwon]
]

= 경력

#entry(
  [Pensive],
  [2025.08 – 2026.12],
  [Software Engineer (프리랜서 계약)],
  [대학용 AI 채점 서비스, 실리콘밸리 스타트업],
)[
  - OMR 채점 결과를 저장하는 데이터베이스 쿼리를 약 93% 줄임. 쿼리를 묶어 처리하고 중복 계산을 없애 서버 병목 해소
  - 스캔한 손글씨 시험지가 채점을 거쳐 교수 검토로 이어지는 기능을 Python 서버부터 React 화면까지 설계하고 개발
  - 네트워크가 끊겨도 학생이 쓰던 답안을 잃지 않게 함. 답안을 브라우저에 보관했다가 다시 연결되면 전송하는 자동 저장 구현
  - 웹앱의 TanStack Start 전환을 맡아 서버 렌더링 도입. 이후 데이터 요청 구조를 바꿀 때 전후 결과를 자동으로 비교해 검증
  - 교수가 답안 위에 바로 표시하며 채점하는 주석, 루브릭, 펜 입력 개발. 키보드 조작 범위를 넓혀 접근성 개선
  - 손글씨로 답안지의 학생을 찾는 인식 모델을 정확도와 비용 기준으로 비교 평가해 교체할 모델 선정
  - 고객 문의에 대한 답변 초안을 작성하는 AI 도구를 개발해 지원 업무의 반복 작업을 줄임
  - 코드를 푸시하기 전에 리뷰에서 나올 지적을 미리 점검하는 AI 도구 개발
]

#entry(
  [데브시스터즈],
  [2018.03 – 2020.10],
  [클라이언트 엔지니어],
  [쿠키런: 킹덤],
)[
  - Unity Cache Server를 구축해 엔지니어, 아트, 기획팀이 쓰는 프로젝트의 최초 로딩을 10분 이상에서 2분 이내로 단축
  - 기획자가 프로그래머를 거치지 않고 엑셀 데이터로 캐릭터 스킬을 만들고 실험할 수 있는 시스템의 토대 구현
  - Unity 에디터를 확장한 맵툴을 만들어 외부 툴 없이 프로젝트 안에서 맵을 제작하고 편집할 수 있게 함
  - 전투 파트에서 캐릭터 스킬과 버프·디버프, 여러 캐릭터가 대형을 바꾸며 달리는 실시간 이동 시스템 개발
]

= 프로젝트

#entry(
  [aya.gg],
  [2021.01 – 2024.01],
  [프런트엔드 개발, UI/UX 디자인 (2인 팀)],
  [게임 이터널 리턴 전적 검색·통계 사이트],
)[
  - 3년간 누적 활성 세션 약 236만 회를 기록한 서비스를 2인 팀으로 개발하고 운영. UI/UX 디자인 전체와 통계 차트를 제외한 프런트엔드 전체 담당
  - 이터널 리턴 본 게임에 거의 같은 UX로 도입된 루트 시뮬레이터를 설계하고 개발. 원하는 아이템을 고르면 지역 방문 순서를 계산해 지도에 표시
  - 첫 접속 FCP를 10초에서 1.5초 이내로 85% 이상 단축. 과도한 hydration 데이터를 없애고, CDN을 거치던 서버 간 통신을 직접 연결로 변경
  - 지도 경로의 크기 동기화를 ResizeObserver 대신 SVG와 CSS transform으로 처리해 모바일 입력 지연과 화면 끊김 개선
  - 프랑스 사용자의 메일을 계기로 프랑스어를 추가해 3개 언어로 서비스 확대
]

= 기술

#skill[언어][TypeScript, Python, C\#]
#skill[프런트엔드][React, TanStack Start, TanStack Query, Next.js, Jotai, Tailwind CSS, Radix UI]
#skill[서버·인프라][FastAPI, PostgreSQL, Cloudflare Workers]
#skill[게임][Unity, Spine]

= 학력

#row[*서울과학기술대학교* 컴퓨터공학과 졸업][2016.03 – 2025.02]
#row[*선린인터넷고등학교* 웹운영과 졸업][2013.03 – 2016.02]

= 활동

#row[선린인터넷고등학교 해커톤·경진대회 게임 부문 심사위원][2022 – 2024]
#row[컴공인의 밤 발표: 게임업계 경험][2023]
#row[컴퓨터공학과 게임개발 동아리 PLUM 유니티 스터디 리더][2022, 2023]
