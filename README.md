# ChatGPT iOS Downgrade

在 **macOS + iPhone** 环境下，通过 `ipatool` 从 Apple App Store 获取 ChatGPT 历史版本 IPA，并使用 `ideviceinstaller` 安装到 iPhone。

> 实测环境：iPhone XS / iOS 18.1 / macOS Apple Silicon  
> 实测目标：ChatGPT `1.2026.139`  
> App Store ID：`6448311069`  
> Bundle ID：`com.openai.chat`  
> External Version ID：`885917524`

## 特点

- 不需要越狱
- 不需要 TrollStore
- 不需要完整 Xcode
- 不使用第三方修改版 ChatGPT IPA
- 从 Apple App Store 下载原始历史 IPA
- 可查询并安装指定历史版本

## 免责声明

本项目仅记录已经实测成功的技术流程，供研究、备份和兼容性测试使用。

Apple、OpenAI、ChatGPT、App Store 均为其各自权利人的商标。本项目与 Apple 或 OpenAI 无隶属关系。

历史 IPA 是否仍可下载、是否能安装、以及旧客户端是否仍能与服务端正常通信，都可能随着 Apple 或 OpenAI 的服务端变化而改变。

**不要提交或分享 Apple ID 密码、2FA 验证码、临时 `accessKey`、`.ipa` 文件或其他账户凭据。**

## 快速开始

```bash
brew install ipatool libimobiledevice ideviceinstaller
ipatool auth login --email "你的AppleID"

ipatool get-version-metadata \
  -i 6448311069 \
  --external-version-id 885917524 \
  --verbose

mkdir -p ~/Downloads/ChatGPT-1.2026.139
cd ~/Downloads/ChatGPT-1.2026.139

ipatool download \
  -i 6448311069 \
  --external-version-id 885917524

ideviceinstaller install \
  ~/Downloads/ChatGPT-1.2026.139/6448311069_1.2026.139.ipa
```

看到：

```text
Install: InstallComplete (100%)
Install: Complete
```

即表示安装成功。

---

## 1. 安装依赖

```bash
brew install ipatool
brew install libimobiledevice
brew install ideviceinstaller
```

检查：

```bash
ipatool --version
ideviceinstaller --version
idevice_id -l
```

## 2. 登录 Apple Account

```bash
ipatool auth login --email "你的AppleID"
```

建议使用曾经在 App Store 获取过 ChatGPT 的 Apple Account。

## 3. 查询历史版本

```bash
ipatool list-versions -i 6448311069
```

输出中的数字是 Apple 的 `externalVersionIdentifier`。

## 4. 查询具体版本

```bash
ipatool get-version-metadata \
  -i 6448311069 \
  --external-version-id 885917524 \
  --verbose
```

实测：

```text
displayVersion=1.2026.139
externalVersionID=885917524
releaseDate=2026-05-23T02:13:22Z
success=true
```

## 5. 下载目标 IPA

```bash
mkdir -p ~/Downloads/ChatGPT-1.2026.139
cd ~/Downloads/ChatGPT-1.2026.139

ipatool download \
  -i 6448311069 \
  --external-version-id 885917524
```

实测得到：

```text
6448311069_1.2026.139.ipa
```

## 6. 验证 IPA

```bash
cd ~/Downloads/ChatGPT-1.2026.139

unzip -p 6448311069_1.2026.139.ipa \
  'Payload/*.app/Info.plist' \
  > /tmp/chatgpt-info.plist

plutil -p /tmp/chatgpt-info.plist | \
  grep -E 'CFBundleIdentifier|CFBundleShortVersionString|CFBundleVersion'
```

实测：

```text
"CFBundleIdentifier" => "com.openai.chat"
"CFBundleShortVersionString" => "1.2026.139"
"CFBundleVersion" => "26320156439"
```

## 7. 检查 iPhone

连接 iPhone、解锁，并信任当前 Mac。

```bash
idevice_id -l
```

查看设备信息：

```bash
ideviceinfo | grep -E 'DeviceName|ProductType|ProductVersion'
```

实测：

```text
ProductType: iPhone11,2
ProductVersion: 18.1
```

## 8. 处理当前 ChatGPT

建议在 iPhone 中：

```text
设置 → 通用 → iPhone 储存空间 → ChatGPT → 卸载 App
```

优先选择 **卸载 App（Offload App）**，而不是直接删除，以尽量保留本地 Documents & Data。

同时建议关闭：

```text
设置 → App → App Store → App 更新
```

避免降级后被自动更新。

## 9. 安装旧版 ChatGPT

```bash
ideviceinstaller install \
  ~/Downloads/ChatGPT-1.2026.139/6448311069_1.2026.139.ipa
```

实测成功：

```text
Installing 'com.openai.chat'
Install: CreatingStagingDirectory (5%)
Install: ExtractingPackage (15%)
Install: InspectingPackage (20%)
Install: PreflightingApplication (30%)
Install: VerifyingApplication (40%)
Install: CreatingContainer (50%)
Install: InstallingApplication (60%)
Install: PostflightingApplication (70%)
Install: SandboxingApplication (80%)
Install: GeneratingApplicationMap (90%)
Install: InstallComplete (100%)
Install: Complete
```

## 10. 常见问题

### Unicorn 初始化超时

若出现：

```text
failed to initialize SAP action signer
...
save Unicorn download: context deadline exceeded
```

可尝试重新运行，或手动预置 Unicorn runtime。详见 `scripts/check-env.sh` 注释。

### `get-version-metadata` 出现 EOF

若出现：

```text
failed to read remote file size
failed to make round trip: EOF
```

通常是 Apple CDN 临时连接中断，重试即可。

### 下载速度慢

Apple CDN 速度会受网络出口和节点调度影响，可更换网络或代理出口。

### 安装成功但 UI 还是新的

说明部分体验可能由服务端 Feature Flag / A/B Test 控制，旧客户端不一定能恢复全部旧 UI。

## 脚本

```text
scripts/check-env.sh
scripts/find-version.sh
scripts/download.sh
scripts/install.sh
scripts/publish.sh
```

## 安全建议

仓库中的 `.gitignore` 已忽略：

```text
*.ipa
*.mobileprovision
.env
.DS_Store
```

不要提交 Apple 账户密码、2FA 验证码、临时 CDN `accessKey` 或 IPA 文件。

## License

MIT
