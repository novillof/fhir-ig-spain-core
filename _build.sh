#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

publisher_jar=input-cache/publisher.jar
publisher_url=https://github.com/HL7/fhir-ig-publisher/releases/download/3.0.9/publisher.jar

if [[ ! -f "$publisher_jar" ]]; then
    mkdir -p input-cache
    download=$(mktemp "${publisher_jar}.XXXXXX")
    trap 'rm -f -- "$download"' EXIT
    echo "Descargando FHIR IG Publisher 3.0.9..."
    curl --fail --location --silent --show-error --output "$download" "$publisher_url"
    mv -- "$download" "$publisher_jar"
    trap - EXIT
fi

exec java -Dfile.encoding=UTF-8 -jar "$publisher_jar" -ig ig.ini "$@"
