# kcg-lmstats

LLM usage statistics tool. Analyzes Claude Code usage data from local JSONL files.

Fork of [ccusage_go](https://github.com/kk-digital/ccusage_go) by [@SDpower](https://github.com/SDpower), which is a Go implementation of [ccusage](https://github.com/ryoppippi/ccusage) by [@ryoppippi](https://github.com/ryoppippi).

## Requirements

- Go 1.23 or higher
- Make (optional)

## Building

```bash
git clone https://github.com/kk-digital/kcg-lmstats.git
cd kcg-lmstats

# Build both lmstats and ccusage stub
make build

# Or build only lmstats
make build-lmstats

# Install to GOPATH/bin
make install
```

The build produces two binaries in `bin/`:
- `lmstats` - the main tool
- `ccusage` - stub that prints "use lmstats"

### Cross-platform builds

```bash
# Build for all platforms
make build-all

# Build for specific platform
make release-linux
make release-darwin
make release-windows

# Build all platforms
make release-all
```

## Usage

```bash
# Daily usage report
lmstats daily

# Monthly summary
lmstats monthly

# Weekly summary
lmstats weekly

# Session-based analysis
lmstats session

# 5-hour billing blocks
lmstats blocks

# Live monitoring with progress bars
lmstats blocks --live
```

### Options

```bash
# Filter by date range
lmstats daily --since 2025-01-01 --until 2025-01-31

# Output formats: table (default), json, csv
lmstats monthly --format json
lmstats session --format csv

# Custom timezone
lmstats daily --timezone America/New_York

# Recent activity only
lmstats blocks --recent
```

## Features

- Daily, weekly, monthly usage reports
- Session-based analysis
- 5-hour billing block tracking
- Live monitoring with gradient progress bars
- Multiple output formats (table, JSON, CSV)
- Timezone support
- Offline mode (no internet required)
- Parallel file processing
- Low memory footprint (~45 MB steady-state)

## Project Structure

```
kcg-lmstats/
├── cmd/
│   ├── lmstats/       # Main CLI entry point
│   └── ccusage/       # Stub (prints "use lmstats")
├── internal/
│   ├── calculator/    # Cost calculation
│   ├── commands/      # CLI command handlers
│   ├── loader/        # Data loading and parsing
│   ├── monitor/       # Live monitoring
│   ├── output/        # Formatting and display
│   ├── pricing/       # Price fetching and caching
│   └── types/         # Type definitions
├── docs/              # Documentation
└── test_data/         # Test fixtures
```

## License

[MIT](LICENSE)
