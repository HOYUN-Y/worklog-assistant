# worklog-assistant

지식 저장소(제2의 두뇌) 체계를 여러 컴퓨터에 같은 모양으로 설치하기 위한 저장소.

## 설치

```bash
git clone <이 저장소> && cd worklog-assistant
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
