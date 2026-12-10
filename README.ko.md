# OmaLink

당신의 휴대폰을 Omarchy에 네이티브하게.

[English](README.md) · [繁體中文](README.zh-TW.md) · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · **한국어**

OmaLink는 KDE Connect를 기반으로 하는 Omarchy 테마 Shell 플러그인입니다. 웹 계정이나 클라우드 중계 없이 중요한 휴대폰 제어와 정보를 바에 바로 배치합니다. 선택적 실험 기능으로 이미 실행 중인 BlueFerry 백엔드에서 로컬 iPhone 기록을 읽을 수 있습니다.

## 기능

- 페어링됨, 오프라인, 페어링되지 않은 기기와 작업 가용성 및 연결 설정
- 연결된 휴대폰, 배터리, 충전 상태, 네트워크 유형, 신호 강도
- SMS/MMS/RCS 및 인증 앱 알림과 휴대폰에서 닫기
- 조정 가능한 알림 소스와, 패널 목록은 유지하면서 끌 수 있는 팝업
- 클릭하면 OmaLink 패널을 여는 일반 알림 팝업. 문자와 채팅은 발신자를 표시하며(예: "Rebecca의 새 메시지"), 일반 팝업에는 메시지 내용이 절대 표시되지 않습니다(내용은 패널에서 읽으세요)
- 인증 코드가 하나만 있는 새 알림 메시지는 해당 코드만 짧은 팝업에 표시하고 "코드 복사" 버튼을 제공합니다. 복사하면 클립보드가 민감한 항목으로 표시되어 Omarchy 클립보드 기록에서 제외됩니다. 알림 팝업을 끄면 이러한 팝업도 억제됩니다
- Android 15 이상은 일회용 코드가 포함된 문자를 KDE Connect에 전달하지 않으므로 코드가 컴퓨터에 도달하지 않습니다. OmaLink는 이런 메시지에 빈 내용 대신 "휴대폰에서 내용을 숨겼습니다"를 표시합니다
- 단일 "메시지" 받은편지함이 읽지 않은 문자와 해당 SMS 알림을 결합합니다. 휴대폰이 알림 내용을 가린 경우에도 마찬가지이며, 항목을 클릭하면 대화가 열립니다
- 패널에서 읽지 않은 메시지 지우기(KDE Connect는 휴대폰에서 대화를 읽음으로 표시할 수 없으므로 지우기는 로컬 동작입니다. 지운 스레드는 새 메시지가 올 때만 다시 나타납니다)
- 메시지 앱 알림에 빠른 답장
- 문자의 알림에서 바로 대화 열기
- 연락처 이름, 검색, 읽지 않음 상태를 갖춘 SMS 대화 목록
- 대화 읽기, 메시지 텍스트 복사, 답장 보내기, 새 메시지 시작
- MMS 사진 인라인 표시, 원본 크기 뷰어, 다운로드에 저장, 열기 동작. 동영상과 기타 첨부 파일은 기본 앱에서 엽니다
- 데스크톱 클립보드를 휴대폰으로 보내기
- 텍스트 또는 링크를 휴대폰으로 보내기
- 여러 로컬 파일을 선택하고 대상 미리보기를 확인한 뒤 제한된 한 배치로 제출
- 잃어버린 휴대폰 울리기
- 휴대폰의 재생 중 미디어 제어: 트랙, 아티스트, 앨범 아트와 재생/일시정지, 이전/다음, 탐색, 볼륨
- Omarchy 테마 전반의 네이티브 색상과 타이포그래피
- 메시지 창을 닫으면 지워지는 메모리 전용 메시지 캐시

## 실험적 iPhone 기록

BlueFerry를 별도로 설치, 페어링, 시작한 뒤 위젯 설정에서 **Experimental BlueFerry history**를 활성화하세요. 패널에 연결 및 저장소 상태가 표시되고, OmaLink에서 제한된 대화와 캐시된 연락처를 열 수 있습니다. 기록을 보는 것은 메시지를 보내거나 읽음으로 표시하지 않습니다. 이 옵션을 끄면 보기가 닫히고 캐시 내용이 지워집니다.

이는 BlueFerry가 로컬에서 관찰한 기록이며, 완전한 iPhone 아카이브도 아니고 선택한 KDE Connect 휴대폰과 연결된 것도 아닙니다. 이 통합에서는 보내기, 첨부 파일, 휴대폰 설정, 저장소 변경을 여전히 사용할 수 없습니다. 실험적이며 실제 iPhone 승인 테스트를 통과하지 않았습니다. [설정, 보존 및 호환성 가이드](docs/blueferry-setup.md)를 참조하세요.

