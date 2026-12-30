# zhield-identity Helm chart

Deploys the `zhield-identity` ext_authz service.

The chart does **not** create the signing-key Secret. Create it before
installing the chart (or before the first rollout) in the release namespace:

```sh
go run ./cmd/zhield-identity --generate-key > current.jwk
kubectl -n zhield-core create secret generic zhield-identity-signing-key \
  --from-file=current.jwk=current.jwk
rm current.jwk
```

## Install

```sh
helm upgrade --install zhield-identity dist/zhield-identity \
  --namespace zhield-core \
  --create-namespace \
  --set image.repository=ghcr.io/zhield-io/zhield-identity \
  --set image.tag=dev
```

Or from the repository root:

```sh
make helm-deploy-identity IDENTITY_IMG=ghcr.io/zhield-io/zhield-identity:dev
```

If the resources were previously deployed with `config/identity` kustomize
manifests, either delete those resources first (the signing-key Secret is not
part of the kustomize overlay and is kept):

```sh
kubectl delete -k config/identity
make helm-deploy-identity IDENTITY_IMG=ghcr.io/zhield-io/zhield-identity:dev
```

Or let Helm adopt the existing objects on Helm 3.17+/4; add
`--force-conflicts` if Helm 4 reports field-manager conflicts from a previous
`kubectl set image`:

```sh
make helm-deploy-identity \
  HELM_EXTRA_ARGS="--take-ownership --force-conflicts" \
  IDENTITY_IMG=ghcr.io/zhield-io/zhield-identity:dev
```

## Verify

```sh
helm test zhield-identity --namespace zhield-core
kubectl -n zhield-core rollout status deployment/zhield-identity
```

Override values with `-f values.yaml` or `--set`; see `values.yaml` for all
options. The service ports (`9191` gRPC and `8080` HTTP) are consumed by the
Istio `extensionProvider` and access-log configuration in the infrastructure
repository.
