#!/bin/sh

{
  echo "#"
  echo "# This is a generated file!"
  echo "#"
  echo

  # https://artifacthub.io/packages/helm/cert-manager/cert-manager
  helm template \
    cert-manager \
    cert-manager \
    --repo https://charts.jetstack.io \
    --version "v1.21.3" \
    --namespace cert-manager \
    --values src/values.yml

  cat src/k8s/*.yml
} > rendered.yml
