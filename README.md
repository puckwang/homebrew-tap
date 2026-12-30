# homebrew-tap
Homebrew tap for Puck's tools, including uran

## uran

[uran](https://github.com/puckwang/uran) 需要 macOS (Apple Silicon)：

```sh
brew install puckwang/tap/uran
```

`Formula/uran.rb` 的版本由 uran 的 release workflow 在每次釋出後更新。安裝後的設定見 [uran 的安裝說明](https://github.com/puckwang/uran/blob/master/docs/installation.md)。

## uran 測試版

`uran-beta` 在本機編譯 uran 的 `feature/beta` 分支，支援 macOS (Apple Silicon) 與 Linux。指令同樣是 `uran`，一次只能用一個。它會升級 `~/.uran`，正式版之後打不開，先備份。裝過正式版時，先執行 `brew unlink uran`。

```sh
brew install --HEAD puckwang/tap/uran-beta
```

更新到分支的最新內容 (單獨的 `brew upgrade` 不會)：

```sh
brew upgrade --fetch-HEAD uran-beta
```
