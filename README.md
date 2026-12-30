# homebrew-tap
Homebrew tap for Puck's tools, including uran

## uran

[uran](https://github.com/puckwang/uran) 需要 macOS (Apple Silicon)：

```sh
brew install puckwang/tap/uran
```

測試版 (和正式版的指令同名，一次只能用一個，會升級 `~/.uran`，先備份)：

```sh
brew unlink uran
brew install puckwang/tap/uran-beta
```

`Formula/uran.rb` 的版本由 uran 的 release workflow 在每次釋出後更新。安裝後的設定見 [uran 的安裝說明](https://github.com/puckwang/uran/blob/master/docs/installation.md)。
