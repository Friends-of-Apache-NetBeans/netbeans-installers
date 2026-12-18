# Apache NetBeans installer builds

This repository contains the configuration and build system for the
Friends of Apache NetBeans installers of [Apache NetBeans](https://netbeans.apache.org).

## Build

Links and hashes of Apache NetBeans, the bundled JDK runtimes, and the NBPackage
installer build tool are configured in the `build.properties` file. This file
also contains the version number to write into each installer. Other configuration
for individual packages is included in the `config` files passed in to NBPackage.

Installers are built using the workflow at `.github/workflows/build.yaml`. This
workflow is triggered manually from the `Actions/Build` page using the
`Run workflow` button and selecting the required installers.

The workflow uses the `Exec.java` single source file to download and verify the
required packages, as well as to configure and execute NBPackage.

For local Linux AppImage builds, place the x86_64 appimagetool 1.9.1 executable
at `cache/appimagetool-x86_64.AppImage` and the target's
[type2 runtime 20251108](https://github.com/AppImage/type2-runtime/releases/tag/20251108)
at `cache/runtime-x86_64` or `cache/runtime-aarch64`. The wrapper verifies the
runtime checksum before invoking appimagetool. Both targets use the x86_64 tool
on an x86_64 host; set `APPIMAGE_EXTRACT_AND_RUN=1` if FUSE is unavailable.

AppImage mount paths can change between launches; NetBeans 32 may encounter
module cache errors on subsequent starts. See
[apache/netbeans#9923](https://github.com/apache/netbeans/pull/9923).

At the end of the workflow run, each built installer can be found in a zip file
on the workflow output page.

## Build for the public

When you want to build for the public, you may want to follow the instructions on the [wiki](https://github.com/Friends-of-Apache-NetBeans/netbeans-installers/wiki/) of this repository.
That also describes the GitHub Actions you have to trigger on the companion repository [netbeans-installers-site](https://github.com/Friends-of-Apache-NetBeans/netbeans-installers-site/)  to update the [Friends-of-Apache-NetBeans installers'](https://installers.friendsofapachenetbeans.org) website.

## Legal

These packages are provided without warranty, and under the licenses and terms of
the bundled software. Please make sure you're familiar with all terms before downloading.
Apache NetBeans is provided under the terms of the
[Apache Software License](https://github.com/apache/netbeans/blob/master/LICENSE).
Some of the packages include an [Azul Zulu](https://www.azul.com/downloads/) build of OpenJDK.
Please see terms and licenses linked for the relevant JDK.

Apache, Apache NetBeans and the Apache NetBeans logo are trademarks or registered
trademarks of the Apache Software Foundation. Azul and Azul Zulu are trademarks or
registered trademarks of Azul Systems, Inc. Java and OpenJDK are registered trademarks
of Oracle and/or its affiliates. All other trademarks are the property of their
respective holders and used here only for identification purposes.
