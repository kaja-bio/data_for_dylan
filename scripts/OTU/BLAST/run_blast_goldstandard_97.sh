#!/bin/bash

#SBATCH --job-name="run_blast_goldstandard"
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G

gold_standard="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/mock_gold_standard_ITS2.fasta"
BLAST_db="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/gold_standard_BLAST"
rm -rf "${BLAST_db}"
mkdir -p "${BLAST_db}"
makeblastdb -in "${gold_standard}" -dbtype nucl -out "${BLAST_db}/BLAST_db"

output_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/05_blast"
cluster_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/04_vsearch"
cluster_file="${cluster_path}/clusters_otu_97_009.fasta"
outfile="${output_path}/blastoutput_goldstandard_97_010.tsv"
blastn -query ${cluster_file/.fasta/clean_oneline.fasta} -db ${BLAST_db}/BLAST_db -outfmt "6 qseqid sseqid stitle pident length qlen slen mismatch gapopen qstart qend sstart send evalue bitscore qcovs" -out ${outfile}