## 요구 사항

- Omarchy 4.0 이상
- [KDE Connect](https://kdeconnect.kde.org/)가 설치된 Android 휴대폰
- Omarchy 컴퓨터의 `kdeconnect`, `jq`, `python-dbus`
- **이 기기 둘러보기** 파일 접근에 필요한 `sshfs`
- 인증 코드 복사에 필요한 `wl-clipboard`
- `bash`, `coreutils`, `util-linux`, `systemd`, `dbus`, `libnotify`, `xdg-utils`, `findutils`, `gawk`, `grep`, `sed`의 표준 Omarchy 도구

Qt와 Quickshell은 Omarchy에 포함됩니다. 텍스트와 메시징은 시스템 Python 인터프리터 `/usr/bin/python3`와 그 `dbus` 모듈을 사용하며, Arch의 `python-dbus`가 제공합니다. 가상 환경이나 mise Python은 이 런타임 의존성을 제공하지 않습니다. Node.js는 개발 테스트에만 필요합니다.

## 설치

OmaLink를 설치하고 활성화하세요:

```sh
omarchy plugin add https://github.com/btsouth/omalink.git --enable
```

누락된 의존 패키지를 설치하세요:

```sh
omarchy pkg add kdeconnect jq python-dbus sshfs
```

바에서 OmaLink를 열고 **페어링 열기**를 선택한 뒤 휴대폰의 KDE Connect에서 이 컴퓨터를 승인하세요. **기기 관리**와 휴대폰에서 원하는 플러그인을 활성화하세요. 메시징은 KDE Connect의 SMS 및 연락처 권한 안내를 따르세요. 알림 접근은 별도의 Android 설정입니다. 클립보드 동작에는 휴대폰 쪽 제스처가 필요할 수 있습니다. [KDE Connect 가이드](https://userbase.kde.org/KDEConnect)를 참조하세요.

두 기기가 서로 연결될 수 있어야 하며, 보통 같은 로컬 네트워크에 있어야 합니다. OmaLink는 스스로 패키지를 설치하지 않습니다.

## 파일 공유

휴대폰을 선택하고 **파일**을 누른 뒤 하나 이상의 파일을 선택하고 미리보기를 확인한 다음 **파일 보내기**를 누르세요. 파일을 선택하는 것만으로는 제출되지 않습니다. 휴대폰을 전환하거나 파일 공유 가용성이 사라지면 선택이 지워집니다. 제출된 요청은 원래 대상을 유지하며 자동으로 재시도되지 않습니다.

요청당 최대 32개의 읽을 수 있는 일반 파일, 총 8 GiB까지 허용됩니다. 폴더와 특수 파일은 거부됩니다. Unicode와 공백은 유지되며, 읽을 수 있는 일반 파일에 대한 명시적 심볼릭 링크는 허용됩니다. KDE Connect가 파일을 비동기로 열기 때문에 검증 후 파일이 바뀔 수 있습니다.

요청 성공은 KDE Connect가 배치를 수락했다는 뜻이며 파일이 도착했다는 뜻은 아닙니다. `shareUrls` API는 전체 발신 진행률, 완료 또는 취소를 제공하지 않습니다. 결과는 KDE Connect와 휴대폰에서 확인하세요. 결과가 불명확하면 중복을 피하기 위해 파일을 다시 선택하기 전에 확인하세요. OmaLink는 미리보기를 메모리에 유지하고 제출 시 지웁니다. 영구적인 전송 또는 경로 기록은 추가하지 않습니다. KDE Connect와 기본 선택기는 자체 캐시와 최근 파일 메타데이터를 관리합니다. 수신 전송 활동은 아직 OmaLink에 표시되지 않습니다. 끌어다 놓기는 보류되었습니다. 파일 선택기를 사용하세요.

체크아웃에서 명시적 기기 ID와 로컬 절대 경로를 지정하려면:

```sh
bin/omalink-files DEVICE_ID '/absolute/path/first file.pdf' '/absolute/path/photo.jpg'
```

## 연결 설정 및 진단

패널 헤더에는 선택한 휴대폰과 그 연결, 배터리, 신호가 표시됩니다. KDE Connect가 여러 기기를 알고 있으면 휴대폰 목록에 최대 8대가 표시되며, 페어링된 오프라인 휴대폰과 발견되었지만 페어링을 기다리는 기기도 포함됩니다. 오프라인 휴대폰을 선택하면 해당 대상이 선택된 상태로 유지되며 다른 휴대폰으로 동작을 보내지 않습니다. 새 기기는 **기기 관리**에서 페어링하세요. OmaLink는 패키지, 방화벽, 네트워크 설정 또는 KDE Connect 플러그인 설정을 변경하지 않습니다.

패널 하단의 **설정**에는 선택한 휴대폰의 KDE Connect 플러그인이 지원하는 작업, 비활성화된 작업, 확인할 수 없는 작업이 표시됩니다. "사용 가능"은 페어링되고 연결 가능한 기기에 대해 로드되고 활성화된 플러그인을 백엔드가 보고한다는 뜻입니다. 휴대폰 권한이나 전송 성공을 증명하지는 않습니다. 실패하거나 오래된 상태에서는 작업이 일시중지됩니다.

Android 메시징이 계속 지원되는 메시징 경로입니다. KDE Connect가 설치된 iPhone은 다른 작업 집합을 제공할 수 있으며, 연결하는 동안 앱을 열어 두세요. [업스트림 iOS 제한](https://github.com/KDE/kdeconnect-ios/blob/master/README.md)이 백그라운드 동작을 설명합니다. BlueFerry 보내기와 Mac 메시징 통합은 계획된 작업입니다.

**진단**에는 백엔드 버전과 활성화된 백엔드(예: LAN 백엔드), 페어링/연결 가능성, 플러그인 상태가 포함된 선택 가능한 보고서가 표시됩니다. 휴대폰 이름과 ID, 주소, 연락처, 메시지 본문, 알림 텍스트, 미디어 제목, 파일 경로, 토큰은 포함되지 않습니다. 체크아웃에서 같은 제한된 보고서를 저장하려면:

```sh
bin/omalink diagnostics > omalink-diagnostics.json
```

진단은 메타데이터만 검사합니다. 누락된 휴대폰 권한은 알 수 없는 상태로 남으며, 데이터 부재로 추론하지 않습니다. 보고서에는 KDE Connect 로그가 포함되지 않습니다.

### Hyprland 문제 해결

- **휴대폰이 컴퓨터를 ping할 수 있는데 기기가 발견되지 않습니다.** Ping은 ICMP를 사용하지만 KDE Connect 검색은 LAN의 UDP/TCP 1716을 사용합니다. `kdeconnect-cli --list-backends`를 확인하고 LAN 백엔드가 활성화되어 있어야 합니다:

  ```sh
  kdeconnect-cli --enable-backend lan
  ```

- **이 기기 둘러보기가 실패하거나 빈 캐시 폴더가 열립니다.** 둘러보기는 `sshfs`로 휴대폰을 마운트하므로 설치하세요(`omarchy pkg add sshfs`). 마운트된 파일 시스템은 `/run/user/1000/<deviceId>`에 있습니다(`kdeconnect-cli -d <deviceId> --get-mount-point`). KDE Connect 앱은 `kdeconnect://` URL을 파일 관리자에 전달하지만, 이를 이해하는 것은 KIO 지원 관리자(Dolphin)뿐입니다. 다른 관리자를 사용하면 마운트 지점 경로를 직접 여세요.
- **원격 입력(휴대폰 터치패드/자이로)이 커서를 움직이지 않습니다.** KDE Connect는 Wayland에서 `org.freedesktop.portal.RemoteDesktop` 포털을 사용하지만 `xdg-desktop-portal-hyprland`는 아직 이를 구현하지 않았습니다. 저널에 `RemoteDesktop portal not authenticated`와 `No such interface "org.freedesktop.portal.RemoteDesktop"`이 표시됩니다. [hypr-kdeconnect-fix](https://github.com/gfhdhytghd/hypr-kdeconnect-fix) 같은 사용자 수준 브리지가 빈틈을 채웁니다. `~/.config/xdg-desktop-portal/hyprland-portals.conf`에서 RemoteDesktop만 그쪽으로 라우팅하고(`org.freedesktop.impl.portal.RemoteDesktop=hypr-kdeconnect`), `xdg-desktop-portal`과 KDE Connect를 다시 시작하세요.
- **프레젠터 포인터가 앱과 바를 가립니다.** 프레젠터 점은 전체 화면 창이며 Hyprland에서는 작업 공간 보기를 차지합니다. 대신 고정된 부동 오버레이로 유지하려면 이 규칙을 `~/.config/hypr/hyprland.lua`에 추가하고 Hyprland를 다시 로드하세요:

  ```lua
  o.window({ class = "^org\\.kde\\.kdeconnect\\.daemon$", title = "^KDE Connect Daemon$" },
    { float = true, pin = true, suppress_event = "fullscreen", no_focus = true,
      size = "monitor_w monitor_h", no_blur = true, no_anim = true, decorate = false })
  ```

## 제거

```sh
omarchy plugin remove omalink.phone
```

KDE Connect, 그 페어링, 캐시 파일은 그대로 유지됩니다. 선택적 OmaLink 읽지 않음 상태는 `~/.local/state/omalink`에 있습니다. 더 이상 필요하지 않으면 해당 디렉터리를 삭제하세요.

0.2.2 이전 버전은 `~/.config/kdeconnect.notifyrc`에 `Action=`이 있는 `[Event/notification]`을 추가할 수 있었습니다. 0.2.3은 이 파일을 변경하지 않습니다. OmaLink 제거 후 KDE Connect 팝업을 다시 원하면 해당 섹션을 확인하고 OmaLink가 추가한 빈 `Action=` 재정의를 제거하세요. 직접 설정한 항목은 유지하세요.

## 메시징 참고 사항

패널은 메시지와 알림을 위해 선택한 휴대폰을 기억합니다. 사용 가능한 휴대폰이 하나면 처음에 선택되며, 여러 대면 휴대폰 목록에서 해당 휴대폰 옆의 **사용**을 누르세요. 선택한 휴대폰의 연결이 끊겨도 다른 휴대폰으로 전환되지 않습니다. 선택한 ID와 마지막으로 알려진 이름은 위젯의 `shell.json` 설정에 저장됩니다. 휴대폰을 전환하면 보내지 않은 패널 공유/알림 답장 임시 저장이 지워집니다. 상태를 새로 고칠 수 없으면 작업이 일시중지되며, 사용할 수 없는 선택 휴대폰은 다시 연결되거나 다른 휴대폰을 선택할 때까지 계속 표시됩니다.

OmaLink는 KDE Connect의 Android 메시징 인터페이스를 사용합니다. SMS/MMS 대화 기록을 읽고, SMS 메시지를 보내고, 메시지에 첨부 파일이 있음을 표시할 수 있습니다. OmaLink는 아직 첨부 파일을 보내지 않으며 전체 RCS 대화도 제공하지 않습니다. KDE Connect의 데스크톱 메시징 API에는 첨부 파일 보내기 지원이 있지만 OmaLink는 그 워크플로를 구현하거나 검증하지 않았습니다.

메시지 기록은 필요할 때 휴대폰에 요청됩니다. OmaLink는 자체 클라우드 서비스나 영구 메시지 데이터베이스를 추가하지 않습니다.

보내기 상태는 각 발신 메시지 풍선 아래에 표시됩니다: **보내는 중**, **휴대폰 대기 중…**, **휴대폰 기록에 있음**, **휴대폰 확인**, **보내지 않음**. 상태를 클릭하면 세부 정보가 표시됩니다. 답장 편집기는 여러 줄을 지원하며 Enter로 보내고 Shift+Enter로 줄을 바꿉니다. 날짜 구분선이 이전 메시지를 구분합니다. 수신 메시지 이벤트는 열린 대화를 갱신하며 폴링은 대체 수단으로 유지됩니다. 이전 메시지를 읽어도 스크롤 위치가 유지되고 **최신 메시지 ↓**로 맨 아래로 돌아갑니다.

메시지는 **OmaLink 메시지**라는 일반 데스크톱 창으로 열립니다. 일반 창 컨트롤로 타일, 부동, 크기 조정, 고정할 수 있고 다른 앱을 사용하는 동안 열어 둘 수 있습니다. 같은 휴대폰에 대해 메시지를 다시 열면 기존 창이 앞으로 나오고 현재 대화, 임시 저장, 스크롤 위치가 유지됩니다. 넓은 창은 현재 스레드 옆에 대화 목록을 유지하고, 좁은 창은 한 번에 한 패널을 표시합니다. 메시지는 읽기 쉬운 비례 글꼴과 Omarchy 테마 색상, 간결한 컨트롤을 사용합니다. 타임스탬프는 바 시계의 12/24시간 설정을 따릅니다. 스레드를 전환하는 동안 최대 5개의 이전 대화 임시 저장이 메모리에 유지됩니다. 탐색 중에는 새 메시지 텍스트와 수신자도 메모리에 남습니다. 보내지 않은 임시 저장이 있는 상태로 닫으면 "계속 편집" 또는 "버리고 닫기"를 선택할 수 있습니다. 닫기를 확인하면 로컬 세션이 지워집니다.

SMS 알림과 읽지 않은 SMS 기록은 같은 "메시지" 섹션을 공유합니다. 발신자가 고유하게 정확히 일치하면 결합되고, 모호한 발신자는 별도로 표시됩니다. 알림이 해당 SMS 기록보다 먼저 나타날 수 있습니다. 다른 앱 알림은 자체 섹션을 유지합니다. 받은편지함 행을 지우면 OmaLink의 로컬 읽지 않음 상태가 지워지고 관련 휴대폰 알림 닫기가 요청됩니다. 행을 열어도 일치하는 대화가 성공적으로 로드된 후 같은 작업을 합니다. 로드 실패나 클릭한 메시지보다 오래된 기록은 해당 행을 사용 가능한 상태로 남깁니다.

요청은 제출, 백엔드 수락, 기록 관찰, 불명확한 결과를 구분합니다. 헬퍼 호출 성공은 수락을 뜻하며 전송을 뜻하지 않습니다. OmaLink는 30초 관찰 창에서 최대 6회 추가 기록 읽기를 합니다. 확인할 수 없으면 **사본 편집**으로 다른 전송을 준비하기 전에 휴대폰을 확인하세요. OmaLink는 자동으로 재시도하지 않습니다.

일치하는 발신 기록은 전송과 별도로 표시됩니다. 일치는 정확히 같은 텍스트, 시간, 이전에 로드한 대화 스냅샷을 사용합니다. 휴대폰 타임스탬프는 초 단위이므로 같은 데스크톱 전송 초만 허용되며, 이전에 관찰된 일치 기록은 계속 제외됩니다. KDE Connect는 여기서 대응하는 전송 ID를 제공하지 않습니다. 휴대폰에서 동시에 보낸 동일한 메시지는 모호하게 남고, 이전 스냅샷이 없는 새 대화나 보지 않은 대화는 확인되지 않은 상태로 남습니다. 최대 100개의 로컬 전송 기록이 창을 닫을 때까지 메모리에 남으며, 닫으면 지워지지만 이미 휴대폰에 제출된 전송은 취소되지 않습니다.

## 미디어 컨트롤

OmaLink는 패널에 휴대폰의 활성 미디어 플레이어를 표시하고 재생/일시정지, 이전/다음, 탐색, 볼륨을 제공합니다. KDE Connect의 mprisremote 플러그인을 읽지만 이 플러그인은 변경 신호를 내보내지 않으므로, 패널의 정기 폴링(열려 있는 동안 3초마다)이 표시를 갱신합니다. 이 섹션이 전혀 나타나지 않으면 휴대폰의 KDE Connect 앱에서 이 컴퓨터의 미디어 제어가 활성화되어 있는지 확인하세요. 위젯 설정에서 **Media controls**를 Off로 설정하면 섹션 전체를 숨길 수 있습니다.

OmaLink는 데스크톱 재생을 휴대폰으로 보내지 않습니다. 컴퓨터에서 재생 중일 때 휴대폰에 미디어 바가 나타나면 그것은 KDE Connect의 멀티미디어 제어 플러그인입니다. 휴대폰의 KDE Connect 앱에서 끄세요: 이 컴퓨터를 탭하고 플러그인 설정을 연 뒤 **Multimedia control**을 비활성화합니다.

## 알림 팝업

OmaLink 팝업에는 앱 이름과 패널을 여는 안내가 표시됩니다. 문자나 채팅은 대신 발신자를 표시하며(예: "Rebecca의 새 메시지"), 알림 제목을 사용합니다(그룹 채팅은 그룹 이름 표시). 팝업에는 알림 본문이 절대 포함되지 않으며, 인증 프롬프트 같은 다른 앱의 제목도 나타나지 않습니다. **Panel message content**를 Hide로 설정하면 문자 팝업도 앱 이름만 표시합니다. 팝업을 클릭하면 OmaLink 패널이 열립니다. 동시에 실행되는 팝업 헬퍼는 최대 4개이며, 폭주 중 건너뛴 알림은 패널에서 계속 사용할 수 있습니다.

KDE Connect도 자체 팝업을 표시할 수 있습니다. 중복을 피하려면 KDE Connect의 알림 설정에서 끄거나 OmaLink의 **Notification popups**를 Off로 설정하세요. OmaLink는 KDE Connect 설정을 편집하지 않습니다.

기본적으로 OmaLink는 Android 메시징 앱, WhatsApp, Microsoft Authenticator, Google Authenticator의 알림만 읽습니다. 위젯 설정에서 **Notification sources**를 변경해 앱을 추가하거나 제거하거나(쉼표로 구분된 이름 또는 Android 패키지. 앱 이름이나 패키지 어디에서든 일치), 필드를 비워 모든 알림을 허용하세요. **Notification popups**를 Off로 설정하면 일치하는 알림을 데스크톱 팝업 없이 패널에 계속 나열할 수 있습니다.

패널의 휴대폰 알림 아래에서 **알림 앱**을 선택하면 선택한 휴대폰의 앱별 규칙을 설정할 수 있습니다. 목록에는 휴대폰의 현재 알림에 있는 앱(확인한 처음 100개)과 이미 규칙이 있는 앱이 표시됩니다. 설치된 앱 목록이 아닙니다. **허용**은 항상 나열하고, **음소거**는 패널, 팝업, **모두 지우기**에서 숨기며, **기본**은 **Notification sources**를 따릅니다. 음소거는 어떤 소스 설정보다 우선합니다. 규칙은 OmaLink 표시만 바꾸며 휴대폰과 KDE Connect는 변경되지 않습니다. 앱은 휴대폰이 보고하는 Android 패키지로 일치됩니다. 보고하지 않으면 이름만으로 일치하며, 이름은 휴대폰이 정하므로 다른 앱과 공유될 수 있습니다. OmaLink는 최대 16대의 휴대폰에 100개의 규칙을 유지합니다. **모두 지우기**는 OmaLink가 확인한 일치 알림을 최대 100개까지 닫으며, 나열된 25개를 넘는 것도 포함합니다.

**Panel message content**를 **Hide**로 설정하면 읽지 않은 메시지 미리보기와 알림 행이 패널에서 제거되며 앱 이름, 아이콘, 답장 컨트롤도 포함됩니다. 개수는 계속 표시되고 앱별 목록도 숨겨집니다. Hide로 바꾸면 보내지 않은 패널 알림 답장이 지워집니다. 이는 표시 환경설정입니다. 기존의 제한된 읽기는 계속 실행되고, 명시적으로 연 메시지는 대화를 표시할 수 있으며, KDE Connect나 다른 앱은 영향을 받지 않습니다. OmaLink의 앱 이름 팝업을 억제하려면 **Notification popups: Off**를 별도로 사용하세요.

## 보안 및 로컬 데이터

휴대폰 알림, 미디어 메타데이터, 연락처 기록, 첨부 파일은 신뢰할 수 없는 입력입니다. OmaLink는 이를 표시하거나 열기 전에 다음 검사를 적용합니다:

- 이미지 경로는 KDE Connect 캐시 또는 사용자별 아이콘 디렉터리 안의 읽을 수 있는 일반 파일로 확인되어야 합니다. 하드 링크가 여러 개인 파일, 원격 URL, 제어 문자, 마크업, 기타 URI 스킴은 거부됩니다. 앨범 아트와 이미지 뷰어는 최대 8 MiB, 알림 아이콘은 최대 1 MiB까지 허용합니다. 래스터 시그니처와 제한된 QML 디코드 크기가 필요합니다.
- 알림과 메시지 텍스트는 일반 텍스트로 렌더링됩니다. 팝업에는 알림 내용이 포함되지 않으며 표시되는 앱 이름은 이스케이프됩니다.
- D-Bus 캡처에는 정확히 16 MiB의 디스크 상한이 있습니다. 모니터와 보류 중인 요청은 오버플로, 취소 또는 완료 시 종료되고 회수됩니다. 대화 요청은 12초, 첨부 파일 요청은 30초 후 시간 초과되며 이후 최대 30초 동안 도착을 기다립니다. 직접 읽기에도 바이트 제한과 시간 초과가 있습니다. 상태, 대화 목록, 알림 지우기에는 각각 45초의 전체 기한이 있습니다.
- 각 상태 새로 고침에는 최대 8대의 기기가 포함되고, 기기당 최대 100개 알림의 앱 이름과 패키지를 읽으며, 표시할 최대 25개의 내용을 읽습니다. 필터링되거나 음소거된 알림의 내용은 절대 읽지 않습니다. 대화와 스레드는 최대 200개 항목이며 항목당 최대 10개의 첨부 썸네일을 포함합니다. 썸네일은 인코딩된 데이터 256 KiB로 제한됩니다. 제목과 미리보기는 1 KiB, 메시지 본문은 8 KiB, 이름은 256자로 제한됩니다. 연락처 읽기는 파일 수와 바이트 수로 제한되며 최대 2000개의 번호를 반환합니다.
- 명령은 인수 배열과 검증된 식별자를 사용합니다. 텍스트, URL, 메시지 수신자, 답장 본문은 개인 stdin 파이프와 직접 D-Bus 호출을 통해 전달되며 명령 인수, 환경 변수, 본문 파일을 절대 사용하지 않습니다. 요청은 JSON 64 KiB, UTF-8 텍스트 8 KiB, 기한 20초로 제한됩니다. 앞의 공백과 줄바꿈을 포함해 정확한 텍스트가 유지됩니다. 공백이 없는 완전한 HTTP(S) URL만 URL 공유 메서드를 사용하고 다른 텍스트는 텍스트 공유를 사용합니다. 내용이 아닌 D-Bus CLI 옵션은 `--`로 끝납니다.
- 첨부 파일을 열거나 저장하려면 2 GiB 이하의 검증된 로컬 캐시 파일이 필요합니다. 실행 파일, 스크립트, 데스크톱 항목은 거부됩니다. 열기는 추가로 웹 페이지와 바로가기를 거부합니다. MIME 분류기를 사용할 수 없으면 안전하게 실패합니다. 저장 대상은 기존 파일을 덮어쓰거나 기존 심볼릭 링크를 따르지 않고 확보됩니다.

OmaLink는 기기별 스레드 ID와 타임스탬프를 `~/.local/state/omalink/seen-DEVICE.json`에 기록하며 메시지 본문은 기록하지 않습니다. 또한 개인 런타임 잠금, 제한된 임시 D-Bus 캡처, 명시적으로 다운로드에 저장한 파일을 사용합니다. 이전 `seen.json` 상태는 그대로 유지되며, 기기별 상태로 업그레이드할 때 읽지 않음 배지가 한 번 다시 나타날 수 있습니다.

메시지 창은 최대 5개의 스레드를 메모리에 유지합니다. 창을 닫으면 대화 데이터, 연락처, 첨부 경로, 임시 저장, 보류 중인 표시 데이터가 지워지고 미완료 읽기가 취소됩니다. 늦게 도착한 결과는 첨부 파일을 다시 열거나 닫힌 창을 다시 채울 수 없습니다. 이미 KDE Connect에 제출된 전송은 창을 닫은 후에도 완료될 수 있습니다.

KDE Connect는 자체 캐시를 독립적으로 관리합니다. OmaLink는 샌드박스되지 않은 플러그인이며, 허용된 첨부 파일을 열면 신뢰할 수 없는 내용이 선택한 앱에 전달됩니다. 이러한 검사는 파일 내용이 안전함을 보장하거나, 이미지 디코더 취약점을 방지하거나, 검증 후 KDE Connect 또는 같은 계정의 다른 프로세스가 캐시 파일을 변경하는 것을 막지 않습니다.

## 설정

위젯 설정은 바 위젯 구성에 있습니다: **Refresh interval**, **Notification sources**, **Notification popups**, **Media controls**. OmaLink는 메시지 데이터를 저장하지 않습니다. 대화 캐시는 메모리에 있으며 메시지 창을 닫으면 삭제됩니다.

## 번역

OmaLink는 **Setup > Region > Language**에서 선택한 언어를 따르며, 변경 사항은 Shell을 다시 시작하지 않고 즉시 적용됩니다. 문자열은 QML 옆의 평면 JSON 카탈로그에 있으며 Omarchy 언어 코드당 파일 하나입니다:

```
i18n/en.json       English source and fallback
i18n/zh-TW.json    Traditional Chinese
i18n/zh-CN.json    Simplified Chinese
i18n/ja.json       Japanese
i18n/ko.json       Korean
```

언어를 추가하려면 `en.json`을 복사하고 값을 번역한 뒤 `$OMARCHY_PATH/default/i18n/locales.json`의 코드로 파일 이름을 지정하세요. `%1`, `%2` 및 기타 자리 표시자는 변경하지 마세요. 개수를 세는 항목은 CLDR 범주(`one`, `other`, `few`, `many`)를 키로 하는 복수형 객체를 사용합니다. 범주가 없으면 영어로 대체됩니다. 키가 없으면 먼저 기본 언어(`zh-TW`의 경우 `zh`)로, 그다음 `en.json`으로 대체됩니다.

`python3 tests/i18n.test.py`는 QML과 JavaScript에서 사용하는 모든 키가 존재하는지, 각 카탈로그가 같은 키를 갖는지, 번역 후에도 자리 표시자가 유지되는지 확인합니다.

## 개발

격리된 데스크톱에서 [omabox](https://github.com/btsouth/omabox)로 검사를 실행하세요. 개인 D-Bus 픽스처에는 개발 전용 `python-gobject` 패키지도 필요합니다:

```sh
node tests/model.test.js
node tests/provider-model.test.js
node tests/private-text.test.js
node tests/blueferry-model.test.js
node tests/send-state.test.js
node tests/capabilities.test.js
node tests/file-share-model.test.js
node tests/private-text.test.js
node tests/blueferry-model.test.js
bash tests/qml.test.sh
python3 tests/mfa.test.py
shellcheck -S warning bin/omalink bin/omalink-files tests/*.sh
omabox run -- omarchy plugin validate .
omabox run -- bash tests/cli.test.sh
omabox run -- /usr/bin/python3 tests/audit.test.py
omabox run -- /usr/bin/python3 tests/capabilities.test.py
omabox run --net isolated -- /usr/bin/python3 tests/text-transport.test.py
omabox run -- bash tests/files.test.sh
omabox run -- bash tests/runtime.test.sh
omabox run -- bash tests/selection-runtime.test.sh
omabox run -- bash tests/refresh-runtime.test.sh
omabox run -- bash tests/message-events-runtime.test.sh
omabox run -- bash tests/messaging-navigation.test.sh
omabox run -- bash tests/mfa-runtime.test.sh
omabox run -- bash tests/send-runtime.test.sh
omabox run -- bash tests/provider-runtime.test.sh
omabox run -- bash tests/provider-request-runtime.test.sh
omabox run -- bash tests/blueferry-runtime.test.sh
omabox run -- bash tests/blueferry-service-runtime.test.sh
omabox run -- /usr/bin/python3 tests/blueferry.test.py
omabox run -- bash tests/private-request-runtime.test.sh
omabox run -- bash tests/file-share-runtime.test.sh
```

테스트 스위트는 모의 휴대폰 데이터를 사용하며 실제 메시지를 보내지 않습니다. 텍스트 전송 스위트는 omabox가 필요하고 개인 세션 버스에 모의 KDE Connect 서비스를 등록합니다. 실제 D-Bus 인수 유형, 정확한 내용, 사전 검사 거부, 데몬 소유권, 불확실한 결과, 의존성 부재, stdin 기한, 디스패치 보류 중의 프로세스 인수를 확인합니다.

### 텍스트 헬퍼 프로토콜

이전에 `bin/omalink share`, `sms`, `reply`, `notify-reply`를 호출하던 스크립트는 `bin/omalink text-stdin`으로 이전해야 합니다. 이전 명령은 이제 내용 인수를 전달하지 않고 거부합니다. 표준 입력에 JSON 객체 하나를 보내고 파이프를 닫으세요:

```json
{"version":1,"operation":"sms","deviceId":"PHONE_ID","destination":"+15550000001","body":"Hello"}
```

공통 필드는 `version`, `operation`, `deviceId`, `body`입니다. `share`는 이것만 필요합니다. `sms`는 `destination`을, `reply`는 10진 문자열 `threadId`를, `notify-reply`는 `replyId`를 추가합니다. 알 수 없거나 중복된 필드는 거부됩니다. 객체는 호출 앱에서 자식 프로세스의 stdin으로 직접 쓰고, 실제 내용을 셸 명령 인수나 임시 파일에 넣어 구성하지 마세요.

헬퍼는 `version: 1`, `ok`, `state`, `code`, `statusText`가 포함된 JSON 객체 하나를 반환합니다. `accepted`로 종료 코드 0이면 KDE Connect가 요청을 수락한 것이며 휴대폰이 전송했다는 뜻은 아닙니다. `not-submitted`는 검증 또는 사전 검사가 디스패치를 막았다는 뜻입니다. `unconfirmed`는 디스패치가 시작되었지만 결과를 알 수 없다는 뜻입니다. 실패는 1로 종료됩니다. 불확실한 요청을 의도적으로 재시도하기 전에 휴대폰을 확인하세요. 자동 재시도는 없습니다. `python-dbus` 의존성이 없으면 `not-submitted`와 코드 `dependency`를 반환하며 명령 인수로 대체하지 않습니다.

## 로드맵

- 안내형 설정 및 권한 진단
- 파일 보내기
- 이벤트 기반 메시지 및 미디어 업데이트

우선순위, iPhone 통합 옵션, 지원을 표방하기 전에 필요한 검증은 [제품 검토 및 제안 로드맵](docs/product-roadmap.md)을 참조하세요. 이는 제안된 기능이며 현재 능력이 아닙니다. [구현 계획](docs/implementation-plan.md)은 그 작업을 검토 가능한 변경으로 나누고 완료된 구현을 실제 휴대폰 승인 테스트와 별도로 기록합니다.

## 라이선스

[MIT](LICENSE)
