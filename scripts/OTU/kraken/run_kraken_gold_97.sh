#!/bin/bash
#SBATCH --job-name="run_kraken"
#SBATCH --mem-per-cpu=32G

cluster_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/04_vsearch"
database_dir="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/gold_standard_kraken/kraken_db"
mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/05_kraken"
output_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/05_kraken"
report="${output_path}/kraken_kreport_97_gold.txt"
output="${output_path}/kraken_output_97_gold.txt"
cluster_file="${cluster_path}/clusters_otu_97_009.fasta"
kraken2 "${cluster_file}" \
                --db "$database_dir" \
                --threads 8 \
                --output "$output" \
                --report "$report" \
		--confidence
