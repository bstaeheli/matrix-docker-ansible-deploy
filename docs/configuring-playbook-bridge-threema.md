<!--
SPDX-FileCopyrightText: 2026 Boris Stäheli

SPDX-License-Identifier: AGPL-3.0-or-later
-->

# Setting up Threema bridging (optional)

The playbook can install and configure [matrix-threema-bridge](https://github.com/bstaeheli/matrix-threema-bridge) for you.

The bridge links your existing Threema account to Matrix by pairing as an additional Threema device (multi-device), so your phone keeps working as usual. See the project's [documentation](https://github.com/bstaeheli/matrix-threema-bridge#readme) to learn what it does and why it might be useful to you.

## Adjusting the playbook configuration

To enable the bridge, add the following configuration to your `inventory/host_vars/matrix.example.com/vars.yml` file:

```yaml
matrix_threema_bridge_enabled: true

# The password protecting the bridge's local Threema key storage.
# Generate with: openssl rand -hex 32
# Do NOT change it later — it encrypts the Threema identity keys, and changing
# it silently would lock the bridge out of its own Threema session.
matrix_threema_bridge_key_storage_password: "YOUR_KEY_STORAGE_PASSWORD_HERE"
```

All other settings (appservice tokens, database, Docker networking, the Synapse registration) are derived and wired up automatically, like for the other bridges.

### Double puppeting

The bridge automatically performs double puppeting via the [Appservice Double Puppet](configuring-playbook-appservice-double-puppet.md) service, if that service is enabled. With it, your own Threema-side reactions, read receipts and messages (made e.g. on your phone) appear in Matrix under your real Matrix account instead of a bridge ghost.

## Installing

After configuring the playbook, run it with [playbook tags](playbook-tags.md) as below:

<!-- NOTE: let this conservative command run (instead of install-all) to make it clear that failure of the command means something is clearly broken. -->
```sh
ansible-playbook -i inventory/hosts setup.yml --tags=setup-all,start
```

The shortcut commands with the [`just` program](just.md) are also available: `just install-all` and `just setup-all`

`just install-all` is useful for maintaining your setup quickly ([2x-5x faster](../CHANGELOG.md#2x-5x-performance-improvements-in-playbook-runtime) than `just setup-all`) when its components remain unchanged. If you adjust your `vars.yml` to remove other components, you'd need to run `just setup-all`, or these components will still remain installed. Note these shortcuts run the `ensure-matrix-users-created` tag too.

The tag for `just` commands for this bridge is `threema-bridge` - for example: `just install-service threema-bridge`

## Moving an existing checkout from Codeberg

This fork of the playbook moved from Codeberg to GitHub, and the bridge's container image is now published at `ghcr.io/bstaeheli/matrix-threema-bridge`. If your checkout still points at Codeberg, switch it and update:

```sh
git remote set-url origin https://github.com/bstaeheli/matrix-docker-ansible-deploy.git
just update
```

Then run the playbook as described in [Installing](#installing). If you set `matrix_threema_bridge_container_image_registry_prefix` to `ghcr.io/` in your `vars.yml` file, you can remove that line, because it is the default now.

## Usage

Start a chat with `@threemabot:example.com` (where `example.com` is your base domain, not the `matrix.` domain), then send `!threema pair` and scan the QR code from the Threema app on your phone (Settings → Threema 2.0 for Desktop (Beta) → Add device). Send `!threema help` for the available commands, or see the bridge's [user guide](https://github.com/bstaeheli/matrix-threema-bridge/blob/main/docs/USER_GUIDE.md).

Once paired, incoming Threema messages create portal rooms in Matrix, and you can reply from Matrix as if using Threema itself.
