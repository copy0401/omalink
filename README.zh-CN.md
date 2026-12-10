# OmaLink

你的手机，原生融入 Omarchy。

[English](README.md) · [繁體中文](README.zh-TW.md) · **简体中文** · [日本語](README.ja.md) · [한국어](README.ko.md)

OmaLink 是由 KDE Connect 驱动、采用 Omarchy 主题的 Shell 插件。它把重要的手机控制和信息直接放进栏（bar），不需要网络账号或云端中继。可选的实验性视图可从已在运行的 BlueFerry 后端读取本地 iPhone 历史记录。

## 功能

- 已配对、离线和未配对设备，含任务可用性和连接设置
- 已连接手机、电量、充电状态、网络类型和信号强度
- SMS/MMS/RCS 和验证器通知，并可在手机上关闭
- 可调整的通知来源，以及可关闭弹出通知但仍在面板保留列表
- 普通通知弹出窗口点击后会打开 OmaLink 面板。短信和聊天会显示发件人（例如“Rebecca 发来新消息”）；普通弹出窗口绝不显示消息内容（请改在面板中阅读）
- 只含一个明确验证码的新通知消息，会在短暂弹出窗口中只显示该验证码，并附“复制验证码”按钮。复制会把剪贴板标记为敏感，让 Omarchy 剪贴板历史跳过它。将通知弹出设为关闭也会抑制这些弹出窗口
- Android 15 及更新版本会对 KDE Connect 隐藏含一次性验证码的短信，因此验证码永远不会传到电脑。OmaLink 对这类消息显示“内容已被手机隐藏”，而不是空白消息
- 单一“消息”收件箱会合并未读短信及其 SMS 通知，即使手机遮蔽通知内容也一样；点击任一项即可打开对话
- 从面板清除未读消息（KDE Connect 无法在手机上把对话标为已读，因此清除是本地行为：已清除的对话只会在收到新消息时回来）
- 从消息应用的通知快速回复
- 直接从短信通知打开其对话
- SMS 对话列表，含联系人姓名、搜索和未读状态
- 阅读对话、复制消息文字、发送回复和开始新消息
- MMS 照片内嵌显示，附完整尺寸查看、保存到下载文件夹和打开操作；视频和其他附件以默认应用打开
- 将桌面剪贴板发送至手机
- 将文字或链接发送至手机
- 选择多个本地文件、预览目的地并提交一个有上限的批次
- 让找不到的手机响铃
- 手机的正在播放媒体控制：曲目、艺术家和专辑封面，含播放/暂停、上一首/下一首、跳转和音量
- 在 Omarchy 各主题间使用原生配色和字体
- 仅存在内存的消息缓存，消息窗口关闭时清除

## 实验性 iPhone 历史记录

另外安装、配对并启动 BlueFerry 后，在小组件设置中启用 **Experimental BlueFerry history**。面板会显示连接和存储状态，然后在 OmaLink 中打开有上限的对话和缓存联系人。查看历史记录不会发送消息，也不会把消息标为已读。关闭此选项会关闭视图并清除其缓存内容。

这是 BlueFerry 在本地观察到的历史记录，不是完整的 iPhone 归档，也不是与所选 KDE Connect 手机关联的连接。此集成仍不支持发送、附件、手机设置和存储更改。它属于实验性功能，尚未通过实体 iPhone 验收。请参阅[设置、保留和兼容性指南](docs/blueferry-setup.md)。

## 要求

