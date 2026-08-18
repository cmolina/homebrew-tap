# cmolina/homebrew-tap

Homebrew tap for personal tools and packages.

## Available Formulas

| Formula | Description |
|---|---|
| [`beeper-whatsapp-url`](Formula/beeper-whatsapp-url.rb) | Open `wa.me` / `api.whatsapp.com` WhatsApp links as chats in Beeper Desktop |

## Installation & Usage

```bash
# 1. Install the formula
brew install cmolina/tap/beeper-whatsapp-url

# 2. Configure Beeper token
mkdir -p ~/.config/beeper-whatsapp-url
echo "BEEPER_ACCESS_TOKEN=your_token_here" > ~/.config/beeper-whatsapp-url/config

# 3. Start the background service (starts automatically on login)
brew services start beeper-whatsapp-url
```

### Manage the Service

```bash
# Check status
brew services list

# Restart
brew services restart beeper-whatsapp-url

# Stop
brew services stop beeper-whatsapp-url
```
