#!/usr/bin/env bash
# Descarga el sitio estatico desde el commit fijado del repo publico.
set -euo pipefail
SHA=b4b16ce82c3ce0ade38030716cf8e96d4e3286eb
rm -rf public && mkdir -p public
curl -fsSL "https://codeload.github.com/hectoruy/dsh-locale-es/tar.gz/${SHA}" | tar -xz -C public --strip-components=2 "dsh-locale-es-${SHA}/deshollinadores-del-este"
rm -f public/README.md public/contexto.md public/vercel.json
ls -la public public/img
