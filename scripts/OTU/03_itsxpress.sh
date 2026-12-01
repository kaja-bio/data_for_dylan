#!/bin/bash
#SBATCH --job-name="itsxpress"
#SBATCH --export=ALL
#SBATCH --mem-per-cpu=16G
#SBATCH --cpus-per-task=4

input_location="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/02_fastp"
mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/03_itsxpress_files"
output_location="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/03_itsxpress_files"
mkdir -p "${output_location}/itsxpresslogfiles"

for read in "${input_location}"/*R1*fastp_003.fastq.gz; do
    sample_file=$(basename "$read")
    sample_name=${sample_file/_fastp_003.fastq.gz/}
    read2="${read/R1/R2}"
    
    itsx_out="${output_location}/${sample_name/_R1/}_merged_itsx_003.fastq"

    itsxpress --fastq "${read}" --fastq2 "${read2}" --region ITS2 --taxa Fungi \
              --log "${output_location}/itsxpresslogfiles/${sample_name}_itsx.log" \
              --outfile "$itsx_out" --threads "${SLURM_CPUS_PER_TASK}"              
done
