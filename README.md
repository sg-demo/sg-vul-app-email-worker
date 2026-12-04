# sg-vul-app-email-worker

Email worker: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-messaging`
- Version: 1.5.1

## Build

```
docker build -t email-worker .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.

## Operations

Helm values live in `deploy/values.yaml`. Page `team-messaging` for incidents.
