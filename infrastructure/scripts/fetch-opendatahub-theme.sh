#!/usr/bin/env sh
# SPDX-FileCopyrightText: NOI Techpark <digital@noi.bz.it>
#
# SPDX-License-Identifier: CC0-1.0

# Places the Open Data Hub login theme in themes/opendatahub, taken from opendatahub-platform
# (deploy/keycloak-theme/opendatahub) at the commit in themes/opendatahub.ref. The theme is
# maintained there; this repository only pins which commit the image carries.
set -eu

cd "$(dirname "$0")/../.."
ref=$(tr -d ' \n' < themes/opendatahub.ref)

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL "https://codeload.github.com/noi-techpark/opendatahub-platform/tar.gz/$ref" | tar -xz -C "$tmp"

rm -rf themes/opendatahub
cp -R "$tmp"/*/deploy/keycloak-theme/opendatahub themes/opendatahub
echo "themes/opendatahub from opendatahub-platform $ref"
