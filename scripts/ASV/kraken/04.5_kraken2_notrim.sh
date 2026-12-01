#!/bin/bash
#SBATCH --job-name="kraken2_asv"
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G

#this is just so i can run it in the qiime environment

input_dir="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/03_qiime_denoised"
rep_seqs="${input_dir}/rep-seqs_nontrimmed.qza" 

exported_fasta="${input_dir}/query_seqs_nontrimmed.fasta"

echo "Exporting QIIME2 ASVs to FASTA..."
qiime tools export \
  --input-path "$rep_seqs" \
  --output-path "${input_dir}/exported_seqs_nontrimmed"

