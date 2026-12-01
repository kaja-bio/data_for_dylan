#!/bin/bash
#SBATCH --job-name="reference-BLAST"
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G

input_dir="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/03_qiime_denoised"
rep_seqs="${input_dir}/rep-seqs.qza"

gold_standard="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/mock_gold_standard_ITS2.fasta"
BLAST_db="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/gold_standard_BLAST"
REP_FASTA="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/00_export/rep_seqs_nontrimmed/dna-sequences.fasta"

OUT_DIR="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/ASV/05_taxonomy_qiime_BLAST_gold"
mkdir -p ${OUT_DIR}

BLAST_TSV="${OUT_DIR}/goldstandard_nontrimmed.tsv"
BLAST_TXT="${OUT_DIR}/goldstandard_nontrimmed.txt"
RUN_LOG="${OUT_DIR}/blast_parameters.txt"

THREADS="${SLURM_CPUS_PER_TASK:-8}"
MAX_TARGETS=100
EVALUE=10

# Same scoring system used in your calibration.
WORD_SIZE=7
REWARD=1
PENALTY=-1
GAPOPEN=1
GAPEXTEND=2

OUTFMT="6 qseqid sseqid stitle pident length qlen slen mismatch gapopen qstart qend sstart send evalue bitscore qcovs"


blastn \
    -task blastn \
    -query "${REP_FASTA}" \
    -db "${BLAST_db}/BLAST_db" \
    -out "${BLAST_TSV}" \
    -outfmt "${OUTFMT}" \
    -word_size "${WORD_SIZE}" \
    -reward "${REWARD}" \
    -penalty "${PENALTY}" \
    -gapopen "${GAPOPEN}" \
    -gapextend "${GAPEXTEND}" \
    -evalue "${EVALUE}" \
    -max_target_seqs "${MAX_TARGETS}" \
    -num_threads "${THREADS}"

echo "Running human-readable BLASTn..."

blastn \
    -task blastn \
    -query "${REP_FASTA}" \
    -db "${BLAST_db}/BLAST_db" \
    -out "${BLAST_TXT}" \
    -outfmt 0 \
    -word_size "${WORD_SIZE}" \
    -reward "${REWARD}" \
    -penalty "${PENALTY}" \
    -gapopen "${GAPOPEN}" \
    -gapextend "${GAPEXTEND}" \
    -evalue "${EVALUE}" \
    -max_target_seqs 20 \
    -num_threads "${THREADS}"

echo "  ${BLAST_TSV}"
echo "  ${BLAST_TXT}"
echo "  ${RUN_LOG}"

