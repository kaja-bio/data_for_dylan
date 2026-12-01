#!/bin/bash
#SBATCH --job-name="cut_primers"
#SBATCH --cpus-per-task=1
#SBATCH --mem=16G

mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/02_qiime_cutadapt"
output_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/02_qiime_cutadapt"
demultiplexed_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/01_qiime_import"

#cutadapt to trim paired sequence adapters
#this time, unlike in the Illumina workflow, making one big file which will prolly be easier to deal with in general. since it still retains the sample info

qiime cutadapt trim-paired \
  --i-demultiplexed-sequences "${demultiplexed_path}/all_samples_demux.qza" \
  --p-cores 4 \
  --p-front-f CATCGATGAAGAACGCAG \
  --p-front-f CAACGATGAAGAACGCAG \
  --p-front-f CACCGATGAAGAACGCAG \
  --p-front-f CATCGATGAAGAACGTAG \
  --p-front-f CATCGATGAAGAACGTGG \
  --p-front-f CATCGATGAAGAACGCTG \
  --p-front-f ATGCGATACTTGGTGTGAAT \
  --p-front-r TCCTSCGCTTATTGATATGC \
  --o-trimmed-sequences "${output_path}/all_samples_trimmed.qza"
