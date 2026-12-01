#!/bin/bash
#SBATCH --job-name="cutadapt"
#SBATCH --export=ALL
#SBATCH --mem-per-cpu=16G
#SBATCH --cpus-per-task=4

#conda environment used (tried doing source and activating from within shell but wouldnt work?) my_env

sample_location="/mnt/shared/scratch/kkubicko/lichen_project_main/data/rawdata_full/both_runs"
mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/01_cutadapt"
output="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/01_cutadapt"
mkdir -p "${output}/cutadapt_logs" 
for sample_path in "${sample_location}"/*R1*.fastq.gz; do
    sample_file=$(basename "$sample_path")
    sample_file_R2=${sample_file/R1/R2}
    cutadapt_log="${output}/cutadapt_logs/${sample_file%.fastq.gz}.cutadapt.log"
   
    cutadapt \
      -g CATCGATGAAGAACGCAG -g CAACGATGAAGAACGCAG -g CACCGATGAAGAACGCAG \
      -g CATCGATGAAGAACGTAG -g CATCGATGAAGAACGTGG -g CATCGATGAAGAACGCTG \
      -g ATGCGATACTTGGTGTGAAT -G TCCTSCGCTTATTGATATGC \
      -o "${output}/${sample_file/.fastq.gz/_trimmed_002.fastq.gz}" \
      -p "${output}/${sample_file_R2/.fastq.gz/_trimmed_002.fastq.gz}" \
      "${sample_path}" "${sample_path/R1/R2}" > "$cutadapt_log"
      echo "${sample_file} has been processed"
done
