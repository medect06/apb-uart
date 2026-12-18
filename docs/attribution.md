# Attribution and publication scope

This repository is a portfolio snapshot of an educational APB–UART project, based on its approved V3 RTL package. It documents the implemented design and verifiable evidence. It does not infer individual authorship or claim that one person authored every component, test, tool flow or review.

The [public testbench](../public-tests/README.md) comes from ET4030 course staff. The testplan guide credits Nguyễn Đức Minh – SEEE – HUST & AI Assistant. The encrypted suite remains private. Only the public cases appear in the course regression results. Internal core/SPI testbench sources are copied from the approved V3 package, unchanged. The Python runner and packaging are adapted to work from this repository's root. The manifest gives source-relative paths and exact hashes.

Questa log banners and copyright notices are preserved as historical simulator output. No Questa executable, license, configuration, runtime, coverage database, PDK, standard-cell model, third-party source library or authentication file is included. Tool names, project names and third-party material retain their respective owners' rights.

No blanket license grant has been added. The owner must establish the applicable redistribution permissions before public release, especially for educational source material and archived third-party output. Inclusion of a filename or tool name is not a claim of permission or endorsement.

## Evidence handling

The [provenance manifest](../provenance.json) records source and published hashes. Local filesystem paths in text evidence are replaced with `<LOCAL_PATH>`. New tabular and text reports use normalized line endings. Physical design views retain their original bytes.

The simulation archive keeps status, check counts and tool diagnostics separate from the locally generated portable results. New run directories are ignored by Git and can contain local paths.
