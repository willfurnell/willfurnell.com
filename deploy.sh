#!/usr/bin/env sh

#------------------------------------------------------------------------------
# @file
# Builds a Hugo project and deploys it to a web server with Rsync.
#------------------------------------------------------------------------------

# Exit on error or undefined variables
set -eu

# Configuration
SSH_USER="will"
SSH_HOST="atlas.wfv.me"
SSH_PORT="22"
SRC="public/"
DEST="/var/www/willfurnell.com/public_html/"

# Build
hugo build \
  --cleanDestinationDir \
  --gc \
  --minify

# Deploy
rsync \
  --checksum \
  --chmod=D755,F644 \
  --compress \
  --delete \
  --perms \
  --recursive \
  --rsh="ssh -p ${SSH_PORT}" \
  --verbose \
  "${SRC}" "${SSH_USER}@${SSH_HOST}:${DEST}"