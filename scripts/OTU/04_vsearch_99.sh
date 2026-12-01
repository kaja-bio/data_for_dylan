#!/bin/bash
#SBATCH --job-name="vsearch_big_file"
#SBATCH --mem-per-cpu=16G
#SBATCH --cpus-per-task=8

input_dir="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/03_itsxpress_files"
mkdir -p "/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/04_vsearch"
output_dir="/mnt/shared/scratch/kkubicko/lichen_project_main/data/processeddata_full/illumina/OTU/04_vsearch"
chimera_data="/mnt/shared/scratch/kkubicko/lichen_project_main/data/databases/ITS1_ITS2_datasets/uchime_reference_dataset_16_20_2022_ITS2.fasta"

#per sample stuff
for sample in "${input_dir}"/*merged_itsx_003.fastq; do
	sample_file=$(basename "$sample")
	echo ${sample_file}
	fasta_out="${output_dir}/${sample_file/merged_itsx_003.fastq/fasta_004.fasta}"
	echo ${fasta_out}
	vsearch \
  	--fastq_filter ${sample} \
  	--fastaout ${fasta_out} 
	derep_out="${output_dir}/${sample_file/merged_itsx_003.fastq/derep_005.fasta}"
	vsearch \
	  --derep_fulllength ${fasta_out} \
	  --output ${derep_out} \
	  --sizeout \
	  --minuniquesize 2 \
	

echo "Dereplicated output: ${derep_out}"
done
#combine into one for global dereplication

combined="${output_dir}/all_derep_fasta.fasta"
echo "Combining output"
cat "${output_dir}"/*derep_005.fasta > ${combined}

global_derep="${output_dir}/global_derep_006.fasta"
denovo_chim="${output_dir}/denovo_chim_007.fasta"
ref_chim="${output_dir}/ref_chim_007.fasta"
clustered_out="${output_dir}/clusters_otu_99_009.fasta"
centroids_uc="${output_dir}/clusters_otu_99_009.uc"
vsearch \
  --derep_fulllength ${combined} \
  --output ${global_derep} \
  --sizeout \
  --minuniquesize 2 \
  --threads "${SLURM_CPUS_PER_TASK}"

vsearch --uchime3_denovo ${global_derep} \
        --nonchimeras ${denovo_chim}

vsearch --uchime_ref ${denovo_chim} \
        --db "$chimera_data" \
        --nonchimeras ${ref_chim}

vsearch --cluster_size ${ref_chim} \
        --id 0.99 \
        --sizein --sizeout \
        --centroids "${clustered_out}" \
	--uc "${centroids_uc}"
