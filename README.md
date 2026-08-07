# worklog-assistant

지식 저장소(제2의 두뇌) 체계를 여러 컴퓨터에 같은 모양으로 설치하기 위한 저장소.

## 설치

### AI 에이전트에게 시키기 (권장)

새 컴퓨터에서 Claude Code 등에 아래를 그대로 붙여넣는다. `<>` 두 군데만 채운다.

```
https://github.com/HOYUN-Y/worklog-assistant 클론하고
./install.sh <지식폴더 경로> 실행해줘.
그다음 memory/INDEX.md 의 1번(나·환경)과 3번(명명규칙) 섹션을 채워줘.
이 창고는 <무엇>을 담을 거야.
```

마지막 줄이 핵심이다. `install.sh`는 **빈 틀만** 깔아준다. 실제 값은
에이전트가 그 내용을 듣고 채울 때 생긴다.

2번(자료 지도)과 4번(질문 가이드)은 **지금 채우지 않는다.** 새 폴더에는
지도로 그릴 게 없다. 파일이 30~50개 쌓인 뒤에 이렇게 시킨다:

```
<지식폴더>를 훑어서 memory/INDEX.md 의 2번(자료 지도)과
4번(질문 가이드)을 실제 폴더 구조에 맞게 채워줘.
```

### 직접 하기

```bash
git clone https://github.com/HOYUN-Y/worklog-assistant && cd worklog-assistant
./install.sh ~/Documents/내창고
```

`<대상>/memory/INDEX.md`가 생긴다. 대괄호 부분을 손으로 채우면 끝.
이미 있으면 덮어쓰지 않는다.

## 쓰는 법

메모는 `memory/` 안에 하위 폴더 없이 파일 하나씩:

```
YYYY-MM-DD_종류_제목.md
```

종류는 4개까지만 (`회의록` / `메모` / `자료` / `결정`). 도메인에 맞게 갈아끼워도 되지만 개수는 지킨다.

AI에게는 "`memory/INDEX.md` 읽고 시작해줘"라고 하거나, 대상 폴더의 `AGENTS.md` 맨 위에 `@memory/INDEX.md` 한 줄을 넣어 자동 로드시킨다.

## 구성

| | |
|---|---|
| `install.sh` | 색인 스캐폴딩 + `skills/` 아래 스킬을 `~/.claude/skills/`에 설치 |
| `templates/INDEX.md` | 도메인 중립 색인 틀 — 나·환경 / 자료 지도 / 명명규칙 / 질문 가이드 |
| `skills/` | 아직 없음. 자동화 스킬이 필요해지면 여기 넣는다 |
