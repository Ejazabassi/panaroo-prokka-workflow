#!/bin/bash

# Main project directory
PROJECT_DIR="/home/ejaz/01_panaroo"

# Input genome folder
INPUT_DIR="$PROJECT_DIR/fasta_genomes"

# Output folders
PROKKA_OUT="$PROJECT_DIR/prokka_output"
GFF_OUT="$PROJECT_DIR/gff_genomes"

# Create output folders if they do not exist
mkdir -p "$PROKKA_OUT"
mkdir -p "$GFF_OUT"

# Run Prokka for each genome file
for genome in "$INPUT_DIR"/*.fasta "$INPUT_DIR"/*.fa "$INPUT_DIR"/*.fna; do

    # Skip if no matching files are found
    [ -e "$genome" ] || continue

    # Get genome file name without extension
    base=$(basename "$genome")
    name="${base%.*}"

    # New result name
    new_name="${name}_prokka_v2"

    echo "Annotating genome: $name"
    echo "Saving result as: $new_name"

    prokka "$genome" \
        --outdir "$PROKKA_OUT/$new_name" \
        --prefix "$new_name" \
        --kingdom Bacteria \
        --cpus 8

    # Copy GFF file to gff_genomes folder with new name
    if [ -f "$PROKKA_OUT/$new_name/$new_name.gff" ]; then
        cp "$PROKKA_OUT/$new_name/$new_name.gff" "$GFF_OUT/$new_name.gff"
        echo "GFF copied: $GFF_OUT/$new_name.gff"
    else
        echo "Warning: GFF file not found for $new_name"
    fi

    echo "--------------------------------------"

done

echo "All genome annotations completed."