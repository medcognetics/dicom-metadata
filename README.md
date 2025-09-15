# DICOM Metadata

Library and CLI interface for manipulating DICOM files, primarily focusing on DICOM to Parquet conversion and
the preparation of DICOM files for ingestion into a data warehouse. Note, [Data Wrangler](https://marketplace.visualstudio.com/items?itemName=ms-toolsai.datawrangler) is a great tool for inspecting Parquet files.

This package provides multiple CLI tools as separate binaries within a single Rust crate.

## Installation

```bash
cargo install --path .
```

This will install all three binaries: `dicom-to-parquet`, `collect-parquet`, and `dicom-symlink`.

## Usage

### Convert files Parquet

Use `dicom-to-parquet` to convert DICOM files to parquet. It accepts a directory of DICOM files to convert and an output directory to write the parquet files to. One Parquet file will be created for each DICOM file.

```
Convert DICOM files to parquet

Usage: dicom-to-parquet [OPTIONS] <SOURCE_DIR> <OUTPUT_DIR>

Arguments:
  <SOURCE_DIR>  Directory of DICOM files to process
  <OUTPUT_DIR>  Directory to write outputs to

Options:
      --header-only  Don't include pixel data in the output
      --hash         Include a hash of the pixel data in the output. Uses xxh3-64 with seed=0.
  -t, --tag <TAGS>   Override a DICOM tag with a constant value
  -s, --snake-case   Convert DICOM tag names to snake case
  -h, --help         Print help
  -V, --version      Print version
```

### Collect and Merge Parquet files

Use `collect-parquet` to collect individual DICOM parquet files into a single parquet file. It accepts a directory of parquet files to aggregate and an output path to write the aggregated parquet file to.

```
Aggregate Parquet files into a single file

Usage: collect-parquet <SOURCE_DIR> <OUTPUT_PATH>

Arguments:
  <SOURCE_DIR>   Directory of Parquet files to process
  <OUTPUT_PATH>  Path to write output to

Options:
  -h, --help     Print help
  -V, --version  Print version
```

### Create Symbolic Links for DICOM files

Use `dicom-symlink` to create symbolic links to DICOM files organized by StudyInstanceUID and SOPInstanceUID. This is useful for organizing DICOM files in a structured directory hierarchy.

```
Create symbolic links to DICOM files organized by metadata

Usage: dicom-symlink [OPTIONS] <SOURCE_DIR> <OUTPUT_DIR>

Arguments:
  <SOURCE_DIR>  Directory of DICOM files to process
  <OUTPUT_DIR>  Directory to write symbolic links to

Options:
      --resolve  Resolve symbolic links when creating new ones
  -h, --help     Print help
  -V, --version  Print version
```