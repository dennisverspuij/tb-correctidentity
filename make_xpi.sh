#!/bin/bash

# version with "v" v2.0.0
VVERSION=$(git describe --tags)

# version without v: 2.0.0
VERSION=$(echo $VVERSION | sed s/v//)

# create a backup
cp manifest.json manifest.json_backup

# release version
sed -i "s/_VERSION_WILL_BE_FILLED_BY_MAKE_XPI_SCRIPT_/${VERSION}/g" manifest.json
zip -FS -r correct_identity_${VVERSION}.xpi LICENSE THIRD_PARTY_NOTICES.md VENDOR.md *.html scripts _locales icons manifest.json icon.svg
echo "Created correct_identity_${VVERSION}.xpi"

# restore the original manifest
cp manifest.json_backup manifest.json
rm manifest.json_backup
