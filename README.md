# Go Toolchain Docker Sandbox Kit

A practical project demonstrating how to build a reusable Docker Sandbox kit that provides a pinned Go toolchain and prepares a Go workspace.

## Project structure

```text
go-kit-demo/
├── README.md
├── go-toolchain/
│   ├── go-toolchain.dockerfile
│   └── go-toolchain.yaml
└── hello-go/
    ├── go.mod
    ├── go.sum
    └── main.go
```

## What the kit does

- Installs Go **1.27.1** from the official Go download archive.
- Adds the Go binary directory to `PATH`.
- Creates the Go workspace/module-cache directories.
- Downloads dependencies declared in the workspace's `go.mod` during sandbox installation.
- Sets `GOPROXY=https://proxy.golang.org` and `GOTOOLCHAIN=local`.
- Declares network access needed to retrieve Go modules.
- Provides agent context describing the Go environment and its constraints.

## Requirements

- Docker Desktop with Docker Sandbox support.
- The `sbx` command-line tool.
- An internet connection to download the Go archive and Go modules.

## Run the example

Open PowerShell and change to the project directory:

```powershell
cd path\to\go-kit-demo\hello-go
```

Create a sandbox using the custom kit:

```powershell
sbx run sbx/shell:latest --name hello-go --kit ../go-toolchain
```

Inside the sandbox, verify the Go installation:

```bash
go version
go env GOENV GOPROXY GOTOOLCHAIN
```

Run the sample application:

```bash
go run .
```

The application prints a randomly generated request ID, for example:

```text
request id: bce354b0-4415-45ae-854a-10320e10bcf5
```

Your request ID will be different each time.

## Remove the sandbox

Exit the sandbox, then run this in PowerShell:

```powershell
sbx rm hello-go -f
```

## Important files

- `go-toolchain/go-toolchain.dockerfile` builds a minimal filesystem containing the Go toolchain.
- `go-toolchain/go-toolchain.yaml` describes the kit, its network policy, lifecycle installation command, configuration file, and agent context.
- `hello-go/main.go` is the sample Go application.
- `hello-go/go.mod` declares the module and its dependency.
- `hello-go/go.sum` records dependency checksums.

## Learning outcomes

This project provided hands-on practice with:

- Docker multi-stage builds.
- Docker Sandbox mixin kits.
- YAML-based kit configuration.
- Sandbox lifecycle commands and files.
- Container network policies.
- Go toolchain and module management.

## Notes

The example was tested with the `sbx/shell:latest` sandbox workload. The Go toolchain version is pinned to `1.27.1` in the kit Dockerfile and kit descriptor. If you change the Go version, keep the version in those files and the agent-context instructions consistent.
