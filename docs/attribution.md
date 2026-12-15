# Attribution and publication scope

This repository is a portfolio snapshot of an educational APB–UART project, based on its approved V3 RTL package. It documents the implemented design and verifiable evidence. It does not infer individual authorship or claim that one person authored every component, test, tool flow or review.

The [public testbench](../public-tests/README.md) comes from ET4030 course staff. The testplan guide credits Nguyễn Đức Minh – SEEE – HUST & AI Assistant. The encrypted suite remains private. Historical logs report those tests' observed outcomes; they do not include the test implementation. Internal core/SPI testbench sources are copied from the approved V3 package, unchanged. The Python runner and packaging are adapted to work from this repository's root. The manifest gives source-relative paths and exact hashes.

Questa log banners and copyright notices are preserved as historical simulator output. No Questa executable, license, configuration, runtime, coverage database, PDK, standard-cell model, third-party source library or authentication file is included. Tool names, project names and third-party material retain their respective owners' rights.

No blanket license grant has been added. The owner must establish the applicable redistribution permissions before public release, especially for educational source material and archived third-party output. Inclusion of a filename or tool name is not a claim of permission or endorsement.

## Evidence handling

Copied text evidence is sanitized only by substituting absolute paths beginning `/home/`, `/tmp/`, or `/var/tmp/` with `<LOCAL_PATH>`. Results, counts, timestamps, messages and tool notices are retained. Large detailed STA reports are additionally compressed with gzip. Each manifest entry records the original and published SHA-256, path-substitution count and any compression. No PASS/FAIL marker is rewritten.

Generated portable output is kept separately from historical Questa runs. The committed portable snapshot has the same path sanitization, with its local run directories and sources recorded as relative paths. Locally generated future runs are ignored by Git and may contain the caller's own filesystem paths.
