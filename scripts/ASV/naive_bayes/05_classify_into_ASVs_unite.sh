#!/bin/bash
#SBATCH --job-name="qiime-asv"
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G


input_data="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV"
rep_seqs="${input_data}/03_qiime_denoised/rep-seqs_nontrimmed.qza"
classifier="${input_data}/04_qiime_classifier_UNITE/classifier.qza"
mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/05_taxonomy"
taxonomy="${input_data}/05_taxonomy/taxonomy_unite_naivebayes_nontrimmed.qza"
tax_visualization="${input_data}/05_taxonomy/taxonomy_unite_naivebayes_nontrimmed.qzv"

qiime feature-classifier classify-sklearn \
  --i-classifier "${classifier}" \
  --i-reads "${rep_seqs}" \
  --o-classification "${taxonomy}"

qiime metadata tabulate \
  --m-input-file "${taxonomy}" \
  --o-visualization "${tax_visualization}"

qiime tools export \
  --input-path "${taxonomy}" \
  --output-path "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/05_taxonomy/exported_taxonomy_naive_bayes_nontrimmed"

echo "Taxonomy: ${taxonomy}"

