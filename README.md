# GitOps

Applications that Argo CD deploys to the cluster from [cn_observ_infra](https://github.com/cn-observ/cn_observ_infra).

## Requirements

- SSH access to the bastion from cn_observ_infra

## Deploy

Push to `main`, Argo CD applies the change.

## Commands

Argo CD at `https://localhost:8443`:

```bash
ssh -N -L 8443:10.10.0.12:30443 debian@86.119.31.129
```

Prometheus at `http://localhost:9090`:

```bash
ssh -N -L 9090:10.10.0.12:30090 debian@86.119.31.129
```

Grafana at `http://localhost:3000`:

```bash
ssh -N -L 3000:10.10.0.12:30300 debian@86.119.31.129
```