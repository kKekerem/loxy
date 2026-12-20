# LoxyOS

LoxyOS is an independent Android ROM project based on AOSP Android 17. Development covers the Android emulator and device bring-up for the Redmi Note 8 Pro (`begonia`). Loxy changes include launcher and widget behavior, system apps, interface customization, and device integration.

## Source and build status

This repository is the project hub. [LoxyOS](LoxyOS/) contains launch and development tools. [Loxy-HQ](Loxy-HQ/) contains design notes and development scripts. [kKekerem](https://github.com/kKekerem) maintains the project.

LoxyOS source is published one Git repository per modified AOSP component. The original partial upload is available in this repository's Git history. Published components include [Launcher3](https://github.com/kKekerem/loxy-packages-apps-launcher3), [Calendar](https://github.com/kKekerem/loxy-packages-apps-calendar), [Dialer](https://github.com/kKekerem/loxy-packages-apps-dialer), [Messaging](https://github.com/kKekerem/loxy-packages-apps-messaging), and [LoxyCalendar](https://github.com/kKekerem/loxy-packages-apps-loxycalendar). Each repository exposes its source history on `android-17`.

Start with the [loxyos manifest and setup instructions](https://github.com/kKekerem/loxyos#readme). Google's Repo tool fetches pinned Loxy components from GitHub and unchanged AOSP projects from Google. The default manifest targets the x86-64 emulator. The optional Begonia manifest adds device source and requires locally supplied vendor and kernel files.

## Report an issue or contribute

For integration or device issues, [open an issue here](https://github.com/kKekerem/loxy/issues/new). Include the build target, the source commit or manifest revision, the steps to reproduce, and relevant logs with personal information removed. For a source change, open a pull request in the affected component repository and describe what you tested.

## Licenses

Original LoxyOS source code and build configuration authored by the project maintainer are available under [Apache-2.0](LICENSES/Apache-2.0.txt). AOSP and bundled third-party components retain their own license and attribution notices. Device binaries and release images require a separate distribution review.
