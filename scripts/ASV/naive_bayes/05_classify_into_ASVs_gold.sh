#!/bin/bash
#SBATCH --job-name="classify_ref"


mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/05_taxonomy/exported_taxonomy_naive_bayes_nontrimmed_goldstandard"
DB="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/mock_gold_standard_ITS2.fasta"
headerless_taxonomy="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/goldstandard-taxonomy-noheader.tsv"
export_place="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/05_qiime"
output_sequences="${export_place}/gold_DB_ITS2_sequences.qza"
output_taxonomy="${export_place}/gold_DB_ITS2_taxonomy.qza"

#qiime tools import \
 # --type 'FeatureData[Sequence]' \
  #--input-path ${DB} \
  #--output-path ${output_sequences}

#qiime tools import \
#  --type 'FeatureData[Taxonomy]' \
#  --input-format HeaderlessTSVTaxonomyFormat \
#  --input-path ${headerless_taxonomy} \
#  --output-path ${output_taxonomy}

#  --output-path ${output_taxonomy}

#qiime metadata tabulate \
#  --m-input-file ${output_taxonomy} \
#  --o-visualization "${export_place}/taxonomy.qzv"
#qiime feature-table tabulate-seqs \
#  --i-data ${output_sequences} \
#  --o-visualization "${export_place}/sequences.qzv"

#dereplicated_seqs="${export_place}/gold_sequences_derep.qza"
#dereplicated_taxa="${export_place}/gold_taxonomy_derep.qza"

#qiime rescript dereplicate \
#  --i-sequences ${output_sequences} \
#  --i-taxa ${output_taxonomy} \
#  --p-mode majority \
#  --o-dereplicated-sequences ${dereplicated_seqs} \
#  --o-dereplicated-taxa ${dereplicated_taxa}

#qiime feature-classifier fit-classifier-naive-bayes \
#  --i-reference-reads ${dereplicated_seqs}\
#  --i-reference-taxonomy ${dereplicated_taxa} \
#  --o-classifier "${export_place}/gold_classifier.qza"

classifier="${export_place}/gold_classifier.qza"
input_data="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV"
rep_seqs="${input_data}/03_qiime_denoised/rep-seqs_nontrimmed.qza"
taxonomy="${input_data}/05_taxonomy/taxonomy_ref_naivebayes_nontrimmed.qza"

qiime feature-classifier classify-sklearn \
  --i-classifier "${classifier}" \
  --i-reads "${rep_seqs}" \
  --o-classification "${taxonomy}"

qiime metadata tabulate \
  --m-input-file "${taxonomy}" \
  --o-visualization "${taxonomy/.qza/.qzv}"

qiime tools export \
  --input-path "${taxonomy}" \
  --output-path "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/05_taxonomy/exported_taxonomy_naive_bayes_nontrimmed_goldstandard"

echo "Taxonomy: ${taxonomy}"