- Omarchy 4.0 或更新版本
- 已安装 [KDE Connect](https://kdeconnect.kde.org/) 的 Android 手机
- Omarchy 电脑上的 `kdeconnect`、`jq` 和 `python-dbus`
- 使用 **浏览此设备** 文件访问所需的 `sshfs`
- 复制验证码所需的 `wl-clipboard`
- 来自 `bash`、`coreutils`、`util-linux`、`systemd`、`dbus`、`libnotify`、`xdg-utils`、`findutils`、`gawk`、`grep` 和 `sed` 的标准 Omarchy 工具

Qt 和 Quickshell 随 Omarchy 提供。文字和消息功能使用系统 Python 解释器 `/usr/bin/python3` 及其 `dbus` 模块，由 Arch 的 `python-dbus` 提供。虚拟环境或 mise Python 不提供此运行时依赖。Node.js 仅开发测试需要。

## 安装

安装并启用 OmaLink：

```sh
omarchy plugin add https://github.com/btsouth/omalink.git --enable
```

安装缺少的依赖包：

```sh
omarchy pkg add kdeconnect jq python-dbus sshfs
```

从栏打开 OmaLink，选择 **打开配对**，然后在手机的 KDE Connect 中批准这台电脑。在 **管理设备** 和手机上启用你需要的功能。消息功能请按照 KDE Connect 的 SMS 和联系人权限提示操作。通知访问是另一个 Android 设置。剪贴板行为可能需要手机端手势；请参阅 [KDE Connect 指南](https://userbase.kde.org/KDEConnect)。

两台设备必须能互相连接，通常是在同一个本地网络。OmaLink 本身永不安装软件包。

## 共享文件

选择手机、按 **文件**、选择一个或多个文件、检查预览，然后按 **发送文件**。选择文件不会提交它们。切换手机或文件共享可用性消失会清除选择。已提交的请求会保留原始目的地，且永不自动重试。

每次请求最多允许 32 个可读的普通文件，总计最多 8 GiB。文件夹和特殊文件会被拒绝。Unicode 和空格会保留；指向可读普通文件的明确符号链接允许使用。验证后文件仍可能变动，因为 KDE Connect 会异步打开它们。

请求成功代表 KDE Connect 接受了批次，不代表文件已送达。其 `shareUrls` API 不提供整体传出进度、完成或取消。请在 KDE Connect 和手机上确认结果。若结果不明，再次选择文件前请先确认，以免重复。OmaLink 会把预览保留在内存并在提交时清除；它不会新增持久的传输或路径历史记录。KDE Connect 和原生选择器会管理自己的缓存和最近文件元数据。OmaLink 目前还不显示传入的传输活动。拖放功能延后实现；请使用文件选择器。

若要从工作目录指定设备 ID 和本地绝对路径：

```sh
bin/omalink-files DEVICE_ID '/absolute/path/first file.pdf' '/absolute/path/photo.jpg'
```

## 连接设置和诊断

面板标题会显示所选手机及其连接、电量和信号。当 KDE Connect 知道多于一台设备时，手机会最多列出八台，包括已配对的离线手机和已发现但等待配对的设备。选择离线手机会保留该目的地；它不会把操作发送到另一台手机。请通过 **管理设备** 配对新设备；OmaLink 不会更改软件包、防火墙、网络设置或 KDE Connect 插件设置。

面板底部的 **设置** 会显示所选手机的 KDE Connect 插件支持哪些任务、哪些已禁用，以及哪些无法确认。“可用”表示后端报告已为可连接的已配对设备加载并启用此外挂。它不代表手机权限已授予或发送成功。失败或过期的状态会暂停操作。

Android 消息仍是受支持的消息路径。搭配 KDE Connect 的 iPhone 可能提供不同的任务集合；连接时请让其应用保持打开。[上游 iOS 限制](https://github.com/KDE/kdeconnect-ios/blob/master/README.md)说明其后台行为。BlueFerry 发送和 Mac 消息集成仍在规划中。

**诊断** 会显示可选择的报告，内含后端版本和已启用的后端（例如 LAN 后端）、配对/可连接性和插件状态。它不包含手机名称和 ID、地址、联系人、消息内容、通知文字、媒体标题、文件路径和令牌。若要从工作目录保存同一份有上限的报告：

```sh
bin/omalink diagnostics > omalink-diagnostics.json
```

诊断只检查元数据。缺少的手机权限仍属未知；不会从数据缺漏推断。报告不包含 KDE Connect 日志。

### Hyprland 疑难解答

- **找不到设备，但手机可以 ping 电脑。** Ping 使用 ICMP；KDE Connect 发现功能在 LAN 上使用 UDP/TCP 1716。检查 `kdeconnect-cli --list-backends`——必须启用 LAN 后端：

  ```sh
  kdeconnect-cli --enable-backend lan
  ```

- **浏览此设备失败或打开空的缓存文件夹。** 浏览会以 `sshfs` 挂载手机，因此请安装它（`omarchy pkg add sshfs`）。挂载的文件系统位于 `/run/user/1000/<deviceId>`（`kdeconnect-cli -d <deviceId> --get-mount-point`）。KDE Connect 应用会把 `kdeconnect://` URL 传给文件管理器，只有支持 KIO 的管理器（Dolphin）看得懂；使用其他管理器时，请直接打开挂载点路径。
- **远程输入（手机触控板/陀螺仪）不会移动光标。** KDE Connect 在 Wayland 上使用 `org.freedesktop.portal.RemoteDesktop` 门户，而 `xdg-desktop-portal-hyprland` 尚未实现它；日志会显示 `RemoteDesktop portal not authenticated` 和 `No such interface "org.freedesktop.portal.RemoteDesktop"`。用户级桥接程序如 [hypr-kdeconnect-fix](https://github.com/gfhdhytghd/hypr-kdeconnect-fix) 可补上缺口：在 `~/.config/xdg-desktop-portal/hyprland-portals.conf` 中只把 RemoteDesktop 导向它（`org.freedesktop.impl.portal.RemoteDesktop=hypr-kdeconnect`），然后重启 `xdg-desktop-portal` 和 KDE Connect。
- **演示光标会遮住应用和栏。** 演示点是一个全屏窗口；在 Hyprland 上会接管工作区视图。请改为固定浮动覆盖层，将此规则加入 `~/.config/hypr/hyprland.lua` 并重新加载 Hyprland：

  ```lua
  o.window({ class = "^org\\.kde\\.kdeconnect\\.daemon$", title = "^KDE Connect Daemon$" },
    { float = true, pin = true, suppress_event = "fullscreen", no_focus = true,
      size = "monitor_w monitor_h", no_blur = true, no_anim = true, decorate = false })
  ```

## 移除

```sh
omarchy plugin remove omalink.phone
```

这不会动到 KDE Connect、其配对和其缓存文件。可选的 OmaLink 未读状态位于 `~/.local/state/omalink`；若不再需要，请删除该目录。

0.2.2 以前的版本可能会在 `~/.config/kdeconnect.notifyrc` 加入带有 `Action=` 的 `[Event/notification]`。0.2.3 版不会更改此文件。若移除 OmaLink 后想恢复 KDE Connect 的弹出通知，请检查该区段并移除 OmaLink 加入的空 `Action=` 覆盖。请保留你自己设置的任何设置。

## 消息注意事项

面板会记住你为消息和通知选择的手机。只有一台可用手机时会自动选择；有多台时，请在手机列表中按该手机旁的 **使用**。断开所选手机的连接不会切换到另一台。所选 ID 和最后已知名称会存在小组件的 `shell.json` 设置中。切换手机会清除尚未发送的面板共享/通知回复草稿。状态无法刷新时操作会暂停；不可用的手机会保持可见，直到重新连接或你选择另一台。

OmaLink 使用 KDE Connect 的 Android 消息接口。它可以读取 SMS/MMS 对话历史记录、发送 SMS 消息，并显示消息含有附件。OmaLink 尚不发送附件，也不提供完整的 RCS 对话。KDE Connect 的桌面消息 API 包含附件发送支持，但 OmaLink 尚未实现或验证该流程。

消息历史记录会在需要时向手机请求。OmaLink 不会新增自己的云服务或持久消息数据库。

发送状态会显示在每个发出的消息气泡下方：**发送中**、**正在等待手机…**、**消息在手机历史记录中**、**检查手机** 或 **未发送**。点击状态可查看详细信息。回复编辑器支持多行：Enter 发送，Shift+Enter 换行。日期分隔线会区隔较旧的消息。传入消息事件会更新已打开的对话，并保留轮询作为后备。阅读较旧消息会保留滚动位置；**最新消息 ↓** 会回到最下方。

消息会以名为 **OmaLink 消息** 的普通桌面窗口打开。可用平常的窗口控件并排、浮动、调整大小或固定，并在其他应用使用期间保持打开。再次为同一台手机打开消息会把现有窗口带到前台，并保留当前对话、草稿和滚动位置。宽窗口会在当前对话旁保留对话列表；窄窗口一次显示一个窗格。消息使用易读的 proportional 字体，搭配 Omarchy 主题配色和紧凑控件。时间戳遵循栏时钟的 12 或 24 小时设置。切换对话时最多保留五个先前的对话草稿于内存中。导航期间，新消息文字和收件人也会留在内存中。关闭时若有未发送的草稿，会提供“继续编辑”或“丢弃并关闭”；确认关闭会清除本地会话。

SMS 通知和未读 SMS 历史记录共用同一个“消息”区段。唯一且完全匹配的发件人会合并它们；不明确的发件人会分开显示。通知可能在其 SMS 历史记录可用之前出现。其他应用通知会保留自己的区段。清除收件箱行会清除 OmaLink 的本地未读状态，并请求关闭相关的手机通知。打开一行会在匹配对话成功加载后执行相同操作。加载失败或历史记录比所点消息更旧时，该行会保持可用。

请求会区分提交、后端接受、历史记录观察和结果不明。辅助程序调用成功代表接受，不代表送达。OmaLink 在 30 秒观察窗内最多再读取历史记录六次。若仍无法确认，请先检查手机，再使用 **编辑副本** 准备另一次发送。OmaLink 永不自动重试。

匹配的传出历史记录会与送达分开标示。匹配使用完全相同的文字、时间和先前加载的对话快照；手机时间戳只精确到秒，因此只允许同一个桌面发送秒，且先前观察到的匹配记录会保持排除。KDE Connect 在此不提供对应的发送 ID。手机上同时发出的相同消息仍属不明，且没有先前快照的新对话或未查看对话会保持未确认。最多 100 条本地发送记录会留在内存中直到窗口关闭；关闭会清除它们，且不会取消已提交给手机的发送。

## 媒体控制

OmaLink 会在面板显示手机当前活动的媒体播放器，含播放/暂停、上一首/下一首、跳转和音量。它读取 KDE Connect 的 mprisremote 插件，该插件不会发出变更信号，因此由面板的定期轮询（打开时每 3 秒）驱动显示。若此区段一直不出现，请检查手机上的 KDE Connect 应用是否已为这台电脑启用媒体控制。可在小组件设置中把 **Media controls** 设为 Off，完全隐藏此区段。

OmaLink 不会把桌面播放发送到手机。若电脑播放时手机出现媒体栏，那是 KDE Connect 的多媒体控制插件。请在手机的 KDE Connect 应用中关闭它：点此电脑、打开其插件设置，然后禁用 **Multimedia control**。

## 通知弹出窗口

OmaLink 的弹出窗口会显示应用名称和打开面板的提示。短信或聊天则会改为显示发件人，例如“Rebecca 发来新消息”，使用通知的标题（群组聊天会显示群组名称）。弹出窗口绝不包含通知内容，其他应用的标题（例如验证器提示）也不会出现。将 **Panel message content** 设为 Hide 也会让短信弹出窗口只显示应用名称。点击弹出窗口会打开 OmaLink 面板。最多同时运行四个弹出辅助程序；高峰期间跳过的通知仍可在面板中取得。

KDE Connect 也可能显示自己的弹出窗口。为避免重复，请在 KDE Connect 的通知设置中关闭它们，或把 OmaLink 的 **Notification popups** 设为 Off。OmaLink 不会编辑 KDE Connect 设置。

默认情况下，OmaLink 只读取 Android 消息应用、WhatsApp、Microsoft Authenticator 和 Google Authenticator 的通知。在小组件设置中更改 **Notification sources** 以新增或移除应用（以逗号分隔的名称或 Android 包名，会匹配应用名称或包名中的任何位置），或清空字段以允许所有通知。**Notification popups** 可设为 Off，让匹配通知仍列在面板中而不显示桌面弹出窗口。

在面板的手机通知下方选择 **通知应用**，可为所选手机设置各应用规则。列表会显示手机当前通知中的应用（从检查的前 100 个）以及任何已有规则的应用。这不是已安装应用列表。**允许** 一律列出应用，**静音** 会把它从面板、弹出窗口和 **全部清除** 中隐藏，**默认** 则遵循 **Notification sources**。静音优先于任何来源设置。规则只会改变 OmaLink 显示的内容；手机和 KDE Connect 不会改变。应用会按手机报告的 Android 包名匹配。否则只按名称匹配，名称由手机决定，其他应用可能共用。OmaLink 最多在 16 台手机上保留 100 条规则。**全部清除** 会关闭 OmaLink 检查到的每个匹配通知，最多 100 个，包括超出所列 25 个的部分。

将 **Panel message content** 设为 **Hide** 会从面板移除未读消息预览和通知行，包括应用名称、图标和回复控件。计数仍会显示，各应用列表也会隐藏。切换为 Hide 会清除尚未发送的面板通知回复。这是显示偏好：现有的有上限读取仍会运行，明确打开的消息可显示对话，KDE Connect 或其他应用不受影响。请另外使用 **Notification popups: Off** 来抑制 OmaLink 的应用名称弹出窗口。

## 安全和本地数据

手机通知、媒体元数据、联系人记录和附件都是不受信任的输入。OmaLink 在显示或打开它们之前会应用以下检查：

- 图像路径必须解析为 KDE Connect 缓存或每用户图标目录内的可读普通文件。具有多个硬链接、远程 URL、控制字符、标记和其他 URI 方案的会被拒绝。专辑封面和图像查看器最多接受 8 MiB；通知图标最多接受 1 MiB。需要位图签名和有上限的 QML 解码尺寸。
- 通知和消息文字会以纯文本呈现。弹出窗口不含通知内容，显示的应用名称会经过转义。
- D-Bus 捕获有精确的 16 MiB 磁盘上限。监视器和待处理请求在溢出、取消或完成时会终止并回收。对话请求 12 秒超时；附件请求 30 秒超时，之后最多再等 30 秒等待到达。直接读取也有字节上限和超时。状态、对话列表和清除通知各有 45 秒的整体期限。
- 每次状态刷新最多包含八台设备，每台设备最多读取 100 个通知的应用名称和包名，并最多读取 25 个将显示的内容。筛选或静音的通知内容永不读取。对话和线程最多包含 200 个条目，每个条目最多十个附件缩略图。缩略图的编码数据上限为 256 KiB。标题和预览上限为 1 KiB，消息内容为 8 KiB，名称最多 256 个字符。联系人读取受文件数和字节数限制，最多返回 2000 个号码。
- 命令使用参数数组和验证过的标识符。文字、URL、消息收件人和回复内容会通过私有 stdin 管道和直接 D-Bus 调用发送，绝不经过命令参数、环境变量或内容文件。请求限制为 64 KiB 的 JSON 和 8 KiB 的 UTF-8 文字，期限 20 秒。完全相同的文字会保留，包括开头空格和换行。只有完整且不含空白的 HTTP(S) URL 会使用 URL 分享方法，其他文字使用文字分享。非内容的 D-Bus CLI 选项以 `--` 结束。
- 打开或保存附件需要经过验证、不大于 2 GiB 的本地缓存文件。可执行文件、脚本和桌面条目会被拒绝。打开还会拒绝网页和快捷方式。无法使用 MIME 分类器时会安全地失败。保存目的地会在不覆盖现有文件或不跟随现有符号链接的情况下取得。

OmaLink 会把设备专属的线程 ID 和时间戳（绝不包含消息内容）写入 `~/.local/state/omalink/seen-DEVICE.json`。它也会使用私有运行时锁、有上限的临时 D-Bus 捕获，以及你明确保存到下载文件夹的文件。旧版 `seen.json` 状态不会被改动；升级为设备专属状态时，未读标记可能会再出现一次。

消息窗口最多在内存中保留五个线程。关闭它会清除对话数据、联系人、附件路径、草稿和待显示数据，并取消未完成的读取。延迟的结果无法重新打开附件或重新填入已关闭的窗口。已提交给 KDE Connect 的发送可能在窗口关闭后仍完成。

KDE Connect 会独立维护自己的缓存。OmaLink 是未沙箱化的插件，打开允许的附件会把不受信任的内容交给你所选的应用。这些检查无法保证文件内容安全、防范图像解码器漏洞，或阻止 KDE Connect 或你账号下的其他进程在验证后更改缓存文件。

## 设置

小组件设置位于栏小组件配置中：**Refresh interval**、**Notification sources**、**Notification popups** 和 **Media controls**。OmaLink 不存储消息数据：对话缓存只存在内存，消息窗口关闭时即丢弃。

## 翻译

OmaLink 会遵循 **Setup > Region > Language** 中选择的语言，更改会实时应用，无需重启 Shell。字符串位于 QML 旁的扁平 JSON catalog，每个 Omarchy 语言代码一个文件：

```
i18n/en.json       English source and fallback
i18n/zh-TW.json    Traditional Chinese
i18n/zh-CN.json    Simplified Chinese
i18n/ja.json       Japanese
i18n/ko.json       Korean
```

若要新增语言，请复制 `en.json`、翻译其值，并以 `$OMARCHY_PATH/default/i18n/locales.json` 中的代码命名文件。`%1`、`%2` 和其他 placeholder 请保持不变。会计数的条目使用以 CLDR 类别（`one`、`other`、`few`、`many`）为键的复数对象；缺少的类别会退回英文。缺少的 key 会先退回基础语言（`zh-TW` 退回 `zh`），再退回 `en.json`。

`python3 tests/i18n.test.py` 会检查 QML 和 JavaScript 使用的每个 key 都存在、各 catalog 具有相同 key，且 placeholder 在翻译后仍保留。

## 开发

在隔离桌面中使用 [omabox](https://github.com/btsouth/omabox) 运行检查。私有 D-Bus 测试固定装置还需要仅开发使用的 `python-gobject` 包：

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

测试套件使用模拟手机数据，不会发送真实消息。文字传输套件需要 omabox，并在其私有 session bus 上注册模拟 KDE Connect 服务。它会检查实际的 D-Bus 参数类型、精确内容、预检拒绝、守护进程所有权、不明结果、依赖缺失、stdin 期限，以及分派待处理时的进程参数。

### 文字辅助程序协议

先前调用 `bin/omalink share`、`sms`、`reply` 或 `notify-reply` 的脚本必须改用 `bin/omalink text-stdin`。这些旧命令现在会拒绝内容参数，而不是转发它们。请在标准输入发送一个 JSON 对象并关闭管道：

```json
{"version":1,"operation":"sms","deviceId":"PHONE_ID","destination":"+15550000001","body":"Hello"}
```

共同字段是 `version`、`operation`、`deviceId` 和 `body`。`share` 只需要这些字段；`sms` 增加 `destination`，`reply` 增加十进制字符串 `threadId`，`notify-reply` 增加 `replyId`。未知或重复的字段会被拒绝。请由调用方应用直接把对象写入子进程的 stdin；不要为了构造它而把真实内容放进 Shell 命令参数或临时文件。

辅助程序会返回一个 JSON 对象，含 `version: 1`、`ok`、`state`、`code` 和 `statusText`。以 `accepted` 退出码 0 代表 KDE Connect 接受了请求，不代表手机已送达。`not-submitted` 代表验证或预检阻止了分派。`unconfirmed` 代表分派已开始但结果不明。失败会以 1 退出。刻意重试不明请求前，请先检查手机；没有自动重试。缺少 `python-dbus` 依赖会返回 `not-submitted` 和代码 `dependency`，且永不退回命令参数。

## 路线图

- 引导式设置和权限诊断
- 文件发送
- 事件驱动的消息和媒体更新

优先级、iPhone 集成选项，以及宣称支持前所需的验证，请参阅[产品审查和建议路线图](docs/product-roadmap.md)。这些是建议功能，不是当前能力。[实现计划](docs/implementation-plan.md)会把这些工作拆成可审查的更改，并把已完成的实现与实体手机验收分开记录。

## 许可证

[MIT](LICENSE)
