#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

publisher_releases_url=https://github.com/HL7/fhir-ig-publisher/releases
publisher_release_url=$(curl --fail --location --silent --show-error --max-time 20 \
    --output /dev/null --write-out '%{url_effective}' "$publisher_releases_url/latest")
publisher_version=${publisher_release_url#"$publisher_releases_url/tag/"}
if [[ ! "$publisher_version" =~ ^[[:alnum:]][[:alnum:]._-]*$ ]]; then
    printf 'No se pudo determinar la última versión de FHIR IG Publisher (%s).\n' "$publisher_release_url" >&2
    exit 1
fi

publisher_jar="input-cache/publisher-${publisher_version}.jar"
publisher_url="$publisher_releases_url/download/$publisher_version/publisher.jar"

if [[ ! -f "$publisher_jar" ]]; then
    mkdir -p input-cache
    download=$(mktemp "${publisher_jar}.XXXXXX")
    trap 'rm -f -- "$download"' EXIT
    echo "Descargando FHIR IG Publisher ${publisher_version}..."
    curl --fail --location --silent --show-error --output "$download" "$publisher_url"
    mv -- "$download" "$publisher_jar"
    trap - EXIT
fi

exec java -Dfile.encoding=UTF-8 -jar "$publisher_jar" -ig ig.ini "$@"
