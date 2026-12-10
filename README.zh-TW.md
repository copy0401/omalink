# OmaLink

你的手機，原生融入 Omarchy。

[English](README.md) · **繁體中文** · [简体中文](README.zh-CN.md) · [日本語](README.ja.md) · [한국어](README.ko.md)

OmaLink 是以 KDE Connect 驅動、套用 Omarchy 主題的 Shell 外掛。它把重要的手機控制與資訊直接放進列（bar），不需要網路帳號或雲端中繼。選用的實驗性檢視可從已在執行的 BlueFerry 後端讀取本機 iPhone 歷史記錄。

## 功能

- 已配對、離線與未配對裝置，含工作可用性與連線設定
- 已連線手機、電量、充電狀態、網路類型與訊號強度
- SMS/MMS/RCS 與驗證器通知，並可在手機上關閉
- 可調整的通知來源，以及可關閉彈出通知但仍在面板保留清單
- 一般通知彈出視窗點擊後會開啟 OmaLink 面板。簡訊與聊天會顯示寄件者（例如「Rebecca 傳來新訊息」）；一般彈出視窗絕不顯示訊息內容（請改在面板中閱讀）
- 只含一個明確驗證碼的新通知訊息，會在短暫彈出視窗中只顯示該驗證碼，並附「複製驗證碼」按鈕。複製會把剪貼簿標記為敏感，讓 Omarchy 剪貼簿歷史略過。將通知彈出設為關閉也會抑制這些彈出視窗
- Android 15 與更新版本會對 KDE Connect 隱藏含一次性驗證碼的簡訊，因此驗證碼永遠不會傳到電腦。OmaLink 對這類訊息顯示「內容已被手機隱藏」，而不是空白訊息
- 單一「訊息」收件匣會合併未讀簡訊與其 SMS 通知，即使手機遮蔽通知內容也一樣；點擊任一項即可開啟對話
- 從面板清除未讀訊息（KDE Connect 無法在手機上把對話標為已讀，因此清除是本機行為：已清除的對話只會在收到新訊息時回來）
- 從訊息應用程式的通知快速回覆
- 直接從簡訊通知開啟其對話
- SMS 對話清單，含聯絡人名稱、搜尋與未讀狀態
- 閱讀對話、複製訊息文字、傳送回覆與開始新訊息
- MMS 照片內嵌顯示，附完整尺寸檢視、儲存至下載資料夾與開啟操作；影片與其他附件以預設應用程式開啟
- 將桌面剪貼簿傳送至手機
- 將文字或連結傳送至手機
- 選擇多個本機檔案、預覽目的地並提交一個有上限的批次
- 讓找不到的手機響鈴
- 手機的正在播放媒體控制：曲目、演出者與專輯封面，含播放/暫停、上一首/下一首、跳轉與音量
- 在 Omarchy 各主題間使用原生配色與字體
- 僅存在記憶體的訊息快取，訊息視窗關閉時清除

## 實驗性 iPhone 歷史記錄

另外安裝、配對並啟動 BlueFerry 後，在小工具設定中啟用 **Experimental BlueFerry history**。面板會顯示連線與儲存狀態，然後在 OmaLink 中開啟有上限的對話與快取聯絡人。檢視歷史記錄不會傳送訊息，也不會把訊息標為已讀。關閉此選項會關閉檢視並清除其快取內容。

這是 BlueFerry 在本機觀察到的歷史記錄，不是完整的 iPhone 封存，也不是與所選 KDE Connect 手機相關聯的連線。此整合仍不支援傳送、附件、手機設定與儲存變更。它屬於實驗性功能，尚未通過實體 iPhone 驗收。請參閱[設定、保留與相容性指南](docs/blueferry-setup.md)。

## 需求

