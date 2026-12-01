#!/bin/bash
#SBATCH --job-name="reference-BLAST"
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G

cluster_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/04_vsearch"
BLAST_DB="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/reference_BLAST_db"
output_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/05_blast"
outfile="${output_path}/blastoutput_99_reference_otu.tsv"
cluster_file="${cluster_path}/clusters_otu_99_009.fasta"

blastn -query "${cluster_file}" -db "${BLAST_DB}/BLRD_ITS2_curated_220bp_db" -outfmt "6 qseqid sseqid stitle pident length qlen slen mismatch gapopen qstart qend sstart send evalue bitscore qcovs" -out "${outfile}"
