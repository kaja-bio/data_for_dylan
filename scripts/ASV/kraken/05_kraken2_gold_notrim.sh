#!/bin/bash
#SBATCH --job-name="kraken2_asv"
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G

output_dir="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/05_taxonomy_qiime_kraken_gold"
mkdir -p "$output_dir"

KRAKEN_DB_PATH="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/gold_standard_kraken/kraken_db"

exported_fasta="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/03_qiime_denoised/exported_seqs_nontrimmed/dna-sequences.fasta"
kraken_output="${output_dir}/kraken2_assignments_nontrimmed.tsv"
qiime_format_tax="${output_dir}/kraken2_qiime_input_nontrimmed.tsv"


echo "Running Kraken2 classification..."
kraken2 --db "$KRAKEN_DB_PATH" \
        --threads $SLURM_CPUS_PER_TASK \
        --confidence 0.1 \
        --output "$kraken_output" \
        --report "${output_dir}/kraken2_report_nontrimmed.txt" \
        "$exported_fasta"

echo "Done"
