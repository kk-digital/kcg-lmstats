package main

import (
	"context"
	"fmt"
	"os"

	"github.com/kk-digital/kcg-lmstats/internal/commands"
	"github.com/spf13/cobra"
)

var version = "v1.0.0"

func main() {
	ctx := context.Background()

	rootCmd := &cobra.Command{
		Use:     "lmstats",
		Short:   "LLM usage statistics tool",
		Long:    `A CLI tool for analyzing Claude Code usage data from local JSONL files.`,
		Version: version,
	}

	rootCmd.AddCommand(
		commands.NewDailyCommand(),
		commands.NewMonthlyCommand(),
		commands.NewWeeklyCommand(),
		commands.NewSessionCommand(),
		commands.NewBlocksCommand(),
		commands.NewMonitorCommand(),
	)

	if err := rootCmd.ExecuteContext(ctx); err != nil {
		fmt.Fprintf(os.Stderr, "Error: %v\n", err)
		os.Exit(1)
	}
}
