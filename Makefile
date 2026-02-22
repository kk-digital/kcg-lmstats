.PHONY: build build-ccusage clean test lint install build-all

# Default target - build both lmstats and ccusage stub
build: build-lmstats build-ccusage

# Build lmstats binary (static with optimizations)
build-lmstats:
	CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats ./cmd/lmstats

# Build ccusage stub that prints deprecation message
build-ccusage:
	CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/ccusage ./cmd/ccusage

# Clean build artifacts
clean:
	rm -rf bin/
	go clean

# Run tests
test:
	go test -v ./...

# Run tests with coverage
test-coverage:
	go test -v -coverprofile=coverage.out ./...
	go tool cover -html=coverage.out -o coverage.html

# Run benchmarks
benchmark:
	go test -bench=. -benchmem ./...

# Lint code
lint:
	golangci-lint run

# Install to GOPATH
install:
	go install ./cmd/lmstats
	go install ./cmd/ccusage

# Multi-platform build (all static)
build-all:
	GOOS=linux GOARCH=amd64 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-linux-amd64 ./cmd/lmstats
	GOOS=darwin GOARCH=amd64 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-darwin-amd64 ./cmd/lmstats
	GOOS=darwin GOARCH=arm64 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-darwin-arm64 ./cmd/lmstats
	GOOS=windows GOARCH=amd64 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-windows-amd64.exe ./cmd/lmstats

# Release builds for different platforms
release-linux:
	@echo "Building Linux releases..."
	GOOS=linux GOARCH=amd64 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-linux-amd64 ./cmd/lmstats
	GOOS=linux GOARCH=arm64 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-linux-arm64 ./cmd/lmstats
	GOOS=linux GOARCH=386 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-linux-386 ./cmd/lmstats
	GOOS=linux GOARCH=arm GOARM=7 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-linux-armv7 ./cmd/lmstats

release-darwin:
	@echo "Building macOS releases..."
	GOOS=darwin GOARCH=amd64 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-darwin-amd64 ./cmd/lmstats
	GOOS=darwin GOARCH=arm64 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-darwin-arm64 ./cmd/lmstats

release-windows:
	@echo "Building Windows releases..."
	GOOS=windows GOARCH=amd64 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-windows-amd64.exe ./cmd/lmstats
	GOOS=windows GOARCH=386 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-windows-386.exe ./cmd/lmstats
	GOOS=windows GOARCH=arm64 CGO_ENABLED=0 go build -ldflags="-s -w" -o bin/lmstats-windows-arm64.exe ./cmd/lmstats

# Build all release targets
release-all: release-linux release-darwin release-windows
	@echo "All release builds completed!"

# Compress release binaries
compress-releases:
	@echo "Compressing release binaries..."
	@cd bin && for file in lmstats-linux-* lmstats-darwin-*; do \
		if [ -f $$file ]; then \
			tar -czf $$file.tar.gz $$file; \
			echo "Created $$file.tar.gz"; \
		fi \
	done
	@cd bin && for file in lmstats-windows-*.exe; do \
		if [ -f $$file ]; then \
			zip $$file.zip $$file; \
			echo "Created $$file.zip"; \
		fi \
	done

# Run go mod tidy
tidy:
	go mod tidy

# Format code
fmt:
	go fmt ./...

# Vet code
vet:
	go vet ./...

# All quality checks
check: fmt vet test

# Development build with debug info
dev:
	go build -gcflags="all=-N -l" -o bin/lmstats-dev ./cmd/lmstats

# Dynamic build (non-static, smaller size)
dynamic:
	go build -ldflags="-s -w" -o bin/lmstats-dynamic ./cmd/lmstats
