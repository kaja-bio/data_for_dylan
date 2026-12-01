#!/bin/bash

#SBATCH --job-name="run_blast_cleaner"
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G

unite_file="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/unite_10_mainfile.fasta"
BLAST_db="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/unite_BLAST"

#rm -rf "${BLAST_db}"
#mkdir -p "${BLAST_db}"
#makeblastdb -in "${unite_file}" -dbtype nucl -out "${BLAST_db}/BLAST_db"

output_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/05_blast"
cluster_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/04_vsearch"
cluster_file="${cluster_path}/clusters_otu_99_009.fasta"
awk '/^>/ {print (NR==1?"":RS)$0; next} {printf "%s", $0} END {print ""}' \
${cluster_file} > ${cluster_file/.fasta/clean_oneline.fasta}
outfile="${output_path}/blastoutput_99_010.tsv"
blastn -query ${cluster_file/.fasta/clean_oneline.fasta} -db ${BLAST_db}/BLAST_db -outfmt "6 qseqid sseqid stitle pident length qlen slen mismatch gapopen qstart qend sstart send evalue bitscore qcovs"  -out ${outfile}
