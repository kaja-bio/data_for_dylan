#!/bin/bash
#SBATCH --job-name="dada2_denoise_real"
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G

#from https://john-quensen.com/tutorials/processing-its-sequences-with-qiime2-and-dada2/
# and also https://docs.qiime2.org/2024.10/plugins/available/dada2/denoise-paired/

mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/03_qiime_denoised"
output_place="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/03_qiime_denoised"
non_trimmed_seqs="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/01_qiime_import/all_samples_demux.qza"

output_table="${output_place}"/output_table_nontrimmed.qza
rep_seqs="${output_place}"/rep-seqs_nontrimmed.qza
denoising_stats="${output_place}"/denoising-stats_nontrimmed.qza
base_transition_stats="${output_place}"/base_transition_stats_nontrimmed.qza

qiime dada2 denoise-paired \
	--i-demultiplexed-seqs ${non_trimmed_seqs} \
	--p-trunc-len-f 0 \
	--p-trunc-len-r 0 \
	--p-max-ee-f 2 \
	--p-max-ee-r 2 \
	--p-trunc-q 2 \
	--p-n-threads "${SLURM_CPUS_PER_TASK}" \
	--o-table ${output_table} \
	--o-representative-sequences ${rep_seqs} \
	--o-denoising-stats ${denoising_stats} \
	--o-base-transition-stats ${base_transition_stats}

visual_table="${output_place}"/table_nontrimmed.qzv
visual_representative_sequences="${output_place}"/rep-seqs_nontrimmed.qzv
stats_visual="${output_place}"/denoising-stats_nontrimmed.qzv

qiime feature-table summarize \
	  --i-table "${output_table}" \
	  --o-summary "${visual_table}"
qiime feature-table tabulate-seqs \
 	 --i-data "${rep_seqs}" \
 	 --o-visualization "${visual_representative_sequences}" \
         --output-dir "${output_place}"
qiime metadata tabulate \
	  --m-input-file "${denoising_stats}" \
 	 --o-visualization "${stats_visual}" \
	--output-dir "${output_place}"


