# Reverse Engineering Docker Labs (CYB307)

Docker-based reverse-engineering labs for CYB307, published for students.

## Start here

1. Do the Week 0 setup at home: [`SETUP.md`](SETUP.md) (install Docker Desktop, give it at least 4 GB of memory (5.5–6 GB recommended), download the images).
2. Check your machine (Windows: do the one-time step in the lab README first): `.\re.ps1 check-setup` (Windows PowerShell) or `make check-setup` (Mac/Linux).
3. Follow the lab README: [`labs/week01`](labs/week01/README.md).

Lab environments are added week by week. Your own work goes in `workspace/`
(its contents are not tracked by git).

Licensed under the MIT License. That covers this repository's own code and scripts.

## Third-party software

The lab images redistribute third-party software under its own licences: Ghidra (Apache-2.0),
GEF (MIT), capa, FLOSS and capa-rules (Apache-2.0), Eclipse Temurin (GPLv2 with Classpath Exception),
the linuxserver.io / KasmVNC base image (GPL), and Kali Linux packages (each under its own licence).

