# Introduction

This guide describes how to install, configure, and use SpdxModel.

## Purpose

SpdxModel is a modern C# library for working with SPDX (Software Package Data Exchange) documents.
SPDX is an open standard, maintained by the Linux Foundation, for communicating software bill of materials
(SBOM) information, including components, licenses, copyrights, and security references.

The library provides a comprehensive in-memory model for reading, manipulating, and writing SPDX SBOM
files in JSON format, with full support for SPDX 2.2 and 2.3 specifications. It targets .NET Standard
2.0, .NET 10, and .NET 11, and builds and runs on Windows, Linux, and macOS. It is suitable for use in
.NET applications, tools, and CI/CD pipelines.

The figure below shows how the pieces fit together: your application builds and inspects an `SpdxDocument`, the
root of the object model, directly or through the `IO` subsystem that reads and writes SPDX JSON files, and uses the
`Transform` subsystem to add relationships without duplicates.

![Architecture: an application using the SpdxModel data model, the IO subsystem that reads and writes SPDX JSON
files, and the Transform subsystem](architecture.svg)

## Scope

This guide covers installation of the SpdxModel NuGet package, basic and advanced usage of the library
API, and troubleshooting common issues. It includes usage examples for reading and writing SPDX documents,
working with packages, files, snippets, relationships, and custom license references.

Prerequisites for using SpdxModel:

- .NET Standard 2.0, .NET 10.0, or .NET 11.0 (older runtimes, such as .NET Framework and
  .NET 8/9, use the .NET Standard 2.0 build)
- C# 12 or later

## References

- [REF-1] SpdxModel releases, <https://github.com/demaconsulting/SpdxModel/releases>
- [REF-2] SPDX Specification, <https://spdx.dev/>
