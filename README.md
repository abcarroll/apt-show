# apt-show

Inspect Debian or Ubuntu packages before installing them. One command groups package records, changelogs and file paths by package.

```bash
./apt-show curl wget
./apt-show --offline bash
./apt-show --no-pager git > git-report.txt
```

Uses Bash and the system APT and dpkg tools. No root privileges are needed to inspect packages.

| Section | Source |
| --- | --- |
| Metadata | Local records from `apt-cache show` |
| Changelog | `apt-get changelog` may contact a remote server. Skip it with `--offline`. |
| Files | Optional `apt-file show` uses repository indexes. Offline mode or a missing or failed lookup falls back to `dpkg-query -L` for installed packages. |

Repository indexes must be current for accurate results. Repository paths can differ from the installed version. If you only need metadata, use `apt show PACKAGE`.

Output goes through `less` when available on a terminal. Redirected output is plain text. Options precede package names. Exit codes are 0 for successful metadata lookups, 1 for lookup or pager failure and 2 for invalid usage. Missing optional details are nonfatal.

## Build and install

```bash
bash test.sh
./mkdeb
sudo apt install ./apt-show_1.1_all.deb
```

The package includes Bash completion. Remove with `sudo apt remove apt-show`. The tests use local command doubles and require no network.

## License

MIT
