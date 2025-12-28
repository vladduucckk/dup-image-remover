# Image Duplicates Remover 🖼️

A simple script to remove duplicate images of various formats on Unix-based systems (macOS and Linux). The script calculates the SHA256 hash of each image to detect duplicates and deletes the extra copies automatically.

---

## Supported Formats

- `.jpg`  
- `.jpeg`  
- `.svg`  

---

## Usage

1. Open a terminal and navigate to the directory:  
   ```bash
   cd <your_directory>

2. Make the script executable:
   ```bash
   chmod u+x remover_dup_images.sh

3. Run the script
   ```bash
   ./remover_dup_images.sh
