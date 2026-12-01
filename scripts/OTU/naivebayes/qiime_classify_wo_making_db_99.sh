#!/bin/bash
#SBATCH --job-name="qiime_make_unite"
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G

qiime_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/unite_ver2025-02-19_dynamic_fungi-Q2-2026.4.qza"
output_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/05_qiime"
cluster_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/04_vsearch"
cluster_file_forqiime=${cluster_path}/clusters_otu_99_009_uppercase.fasta
taxonomy_output=${output_path}/qiime_mapped_99_009.qza
classification=${output_path}/qiime_taxonomy_99.qza

qiime tools import \
  --input-path "${cluster_file_forqiime}" \
  --type 'FeatureData[Sequence]' \
  --output-path "${taxonomy_output}"

qiime feature-classifier classify-sklearn \
  --i-classifier "${qiime_path}" \
  --i-reads "${taxonomy_output}" \
  --o-classification "${classification}"

qiime metadata tabulate \
  --m-input-file "${classification}" \
  --o-visualization "${classification/.qza/.qzv}"

qiime tools export \
  --input-path "${classification}" \
  --output-path "${output_path}/exported_taxonomy_unite_99"
