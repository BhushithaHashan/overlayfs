---

# 🧠 OverlayFS Linux Laboratory

A hands-on exploration of the **Overlay Filesystem (OverlayFS)**—the magic behind Docker containers and modern cloud infrastructure. This project demonstrates how Linux stacks multiple directories to create a single "merged" view, using **Copy-on-Write (CoW)** and **Whiteout** mechanisms.

## 🚀 The Concept: The "Sandwich" Filesystem

OverlayFS allows you to overlay the contents of one directory (the **upper** layer) onto another (the **lower** layer).

* **Lower Layer:** Read-only "Base Image" (e.g., Ubuntu OS).
* **Upper Layer:** Writable "Active Session" (where your changes live).
* **Merged View:** A virtual window that combines both into one.

## 🛠️ How it Works (The Internals)

### 1. The "Merged" Perspective (`ls`)

When you run `ls` inside the `merge` folder, the Linux Kernel performs a "lookup" in both layers simultaneously.

* If a file exists in both `upper` and `lower`, the one in `upper` **wins** and is shown.
* If it only exists in `lower`, it is "projected" up into the `merge` view.

### 2. The "Invisible" Delete (Whiteouts)

Since the `lower` layer is **Read-Only**, you cannot actually delete its files. Instead, OverlayFS uses a **Whiteout**.

* When you `rm` a file in the merged view, the Kernel creates a **Character Device** (marked with a `c`) in the `upper` folder.
* This device acts as "invisible paint," telling the filesystem: *"If you see this file in the lower layer, hide it from the user."*

---

## 💻 Usage

### 1. Prerequisites

You need a Linux environment with `sudo` privileges.

### 2. Run the Experiment

```bash
# Clone the lab
git clone <your-repo-link>
cd overlayfs

# Make the script executable
chmod +x overlaysetup.sh

# Run the laboratory setup
./overlaysetup.sh

```

### 3. Verification Script Logic

The `overlaysetup.sh` script automates the following:

1. **Mounting:** Uses `mount -t overlay` with specific `lowerdir`, `upperdir`, and `workdir` options.
2. **Simulation:** Creates base OS files in `lower/` and app files in `upper/`.
3. **The Reveal:** Shows you the combined content in `merge/`.

---

## 📂 Project Structure

* `overlaysetup.sh`: The main Bash automation script.
* `overlay_lab/`: (Generated at runtime)
* `lower/`: The immutable base layer.
* `upper/`: The storage for new changes and whiteouts.
* `work/`: The Kernel's private "cutting board" for atomic operations.
* `merge/`: The unified "Container" view.



---

## 🛡️ Permission Notes

You may notice some files in the `upper/` or `work/` directories are owned by `root`. This is because the **Linux Kernel** creates these system-level "Whiteout" devices itself. This project includes a `.gitignore` to prevent these system-locked files from interfering with your Git workflow.

---