- Omarchy 4.0 或更新版本
- 已安裝 [KDE Connect](https://kdeconnect.kde.org/) 的 Android 手機
- Omarchy 電腦上的 `kdeconnect`、`jq` 與 `python-dbus`
- 使用 **瀏覽此裝置** 檔案存取所需的 `sshfs`
- 複製驗證碼所需的 `wl-clipboard`
- 來自 `bash`、`coreutils`、`util-linux`、`systemd`、`dbus`、`libnotify`、`xdg-utils`、`findutils`、`gawk`、`grep` 與 `sed` 的標準 Omarchy 工具

Qt 與 Quickshell 隨 Omarchy 提供。文字與訊息功能使用系統 Python 解譯器 `/usr/bin/python3` 及其 `dbus` 模組，由 Arch 的 `python-dbus` 提供。虛擬環境或 mise Python 不提供此執行階段相依性。Node.js 僅開發測試需要。

## 安裝

安裝並啟用 OmaLink：

```sh
omarchy plugin add https://github.com/btsouth/omalink.git --enable
```

安裝缺少的相依套件：

```sh
omarchy pkg add kdeconnect jq python-dbus sshfs
```

從列開啟 OmaLink，選擇 **開啟配對**，然後在手機的 KDE Connect 中核准這台電腦。在 **管理裝置** 與手機上啟用你需要的功能。訊息功能請依照 KDE Connect 的 SMS 與聯絡人權限提示操作。通知存取是另一個 Android 設定。剪貼簿行為可能需要手機端手勢；請參閱 [KDE Connect 指南](https://userbase.kde.org/KDEConnect)。

兩台裝置必須能互相連線，通常是在同一個本機網路。OmaLink 本身永不安裝套件。

## 分享檔案

選擇手機、按 **檔案**、選擇一個或多個檔案、檢查預覽，然後按 **傳送檔案**。選擇檔案不會提交它們。切換手機或檔案分享可用性消失會清除選擇。已提交的要求會保留原始目的地，且永不自動重試。

每次要求最多允許 32 個可讀的一般檔案，總計最多 8 GiB。資料夾與特殊檔案會被拒絕。Unicode 與空格會保留；指向可讀一般檔案的明確符號連結允許使用。驗證後檔案仍可能變動，因為 KDE Connect 會非同步開啟它們。

要求成功代表 KDE Connect 接受了批次，不代表檔案已送達。其 `shareUrls` API 不提供整體傳出進度、完成或取消。請在 KDE Connect 與手機上確認結果。若結果不明，再次選擇檔案前請先確認，以免重複。OmaLink 會把預覽保留在記憶體並在提交時清除；它不會新增持久的傳輸或路徑歷史記錄。KDE Connect 與原生選擇器會管理自己的快取與最近檔案中繼資料。OmaLink 目前還不顯示傳入的傳輸活動。拖放功能延後實作；請使用檔案選擇器。

若要從工作目錄指定裝置 ID 與本機絕對路徑：

```sh
bin/omalink-files DEVICE_ID '/absolute/path/first file.pdf' '/absolute/path/photo.jpg'
```

## 連線設定與診斷

面板標頭會顯示所選手機及其連線、電量與訊號。當 KDE Connect 知道多於一台裝置時，手機清單最多列出八台，包括已配對的離線手機與已發現但等待配對的裝置。選擇離線手機會保留該目的地；它不會把動作傳送到另一台手機。請透過 **管理裝置** 配對新裝置；OmaLink 不會變更套件、防火牆、網路設定或 KDE Connect 外掛設定。

面板底部的 **設定** 會顯示所選手機的 KDE Connect 外掛支援哪些工作、哪些已停用，以及哪些無法確認。「可用」表示後端回報已為可連線的已配對裝置載入並啟用此外掛。它不代表手機權限已授予或傳送成功。失敗或過期的狀態會暫停動作。

Android 訊息仍是受支援的訊息路徑。搭配 KDE Connect 的 iPhone 可能提供不同的工作集合；連線時請讓其應用程式保持開啟。[上游 iOS 限制](https://github.com/KDE/kdeconnect-ios/blob/master/README.md)說明其背景行為。BlueFerry 傳送與 Mac 訊息整合仍在規劃中。

**診斷** 會顯示可選取的報告，內含後端版本與已啟用的後端（例如 LAN 後端）、配對/可連線性與外掛狀態。它不包含手機名稱與 ID、位址、聯絡人、訊息內容、通知文字、媒體標題、檔案路徑與權杖。若要從工作目錄儲存同一份有上限的報告：

```sh
bin/omalink diagnostics > omalink-diagnostics.json
```

診斷只檢查中繼資料。缺少的手機權限仍屬未知；不會從資料缺漏推斷。報告不包含 KDE Connect 記錄。

### Hyprland 疑難排解

- **找不到裝置，但手機可以 ping 電腦。** Ping 使用 ICMP；KDE Connect 探索在 LAN 上使用 UDP/TCP 1716。檢查 `kdeconnect-cli --list-backends`——必須啟用 LAN 後端：

  ```sh
  kdeconnect-cli --enable-backend lan
  ```

- **瀏覽此裝置失敗或開啟空的快取資料夾。** 瀏覽會以 `sshfs` 掛載手機，因此請安裝它（`omarchy pkg add sshfs`）。掛載的檔案系統位於 `/run/user/1000/<deviceId>`（`kdeconnect-cli -d <deviceId> --get-mount-point`）。KDE Connect 應用程式會把 `kdeconnect://` URL 傳給檔案管理員，只有支援 KIO 的管理員（Dolphin）看得懂；使用其他管理員時，請直接開啟掛載點路徑。
- **遠端輸入（手機觸控板/陀螺儀）不會移動游標。** KDE Connect 在 Wayland 上使用 `org.freedesktop.portal.RemoteDesktop` 入口，而 `xdg-desktop-portal-hyprland` 尚未實作它；日誌會顯示 `RemoteDesktop portal not authenticated` 與 `No such interface "org.freedesktop.portal.RemoteDesktop"`。使用者層級的橋接程式如 [hypr-kdeconnect-fix](https://github.com/gfhdhytghd/hypr-kdeconnect-fix) 可補上缺口：在 `~/.config/xdg-desktop-portal/hyprland-portals.conf` 中只把 RemoteDesktop 導向它（`org.freedesktop.impl.portal.RemoteDesktop=hypr-kdeconnect`），然後重新啟動 `xdg-desktop-portal` 與 KDE Connect。
- **簡報游標會遮住應用程式與列。** 簡報點是全螢幕視窗；在 Hyprland 上會接管工作區檢視。請改為固定浮動覆蓋層，將此規則加入 `~/.config/hypr/hyprland.lua` 並重新載入 Hyprland：

  ```lua
  o.window({ class = "^org\\.kde\\.kdeconnect\\.daemon$", title = "^KDE Connect Daemon$" },
    { float = true, pin = true, suppress_event = "fullscreen", no_focus = true,
      size = "monitor_w monitor_h", no_blur = true, no_anim = true, decorate = false })
  ```

## 移除

```sh
omarchy plugin remove omalink.phone
```

這不會動到 KDE Connect、其配對與其快取檔案。選用的 OmaLink 未讀狀態位於 `~/.local/state/omalink`；若不再需要，請刪除該目錄。

0.2.2 以前的版本可能會在 `~/.config/kdeconnect.notifyrc` 加入帶有 `Action=` 的 `[Event/notification]`。0.2.3 版不會變更此檔案。若移除 OmaLink 後想恢復 KDE Connect 的彈出通知，請檢查該區段並移除 OmaLink 加入的空 `Action=` 覆寫。請保留你自己設定的任何設定。

## 訊息注意事項

面板會記住你為訊息與通知選擇的手機。只有一台可用手機時會自動選取；有多台時，請在手機清單中按該手機旁的 **使用**。中斷所選手機的連線不會切換到另一台。所選 ID 與最後已知名稱會存在小工具的 `shell.json` 設定中。切換手機會清除尚未送出的面板分享/通知回覆草稿。狀態無法重新整理時動作會暫停；無法使用的手機會保持可見，直到重新連線或你選擇另一台。

OmaLink 使用 KDE Connect 的 Android 訊息介面。它可以讀取 SMS/MMS 對話歷史記錄、傳送 SMS 訊息，並顯示訊息含有附件。OmaLink 尚不傳送附件，也不提供完整的 RCS 對話。KDE Connect 的桌面訊息 API 包含附件傳送支援，但 OmaLink 尚未實作或驗證該流程。

訊息歷史記錄會在需要時向手機要求。OmaLink 不會新增自己的雲端服務或持久訊息資料庫。

傳送狀態會顯示在每個送出的訊息泡泡下方：**傳送中**、**正在等待手機…**、**訊息在手機歷史記錄中**、**檢查手機** 或 **未傳送**。點擊狀態可查看詳細資料。回覆編輯器支援多行：Enter 傳送，Shift+Enter 換行。日期分隔線會區隔較舊的訊息。傳入訊息事件會更新已開啟的對話，並保留輪詢作為備援。閱讀較舊訊息會保留捲動位置；**最新訊息 ↓** 會回到最下方。

訊息會以名為 **OmaLink 訊息** 的一般桌面視窗開啟。可用平常的視窗控制項並排、浮動、調整大小或固定，並在其他應用程式使用期間保持開啟。再次為同一台手機開啟訊息會把現有視窗帶到前景，並保留目前的對話、草稿與捲動位置。寬視窗會在目前對話旁保留對話清單；窄視窗一次顯示一個窗格。訊息使用易讀的 proportional 字體，搭配 Omarchy 主題配色與精簡控制項。時間戳記遵循列時鐘的 12 或 24 小時設定。切換對話時最多保留五個先前的對話草稿於記憶體中。導覽期間，新訊息文字與收件者也會留在記憶體中。關閉時若有未送出的草稿，會提供「繼續編輯」或「捨棄並關閉」；確認關閉會清除本機工作階段。

SMS 通知與未讀 SMS 歷史記錄共用同一個「訊息」區段。唯一且完全相符的寄件者會合併它們；不明確的寄件者會分開顯示。通知可能在其 SMS 歷史記錄可用之前出現。其他應用程式通知會保留自己的區段。清除收件匣列會清除 OmaLink 的本機未讀狀態，並要求關閉相關的手機通知。開啟一列會在相符對話成功載入後執行相同動作。載入失敗或歷史記錄比所點訊息更舊時，該列會保持可用。

要求會區分提交、後端接受、歷史記錄觀察與結果不明。輔助程式呼叫成功代表接受，不代表送達。OmaLink 在 30 秒觀察窗內最多再讀取歷史記錄六次。若仍無法確認，請先檢查手機，再使用 **編輯副本** 準備另一次傳送。OmaLink 永不自動重試。

相符的傳出歷史記錄會與送達分開標示。比對使用完全相同的文字、時間與先前載入的對話快照；手機時間戳記只精確到秒，因此只允許同一個桌面傳送秒，且先前觀察到的相符記錄會保持排除。KDE Connect 在此不提供對應的傳送 ID。手機上同時送出的相同訊息仍屬不明，且沒有先前快照的新對話或未檢視對話會保持未確認。最多 100 筆本機傳送記錄會留在記憶體中直到視窗關閉；關閉會清除它們，且不會取消已提交給手機的傳送。

## 媒體控制

OmaLink 會在面板顯示手機目前作用中的媒體播放器，含播放/暫停、上一首/下一首、跳轉與音量。它讀取 KDE Connect 的 mprisremote 外掛，該外掛不會發出變更訊號，因此由面板的定期輪詢（開啟時每 3 秒）驅動顯示。若此區段一直不出現，請檢查手機上的 KDE Connect 應用程式是否已為這台電腦啟用媒體控制。可在小工具設定中把 **Media controls** 設為 Off，完全隱藏此區段。

OmaLink 不會把桌面播放傳送到手機。若電腦播放時手機出現媒體列，那是 KDE Connect 的多媒體控制外掛。請在手機的 KDE Connect 應用程式中關閉它：點此電腦、開啟其外掛設定，然後停用 **Multimedia control**。

## 通知彈出視窗

OmaLink 的彈出視窗會顯示應用程式名稱與開啟面板的提示。簡訊或聊天則會改為顯示寄件者，例如「Rebecca 傳來新訊息」，使用通知的標題（群組聊天會顯示群組名稱）。彈出視窗絕不包含通知內容，其他應用程式的標題（例如驗證器提示）也不會出現。將 **Panel message content** 設為 Hide 也會讓簡訊彈出視窗只顯示應用程式名稱。點擊彈出視窗會開啟 OmaLink 面板。最多同時執行四個彈出輔助程式；尖峰期間略過的通知仍可在面板中取得。

KDE Connect 也可能顯示自己的彈出視窗。為避免重複，請在 KDE Connect 的通知設定中關閉它們，或把 OmaLink 的 **Notification popups** 設為 Off。OmaLink 不會編輯 KDE Connect 設定。

預設情況下，OmaLink 只讀取 Android 訊息應用程式、WhatsApp、Microsoft Authenticator 與 Google Authenticator 的通知。在小工具設定中變更 **Notification sources** 以新增或移除應用程式（以逗號分隔的名稱或 Android 套件，會比對應用程式名稱或套件中的任何位置），或清空欄位以允許所有通知。**Notification popups** 可設為 Off，讓相符通知仍列在面板中而不顯示桌面彈出視窗。

在面板的手機通知下方選擇 **通知應用程式**，可為所選手機設定各應用程式規則。清單會顯示手機目前通知中的應用程式（從檢查的前 100 個）以及任何已有規則的應用程式。這不是已安裝應用程式清單。**允許** 一律列出應用程式，**靜音** 會把它從面板、彈出視窗與 **全部清除** 中隱藏，**預設** 則遵循 **Notification sources**。靜音優先於任何來源設定。規則只會改變 OmaLink 顯示的內容；手機與 KDE Connect 不會改變。應用程式會依手機回報的 Android 套件比對。否則只依名稱比對，名稱由手機決定，其他應用程式可能共用。OmaLink 最多在 16 台手機上保留 100 條規則。**全部清除** 會關閉 OmaLink 檢查到的每個相符通知，最多 100 個，包括超出所列 25 個的部分。

將 **Panel message content** 設為 **Hide** 會從面板移除未讀訊息預覽與通知列，包括應用程式名稱、圖示與回覆控制項。計數仍會顯示，各應用程式清單也會隱藏。切換為 Hide 會清除尚未送出的面板通知回覆。這是顯示偏好：現有的有上限讀取仍會執行，明確開啟的訊息可顯示對話，KDE Connect 或其他應用程式不受影響。請另外使用 **Notification popups: Off** 來抑制 OmaLink 的應用程式名稱彈出視窗。

## 安全性與本機資料

手機通知、媒體中繼資料、聯絡人記錄與附件都是不受信任的輸入。OmaLink 在顯示或開啟它們之前會套用以下檢查：

- 影像路徑必須解析為 KDE Connect 快取或每位使用者圖示目錄內的可讀一般檔案。具有多個硬連結、遠端 URL、控制字元、標記與其他 URI 配置的檔案會被拒絕。專輯封面與影像檢視器最多接受 8 MiB；通知圖示最多接受 1 MiB。需要點陣簽章與有上限的 QML 解碼尺寸。
- 通知與訊息文字會以純文字呈現。彈出視窗不含通知內容，顯示的應用程式名稱會經過轉義。
- D-Bus 擷取有精確的 16 MiB 磁碟上限。監視器與待處理要求在溢位、取消或完成時會終止並回收。對話要求 12 秒逾時；附件要求 30 秒逾時，之後最多再等 30 秒等待到達。直接讀取也有位元組上限與逾時。狀態、對話清單與清除通知各有 45 秒的整體期限。
- 每次狀態重新整理最多包含八台裝置，每台裝置最多讀取 100 個通知的應用程式名稱與套件，並最多讀取 25 個將顯示的內容。篩選或靜音的通知內容永不讀取。對話與執行緒最多包含 200 個項目，每個項目最多十個附件縮圖。縮圖的編碼資料上限為 256 KiB。標題與預覽上限為 1 KiB，訊息內容為 8 KiB，名稱最多 256 個字元。聯絡人讀取受檔案數與位元組數限制，最多傳回 2000 個號碼。
- 命令使用參數陣列與驗證過的識別碼。文字、URL、訊息收件者與回覆內容會透過私有 stdin 管道與直接 D-Bus 呼叫傳送，絕不經過命令參數、環境變數或內容檔案。要求限制為 64 KiB 的 JSON 與 8 KiB 的 UTF-8 文字，期限 20 秒。完全相同的文字會保留，包括開頭空格與換行。只有完整且不含空白的 HTTP(S) URL 會使用 URL 分享方法，其他文字使用文字分享。非內容的 D-Bus CLI 選項以 `--` 結束。
- 開啟或儲存附件需要經過驗證、不大於 2 GiB 的本機快取檔案。可執行檔、指令碼與桌面項目會被拒絕。開啟還會拒絕網頁與捷徑。無法使用 MIME 分類器時會安全地失敗。儲存目的地會在不覆寫既有檔案或不跟隨既有符號連結的情況下取得。

OmaLink 會把裝置專屬的執行緒 ID 與時間戳記（絕不包含訊息內容）寫入 `~/.local/state/omalink/seen-DEVICE.json`。它也會使用私有執行階段鎖、有上限的暫存 D-Bus 擷取，以及你明確儲存到下載資料夾的檔案。舊版 `seen.json` 狀態不會被動到；升級為裝置專屬狀態時，未讀標記可能會再出現一次。

訊息視窗最多在記憶體中保留五個執行緒。關閉它會清除對話資料、聯絡人、附件路徑、草稿與待顯示資料，並取消未完成的讀取。延遲的結果無法重新開啟附件或重新填入已關閉的視窗。已提交給 KDE Connect 的傳送可能在視窗關閉後仍完成。

KDE Connect 會獨立維護自己的快取。OmaLink 是未沙箱化的外掛，開啟允許的附件會把不受信任的內容交給你所選的應用程式。這些檢查無法保證檔案內容安全、防範影像解碼器弱點，或阻止 KDE Connect 或你帳號下的其他程序在驗證後變更快取檔案。

## 設定

小工具設定位於列小工具組態中：**Refresh interval**、**Notification sources**、**Notification popups** 與 **Media controls**。OmaLink 不儲存訊息資料：對話快取只存在記憶體，訊息視窗關閉時即捨棄。

## 翻譯

OmaLink 會遵循 **Setup > Region > Language** 中選取的語言，變更會即時套用，無需重新啟動 Shell。字串位於 QML 旁的扁平 JSON catalog，每個 Omarchy 語言代碼一個檔案：

```
i18n/en.json       English source and fallback
i18n/zh-TW.json    Traditional Chinese
i18n/zh-CN.json    Simplified Chinese
i18n/ja.json       Japanese
i18n/ko.json       Korean
```

若要新增語言，請複製 `en.json`、翻譯其值，並以 `$OMARCHY_PATH/default/i18n/locales.json` 中的代碼命名檔案。`%1`、`%2` 與其他 placeholder 請保持不變。會計數的項目使用以 CLDR 類別（`one`、`other`、`few`、`many`）為鍵的複數物件；缺少的類別會退回英文。缺少的 key 會先退回基礎語言（`zh-TW` 退回 `zh`），再退回 `en.json`。

`python3 tests/i18n.test.py` 會檢查 QML 與 JavaScript 使用的每個 key 都存在、各 catalog 具有相同 key，且 placeholder 在翻譯後仍保留。

## 開發

在隔離桌面中使用 [omabox](https://github.com/btsouth/omabox) 執行檢查。私有 D-Bus 測試固定裝置還需要僅供開發使用的 `python-gobject` 套件：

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

測試套件使用模擬手機資料，不會傳送真實訊息。文字傳輸套件需要 omabox，並在其私有 session bus 上註冊模擬 KDE Connect 服務。它會檢查實際的 D-Bus 參數類型、精確內容、預檢拒絕、常駐程式擁有權、不明結果、相依性缺失、stdin 期限，以及分派待處理時的程序參數。

### 文字輔助程式協定

先前呼叫 `bin/omalink share`、`sms`、`reply` 或 `notify-reply` 的指令碼必須改用 `bin/omalink text-stdin`。這些舊命令現在會拒絕內容參數，而不是轉送它們。請在標準輸入傳送一個 JSON 物件並關閉管道：

```json
{"version":1,"operation":"sms","deviceId":"PHONE_ID","destination":"+15550000001","body":"Hello"}
```

共同欄位是 `version`、`operation`、`deviceId` 與 `body`。`share` 只需要這些欄位；`sms` 增加 `destination`，`reply` 增加十進位字串 `threadId`，`notify-reply` 增加 `replyId`。未知或重複的欄位會被拒絕。請由呼叫端應用程式直接把物件寫入子程序的 stdin；不要為了建構它而把真實內容放進 Shell 命令參數或暫存檔。

輔助程式會傳回一個 JSON 物件，含 `version: 1`、`ok`、`state`、`code` 與 `statusText`。以 `accepted` 結束碼 0 代表 KDE Connect 接受了要求，不代表手機已送達。`not-submitted` 代表驗證或預檢阻止了分派。`unconfirmed` 代表分派已開始但結果不明。失敗會以 1 結束。刻意重試不明要求前，請先檢查手機；沒有自動重試。缺少 `python-dbus` 相依性會傳回 `not-submitted` 與代碼 `dependency`，且永不退回命令參數。

## 藍圖

- 引導式設定與權限診斷
- 檔案傳送
- 事件驅動的訊息與媒體更新

優先順序、iPhone 整合選項，以及宣稱支援前所需的驗證，請參閱[產品檢視與建議藍圖](docs/product-roadmap.md)。這些是建議功能，不是目前能力。[實作計畫](docs/implementation-plan.md)會把這些工作拆成可審查的變更，並把已完成的實作與實體手機驗收分開記錄。

## 授權

[MIT](LICENSE)
