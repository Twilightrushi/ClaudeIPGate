# ClaudeIPGate

ClaudeIPGate is a small AppleScript launcher for macOS. It checks the current public IP through a local HTTP proxy before opening Claude.

## Configure

Edit `ClaudeIPGate.applescript` before compiling:

```applescript
property permittedip : "YOUR_ALLOWED_PUBLIC_IP"
property proxyurl : "http://127.0.0.1:YOUR_PROXY_PORT"
```

For example, if your local proxy is listening on port `10808`, set:

```applescript
property proxyurl : "http://127.0.0.1:10808"
```

## Build the macOS app

After downloading this repository from GitHub, open Terminal and enter the project directory:

```bash
cd ~/Downloads/ClaudeIPGate
```

If you downloaded the repository as a ZIP file, the folder may be named `ClaudeIPGate-main` instead:

```bash
cd ~/Downloads/ClaudeIPGate-main
```

Compile the script into a macOS app:

```bash
osacompile -o ClaudeIPGate.app ClaudeIPGate.applescript
```

This creates `ClaudeIPGate.app` in the current folder. You can double-click it to run the launcher.

To install the compiled app into `/Applications`, either move it manually or compile directly to that location:

```bash
osacompile -o /Applications/ClaudeIPGate.app ClaudeIPGate.applescript
```

Then open `ClaudeIPGate.app` instead of opening Claude directly. If macOS blocks it the first time, right-click the app, choose **Open**, and confirm.

## Behavior

- If the detected public IP matches `permittedip`, the launcher opens `/Applications/Claude.app`.
- If the IP does not match, it shows a blocking dialog.
- If no IP lookup service can be reached, it shows a network error dialog.
