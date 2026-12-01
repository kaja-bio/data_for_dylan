#!/bin/bash
#SBATCH --job-name="fastp"
#SBATCH --export=ALL
#SBATCH --mem-per-cpu=16G
#SBATCH --cpus-per-task=4

input_location="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/01_cutadapt"
mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/02_fastp"
output_location="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/02_fastp"
mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/02_fastp/fastpfiles"

for reads in "${input_location}"/*R1*_trimmed_002.fastq.gz; do
    sample_file=$(basename "$reads")
    sample_file_R2=${sample_file/R1/R2}
    read2="${input_location}/${sample_file_R2}"
    out_R1="${output_location}/${sample_file/_trimmed_002.fastq.gz/_fastp_003.fastq.gz}"
    out_R2="${output_location}/${sample_file_R2/_trimmed_002.fastq.gz/_fastp_003.fastq.gz}"
    sample_base=${sample_file/_trimmed_002.fastq.gz/}
    
    fastp -i "${reads}" -I "${read2}" -o "${out_R1}" -O "${out_R2}" \
          -c -W 4 -3 -M 25 -l 80 -n 0 -p \
          -h "${output_location}/fastpfiles/${sample_base}_fastp_003.html" \
          -j "${output_location}/fastpfiles/${sample_base}_fastp_003.json"
done
