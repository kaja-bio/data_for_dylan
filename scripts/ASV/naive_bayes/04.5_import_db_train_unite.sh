#!/bin/bash
#SBATCH --job-name="import_db_train.sh"
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G

mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/04_qiime_classifier_UNITE"
output_dir="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/04_qiime_classifier_UNITE"
ref_qza="${output_dir}/ref-seqs.qza"
ref_taxa="${output_dir}/ref-taxonomy.qza"
classifier="${output_dir}/classifier.qza"


unite_qiime_fasta="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/sh_qiime_release_19.02.2025/sh_refs_qiime_ver10_dynamic_19.02.2025.fasta"
unite_qiime_txt="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/sh_qiime_release_19.02.2025/sh_taxonomy_qiime_ver10_dynamic_19.02.2025.txt"

qiime tools import \
  --type 'FeatureData[Sequence]' \
  --input-path "${unite_qiime_fasta}" \
  --output-path "${ref_qza}"

qiime tools import \
  --type 'FeatureData[Taxonomy]' \
  --input-format HeaderlessTSVTaxonomyFormat \
  --input-path "${unite_qiime_txt}" \
  --output-path "${ref_taxa}"

qiime feature-classifier fit-classifier-naive-bayes \
  --i-reference-reads "${ref_qza}" \
  --i-reference-taxonomy "${ref_taxa}" \
  --o-classifier "${classifier}"

echo "Classifier: ${classifier}"
