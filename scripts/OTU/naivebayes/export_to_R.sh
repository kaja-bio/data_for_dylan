#!/bin/bash
#SBATCH --job-name=="export_to_R"
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G

classified_dir="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_mini/illumina/OTU/vsearch_pipeline/qiime"
output_dir="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_mini/illumina/OTU/vsearch_pipeline/qiime/R_output"
for file in "${classified_dir}"/*qiime_009.qza; do
	sample=$(basename "${file}" .qza)

    qiime tools export \
        --input-path "${file}" \
        --output-path "${output_dir}/${sample}"
done
