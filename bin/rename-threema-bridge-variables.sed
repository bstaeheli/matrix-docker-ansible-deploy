# SPDX-FileCopyrightText: 2026 Boris Stäheli
#
# SPDX-License-Identifier: AGPL-3.0-or-later

# Renames the Threema bridge's variables in a vars.yml file (`matrix_threema_bridge_` -> `matrix_bridge_threema_`).
# See docs/configuring-playbook-bridge-threema.md
#
# Usage: sed -i.bak -E -f bin/rename-threema-bridge-variables.sed inventory/host_vars/matrix.example.com/vars.yml
#
# This only renames variables (at the start of a line, or used in a Jinja expression on one line).
# Values stay as they are, also quoted ones in a Jinja expression, because a database may be called e.g. `matrix_threema_bridge_test`.

s/^([[:space:]#"']*)matrix_threema_bridge_/\1matrix_bridge_threema_/
:expression
s/([{][{%]([^}]*[^}"'])?)matrix_threema_bridge_/\1matrix_bridge_threema_/
t expression

# Variables with a new name beyond the prefix
s/matrix_bridge_threema_as_token/matrix_bridge_threema_appservice_token/g
s/matrix_bridge_threema_hs_token/matrix_bridge_threema_homeserver_token/g
s/matrix_bridge_threema_sender_localpart/matrix_bridge_threema_appservice_bot_username/g
s/matrix_bridge_threema_bot_displayname/matrix_bridge_threema_appservice_bot_displayname/g
s/matrix_bridge_threema_bot_avatar/matrix_bridge_threema_appservice_bot_avatar/g
s/matrix_bridge_threema_database_type/matrix_bridge_threema_database_engine/g
s/matrix_bridge_threema_database_uri/matrix_bridge_threema_database_connection_string/g
