# Dotfiles

## Setup

1. Clone repository

   ```bash
   git clone git@github.com:martinstanicio/dotfiles.git
   ```

2. Generate a new SSH key

   ```bash
   ssh-keygen -t ed25519 -C "example@example.com"
   ```

3. Add the SSH key to your GitHub account (as an authentication and signing key)

4. Create empty Noctalia theme to keep Niri config from failing when importing `noctalia.kdl`

   ```bash
   mkdir -p ~/.config/niri
   touch ~/.config/niri/noctalia.kdl
   ```

   This file is updated when Noctalia first runs, but Niri will throw an error if it doesn't exist, keeping Noctalia from starting.
