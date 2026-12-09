# lint files
lint:
    prek run --all-files

# lint go files (run by the lint-go pre-commit hook)
_lint_go:
    #!/usr/bin/env bash
    set -e

    cd relay_forwarder
    go vet ./...
    golangci-lint run --fix

# run go tests
test:
    env -C relay_forwarder go test -race ./...

# Update golang dependencies
update-deps-go:
    #!/usr/bin/env bash
    set -e

    cd relay_forwarder
    go get -u
    go mod tidy
