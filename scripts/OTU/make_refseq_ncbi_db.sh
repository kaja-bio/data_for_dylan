#!/bin/bash
#SBATCH --job-name="make_ncbi_db_kraken"
#SBATCH --mem-per-cpu=16G
#SBATCH --cpus-per-task=8

KRAKEN_DB="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/refseq_kraken2_its"
NCBI_FASTA="$KRAKEN_DB/fungi.ITS.fasta"

echo "Downloading Kraken2 taxonomy..."
kraken2-build --db "$KRAKEN_DB" 

echo "Adding NCBI FASTA to Kraken2 library..."
kraken2-build --add-to-library "$NCBI_FASTA" --db "$KRAKEN_DB" --no-masking

echo "Building the Kraken2 database..."
kraken2-build --build --db "$KRAKEN_DB" --threads 8
