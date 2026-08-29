# ChatGPT iOS Downgrade

A practical guide for downloading an older ChatGPT iOS build from Apple's App Store using `ipatool`, then installing it on an iPhone with `ideviceinstaller`.

> Tested on: iPhone XS / iOS 18.1 / Apple Silicon Mac  
> Tested target: ChatGPT `1.2026.139`  
> App Store ID: `6448311069`  
> Bundle ID: `com.openai.chat`  
> External Version ID: `885917524`

## Requirements

```bash
brew install ipatool libimobiledevice ideviceinstaller
```

## Login

```bash
ipatool auth login --email "your-apple-id@example.com"
```

## Find versions

```bash
ipatool list-versions -i 6448311069
```

Check a specific External Version ID:

```bash
ipatool get-version-metadata \
  -i 6448311069 \
  --external-version-id 885917524 \
  --verbose
```

Tested result:

```text
displayVersion=1.2026.139
externalVersionID=885917524
releaseDate=2026-05-23T02:13:22Z
success=true
```

## Download

```bash
mkdir -p ~/Downloads/ChatGPT-1.2026.139
cd ~/Downloads/ChatGPT-1.2026.139

ipatool download \
  -i 6448311069 \
  --external-version-id 885917524
```

## Install

Before installing, connect and trust the iPhone:

```bash
idevice_id -l
ideviceinfo | grep -E 'DeviceName|ProductType|ProductVersion'
```

Then install:

```bash
ideviceinstaller install \
  ~/Downloads/ChatGPT-1.2026.139/6448311069_1.2026.139.ipa
```

Successful output ends with:

```text
Install: InstallComplete (100%)
Install: Complete
```

## Notes

- No jailbreak is required.
- No full Xcode installation is required.
- The IPA is downloaded from Apple's App Store infrastructure.
- Do not commit IPA files, Apple ID credentials, 2FA codes, or temporary App Store access URLs.
- Old clients may still receive server-side feature flags, so downgrading does not guarantee every old UI element will return.

## License

MIT
