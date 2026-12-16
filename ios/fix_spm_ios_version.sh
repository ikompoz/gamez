#!/bin/sh
# Copyright (c) 2026 Samvel Poghosyan. All rights reserved.
#
# Kept for the habit from the other apps: the same repair as
# scripts/patch_ios_deployment_target.sh (iOS 15.0 in the generated Swift
# package), runnable from the ios/ folder.
exec bash "$(dirname "$0")/../scripts/patch_ios_deployment_target.sh"
