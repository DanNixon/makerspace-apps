#!/bin/sh

{
  echo "#"
  echo "# This is a generated file!"
  echo "#"
  echo

  # https://artifacthub.io/packages/helm/grafana-community/grafana
  helm template \
    grafana-community \
    grafana \
    --repo https://grafana-community.github.io/helm-charts \
    --version "14.7.0" \
    --namespace grafana \
    --values src/values.yml

  cat src/k8s/*.yml
  cat src/k8s/dashboards/*.yml
} > rendered.yml
