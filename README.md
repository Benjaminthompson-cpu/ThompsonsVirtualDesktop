# Thompsons Virtual Desktop

A SwiftUI starter interface for an iPhone virtual desktop manager.

## Current status

This repository contains an early UI preview with Windows 11 and Ubuntu Linux machine cards. **It does not yet run virtual machines.** No QEMU/VM engine, guest operating-system images, VM boot support, or signed IPA is included.

## Build on a Mac

1. Install Xcode and XcodeGen.
2. Clone this repository.
3. Run `xcodegen generate` from the repository root.
4. Open `ThompsonsVirtualDesktop.xcodeproj` in Xcode and build for an iOS simulator or connected iPhone.

A distributable IPA requires Apple code signing and a valid provisioning profile. The GitHub Actions workflow currently builds for the iOS simulator only; it does not create a signed IPA.

## Next development stage

A real Windows/Linux VM implementation needs a compatible virtualization or emulation engine, guest images, storage and networking integration, and a solution compatible with iOS platform restrictions. The current machine cards are placeholders.
