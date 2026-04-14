#!/bin/sh
# Build OpenSSL as the baseline TLS/DTLS library for iperf's DTLS 1.2
# performance-testing path.
#
# iperf links against this build by default (no --with-wolfssl flag),
# e.g.:   ./configure --with-openssl=${PREFIX}
#
# Usage: ./scripts/build-for-iperf.sh [PREFIX]
#   PREFIX defaults to /opt/openssl
set -eu

PREFIX="${1:-/opt/openssl}"

./Configure \
    --prefix="${PREFIX}" \
    --openssldir="${PREFIX}/ssl" \
    shared

make -j"$(nproc 2>/dev/null || echo 4)"
make install_sw

echo
echo "OpenSSL installed to ${PREFIX}"
echo "Build iperf with:  ./configure --with-openssl=${PREFIX}"
