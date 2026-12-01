#!/bin/bash
#SBATCH --job-name=NCBI-BLAST-99
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --output=blast_%j.out
#SBATCH --error=blast_%j.err

set -euo pipefail

ulimit -v unlimited

ulimit -n 4096 || true

BLAST_db="/mnt/shared/projects/rbge/dstephen/databases/blast_nt"
output_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/05_blast"
cluster_path="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/04_vsearch"

cluster_file="${cluster_path}/clusters_otu_99_009.fasta"
outfile="${output_path}/blastoutput_99_ncbi_otu.tsv"

mkdir -p "${output_path}"

echo "Virtual memory limit: $(ulimit -v)"
echo "Starting BLAST at $(date)"

blastn \
    -query "${cluster_file}" \
    -db "${BLAST_db}/nt" \
    -num_threads "${SLURM_CPUS_PER_TASK}" \
    -outfmt "6 qseqid sseqid stitle sscinames pident length qlen slen mismatch gapopen qstart qend sstart send evalue bitscore qcovs" \
    -out "${outfile}"

echo "BLAST completed at $(date)"
echo "Output lines: $(wc -l < "${outfile}")"
