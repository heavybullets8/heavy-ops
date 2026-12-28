#!/usr/bin/env bash
set -euo pipefail
repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
yq 'select(.kind == "PrometheusRule") | .spec' \
  "$repo_dir/kubernetes/apps/observability/kube-prometheus-stack/app/dealer-agent.yaml" > "$work/dealer-agent.rules.yaml"
cp "$repo_dir/.github/prometheus/dealer-agent.test.yaml" "$work/"
promtool check rules "$work/dealer-agent.rules.yaml"
promtool test rules "$work/dealer-agent.test.yaml"
