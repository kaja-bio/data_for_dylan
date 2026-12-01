#!/bin/bash
#SBATCH --job-name="combined_import"
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G

raw_data="/mnt/shared/scratch/kkubicko/lichen_project_main/data/rawdata_full/both_runs"
mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/01_qiime_import"
demultiplexed_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/01_qiime_import"
combined_manifest="${demultiplexed_path}/manifest.tsv"

echo -e "sample-id\tforward-absolute-filepath\treverse-absolute-filepath" > "${combined_manifest}"

for read1 in "${raw_data}"/*R1_001*.fastq.gz; do
    read2=${read1/R1/R2}
    sample=$(basename "$read1" .fastq.gz)
    echo -e "${sample}\t${read1}\t${read2}" >> "${combined_manifest}"
done

qiime tools import \
  --type 'SampleData[PairedEndSequencesWithQuality]' \
  --input-path "${combined_manifest}" \
  --output-path "${demultiplexed_path}/all_samples_demux.qza" \
  --input-format PairedEndFastqManifestPhred33V2

qiime demux summarize \
  --i-data "${demultiplexed_path}/all_samples_demux.qza" \
  --o-visualization "${demultiplexed_path}/all_samples_demux_summary.qzv"

