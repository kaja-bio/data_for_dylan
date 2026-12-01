#!/bin/bash
#SBATCH --job-name="map_vsearch"
#SBATCH --mem-per-cpu=16G
#SBATCH --cpus-per-task=8

input_dir="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/04_vsearch"
otu_file="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU//04_vsearch/clusters_otu_99_009.fasta"
for file in "${input_dir}"/*derep_005.fasta; do
	sample=$(basename "$file")
	echo "Mapping reads for sample: ${sample}"
        otutab_file="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/04_vsearch/${sample/derep_005.fasta/}_final_otu_table_99.tsv"
	otutab_uc="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/04_vsearch/${sample/derep_005.fasta/}_final_mapped_report_99.uc"
	vsearch \
        --usearch_global "${file}" \
        --db "${otu_file}" \
        --id 0.99 \
        --strand plus \
        --sizein \
        --otutabout "${otutab_file}" \
        --uc "${otutab_uc}" \
        --threads "${SLURM_CPUS_PER_TASK}"
done
