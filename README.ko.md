<div align="center">

<a href="https://tybre.md/ko"><img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/icon.png" width="96" height="96" alt="Tybre.md" /></a>

# Tybre.md

### 프로젝트와 문서, 터미널, AI 팀원이 한 창에 모입니다.

macOS와 Windows. 개인은 무료입니다.

[웹사이트](https://tybre.md/ko) · [내려받기](#설치) · [휴대폰 앱](https://tybre.md/ko/mobile) · [블로그](https://tybre.md/ko/blog) · [회사에서 쓰기](https://tybre.md/ko/enterprise)

[![내려받기](https://img.shields.io/github/v/release/Hyunki6040/tybre-md-releases?label=%EB%82%B4%EB%A0%A4%EB%B0%9B%EA%B8%B0&color=4A7FBF)](https://github.com/Hyunki6040/tybre-md-releases/releases/latest)
[![지원](https://img.shields.io/badge/%EC%A7%80%EC%9B%90-macOS%20%7C%20Windows-555)](#설치)
[![라이선스](https://img.shields.io/badge/%EB%9D%BC%EC%9D%B4%EC%84%A0%EC%8A%A4-%EA%B0%9C%EC%9D%B8%EC%9A%A9-555)](./LICENSE)

[English](./README.md) · **한국어** · [Español](./README.es.md) · [中文](./README.zh.md)

<br />

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/document-ko.png" alt="가운데에 마크다운 문서, 왼쪽에 프로젝트 파일, 오른쪽에 Claude Code가 도는 터미널이 있는 화면" width="880" />

<sub>0.2.14 베타를 예시 프로젝트로 찍은 화면입니다.</sub>

</div>

## 할 수 있는 일

- **마크다운으로 쓰기**: 서식이 보이는 상태로 쓰고, 커서를 둔 곳에서만 마크다운 기호가 나타납니다. 파일은 쓰던 폴더에 일반 `.md`로 남습니다.
- **같은 창의 터미널**: 문서 옆에서 Claude Code, Codex, git을 실행합니다. 터미널은 프로젝트마다 따로 있습니다. 화면에 없는 터미널이 한 시간 동안 조용하면 쉬고, 누르면 같은 폴더와 대화로 돌아옵니다.
- **AI에게 일 맡기기**: 문단을 고르고 메모를 달아 보냅니다. 따로 바꾸지 않으면 AI는 파일을 고치기 전에 먼저 묻습니다.
- **누가 기다리는지 보기**: 모든 프로젝트의 승인 요청과 도착한 보고, 안 읽은 대화가 홈 맨 위 한 줄에 모입니다.
- **링크와 그래프**: `[[링크]]`와 백링크, 노트 그래프가 기본으로 들어 있습니다.
- **폴더를 표로 보기**: 문서에 날짜, 상태, 별점을 적고 폴더를 표로 봅니다.
- **하던 자리 그대로**: 앱을 다시 열면 프로젝트와 탭이 돌아옵니다. `Ctrl+1`부터 `Ctrl+9`로 프로젝트를 바꿉니다.

## AI가 묻고, 내가 정합니다

답이 필요한 작업에는 "확인 필요"가 붙습니다. 옆에 열린 문서를 읽어 보고 수정을 허용하면 됩니다.

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/approval-ko.png" alt="AI 작업이 출시 계획.md를 고쳐도 되는지 묻고, 옆에 그 문서가 열려 있는 화면" width="880" />

## 노트가 이어진 모양

문서는 점, 링크는 선입니다. 목록에서 다른 프로젝트를 켜면 함께 보입니다.

<img src="https://raw.githubusercontent.com/Hyunki6040/tybre-md-releases/main/assets/graph-ko.png" alt="한 프로젝트에서 서로 연결된 노트들의 그래프" width="880" />

## 설치

### macOS

터미널을 열고 붙여 넣습니다.

```bash
curl -fsSL https://tybre.md/install.sh | bash
```

Apple Silicon과 Intel을 모두 지원합니다.

### Windows

PowerShell에서:

```powershell
irm https://tybre.md/install.ps1 | iex
```

명령 프롬프트에서:

```batch
curl -fsSL https://tybre.md/install.cmd -o install.cmd && install.cmd && del install.cmd
```

내 계정에 64비트 버전을 설치합니다. 관리자 권한이 필요 없습니다.

### 파일로 받기

모든 버전은 [릴리즈](https://github.com/Hyunki6040/tybre-md-releases/releases) 페이지에 있습니다.

| 컴퓨터 | 파일 |
| --- | --- |
| macOS, Apple Silicon | `Tybre.md_*_aarch64.dmg` |
| macOS, Intel | `Tybre.md_*_x64.dmg` |
| Windows, 64비트 | `Tybre.md_*_x64-setup.exe` |

## 휴대폰에서 쓰기

휴대폰에서 승인 요청에 답하고, 내 컴퓨터의 파일과 터미널을 엽니다. 휴대폰 앱은 컴퓨터의 Tybre에 연결해서 씁니다.

- **Android**: [APK 내려받기](https://github.com/Hyunki6040/tybre-md-releases/releases/download/mobile/Tybre.apk). Google Play에는 없습니다.
- **iPhone**: Mac이나 Linux 컴퓨터의 Tybre가 케이블로 설치합니다.

[설치와 연결 방법](https://tybre.md/ko/mobile)

## 업데이트

Tybre는 켤 때 새 버전을 확인해 설치합니다. 쓰는 중에 새 버전이 나오면 알림에서 "지금 업데이트"를 누르세요. 새 기능을 먼저 써 보려면 설정에서 업데이트 채널을 베타로 바꿉니다.

## 내 파일과 AI

문서는 내 컴퓨터에 저장됩니다. 동기화와 공유, 휴대폰 연결은 직접 켤 때만 시작됩니다. AI에게 맡긴 내용은 고르신 AI 회사로 전송됩니다. Claude, Codex 같은 AI 도구는 각 회사가 만든 별도 프로그램입니다.

## 라이선스

개인이 비상업 목적으로 쓰면 무료입니다. Tybre.md는 오픈소스가 아니며, 이 저장소에는 배포 파일과 설치 스크립트가 있습니다. 회사에서 쓰려면 [회사용 안내](https://tybre.md/ko/enterprise)를 봐 주세요. 전체 조건은 [LICENSE](./LICENSE)에 있습니다.

한국의 Intense Lab이 만듭니다. [tybre.md](https://tybre.md/ko)
