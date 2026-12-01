#!/bin/bash
#SBATCH --job-name=export_dada2_asvs
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G

BASE="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV"

input_data="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV"
rep_seqs="${input_data}/03_qiime_denoised/rep-seqs_nontrimmed.qza"

TABLE_QZA="${input_data}/03_qiime_denoised/output_table_nontrimmed.qza"

REP_EXPORT_DIR="${BASE}/00_export/rep_seqs_nontrimmed"
TABLE_EXPORT_DIR="${BASE}/00_export/table_nontrimmed"

mkdir -p "${REP_EXPORT_DIR}" "${TABLE_EXPORT_DIR}"

echo "Exporting ASV representative sequences..."

qiime tools export \
    --input-path "${rep_seqs}" \
    --output-path "${REP_EXPORT_DIR}"

echo "Exporting ASV feature table..."

qiime tools export \
    --input-path "${TABLE_QZA}" \
    --output-path "${TABLE_EXPORT_DIR}"

REP_FASTA="${REP_EXPORT_DIR}/dna-sequences_nontrimmed.fasta"

echo "Finished."
