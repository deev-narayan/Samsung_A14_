# 🔓 Samsung Galaxy A14 5G (SM-A146B) Root, Knox Guard / KG & MDM Bypass Guide

[![GitHub Repo](https://img.shields.io/badge/GitHub-deev--narayan%2FSamsung__A14-blue?logo=github)](https://github.com/deev-narayan)
[![Device](https://img.shields.io/badge/Device-Samsung%20Galaxy%20A14%205G%20(SM--A146B)-green?logo=android)](https://www.samsung.com)
[![Chipset](https://img.shields.io/badge/SoC-Samsung%20Exynos%201330%20(5nm)-orange)](https://www.samsung.com)
[![Magisk](https://img.shields.io/badge/Root-Magisk%20v31.1-red?logo=magisk)](https://github.com/topjohnwu/Magisk)
[![MDM Status](https://img.shields.io/badge/Knox%20Guard%20%2F%20MDM-Permanently%20Defeated-brightgreen)](#-defeating-knox-guard-kg--zero-touch-lock)

> **The definitive, tested guide to unlocking bootloader, downloading stock firmware via Frija, extracting and patching AP tar with Magisk, flashing via Odin, and permanently disabling Samsung Knox Guard (KG), Knox Mobile Enrollment (KME), and institutional MDM locks on the Samsung Galaxy A14 5G (SM-A146B / Exynos 1330 / One UI).**

---

## 📑 Table of Contents
1. [End-to-End Workflow Diagram](#-end-to-end-workflow-diagram)
2. [Device Architecture & Profile](#-device-architecture--profile)
3. [Step 0: One-Click Environment Setup (Windows)](#step-0-one-click-environment-setup-windows)
4. [Step 1: Unlocking Bootloader (OEM Unlocking)](#step-1-unlocking-bootloader-oem-unlocking)
5. [Step 2: Downloading Stock Firmware & Extracting AP](#step-2-downloading-stock-firmware--extracting-ap)
6. [Step 3: Patching boot.img with Magisk v31+](#step-3-patching-bootimg-with-magisk-v31)
7. [Step 4: Flashing Patched AP Tar via Odin](#step-4-flashing-patched-ap-tar-via-odin)
8. [Step 5: Defeating Knox Guard (KG) & MDM (`block_mdm.bat`)](#-defeating-knox-guard-kg--zero-touch-lock)

---

## 🗺️ End-to-End Workflow Diagram

```mermaid
flowchart TD
    A["Phone Powered Off / Setup"] --> B["Enable OEM Unlocking in Developer Options"]
    B --> C["Boot into Download Mode & Unlock Bootloader<br/>(Hold Vol Up + Vol Down, Long press Vol Up)"]
    C --> D["Download Stock Firmware via Frija<br/>(Model: SM-A146B, CSC: INS)"]
    D --> E["Extract AP tar.md5 -> Extract boot.img"]
    E --> F["Transfer boot.img to Phone & Patch via Magisk App"]
    F --> G["Pull magisk_patched.img to PC, TAR into AP_magisk.tar"]
    G --> H["Flash AP_magisk.tar, BL, CP, HOME_CSC via Odin v3.14.1"]
    H --> I["Boot into Android & Complete Setup OFFLINE"]
    I --> J["Run block_mdm.bat / ./block_mdm.sh<br/>(Neutralizes Knox Guard & KGClient)"]
    J --> K["🎉 Safe Personal Phone with Permanent Magisk Root!"]
```

---

## 📱 Device Architecture & Profile

| Property | Value / Specification |
| :--- | :--- |
| **Model Name** | Samsung Galaxy A14 5G (SM-A146B / SM-A146B/DS) |
| **Processor (SoC)** | Samsung Exynos 1330 (5 nm, Octa-core) |
| **Partitioning Scheme** | A/B Dynamic Partitions (VNDR / V-AB) |
| **Boot Image** | `boot.img` (Contains ramdisk for Magisk initramfs injection) |
| **Flashing Tool** | Samsung Odin v3.14.1 |
| **Security Suite** | Samsung Knox, Knox Guard (KG), Knox Mobile Enrollment (KME), Google Zero-Touch |

---

## 🛠️ Step-by-Step Walkthrough

### Step 0: One-Click Environment Setup
Run **`setup_windows.bat`** as Administrator to prepare directories and download Magisk APK.

### Step 1: Unlocking Bootloader (OEM Unlocking)
1. Go to **Settings -> About phone -> Software information**, and tap **Build number** 7 times until *"Developer mode has been turned on"* appears.
2. Go back to main **Settings -> Developer options**, and toggle ON **OEM unlocking**.
3. Power off your phone completely.
4. Hold **Volume Up + Volume Down** simultaneously and connect the USB cable to your PC.
5. You will see the Warning screen. Long-press **Volume Up** to unlock the bootloader. *(Note: This will factory reset your device).*

### Step 2: Downloading Stock Firmware & Extracting AP
1. Download **Frija** (Samsung firmware downloader tool).
2. Enter Model: `SM-A146B` and CSC: `INS` (or your region CSC). Click **Check Update** and **Download**.
3. Extract the downloaded firmware zip to get 5 files: `AP_...`, `BL_...`, `CP_...`, `CSC_...`, and `HOME_CSC_...`.
4. Extract `boot.img` (and `vbmeta.img`) from the `AP_...tar.md5` archive using 7-Zip or WinRAR.

### Step 3: Patching boot.img with Magisk
1. Install `Magisk-v31.1.apk` on your phone (or via `phone_backup/Magisk.apk`).
2. Transfer `boot.img` to your phone storage.
3. Open Magisk app -> Tap **Install** next to Magisk -> **Select and Patch a File** -> Choose `boot.img`.
4. Copy the resulting `magisk_patched_[random].img` back to your PC via USB/MTP.
5. Rename it to `boot.img`, then pack it into a tar archive named `AP_magisk.tar` (containing `boot.img` and `vbmeta.img` with disabled vbmeta).

### Step 4: Flashing via Odin
1. Put phone back into **Download Mode** (Volume Up + Volume Down + USB cable).
2. Open **Odin v3.14.1**:
   - **AP**: Select `AP_magisk.tar`
   - **BL**: Select `BL_...`
   - **CP**: Select `CP_...`
   - **CSC**: Select `HOME_CSC_...` (or `CSC_...` if you want a clean wipe).
3. Click **Start**. Once passed, the phone will reboot.

### Step 5: Defeating Knox Guard (KG) & MDM
1. Complete initial setup **OFFLINE** (do not connect to Wi-Fi yet!).
2. Enable USB Debugging in Developer Options.
3. Run **`block_mdm.bat`** on your PC to permanently neutralize Knox Guard (`kgclient`) and Zero-Touch locks.
