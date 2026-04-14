#!/usr/bin/bash

mkdir data
cd data

#create env
conda create -n ncbi -c conda-forge ncbi-datasets-cli -y
conda activate ncbi

datasets download genome accession \
    GCF_000005845.2 \
    GCF_000008865.2 \
    GCF_000013265.1 \
    GCF_000019645.1 \
    GCF_000026305.1 \
    --include genome \
    --filename ecoli_genomes.zip

unzip ecoli_genomes.zip -d ecoli_raw

# Copy and rename the FASTA files neatly

cp ecoli_raw/ncbi_dataset/data/GCF_000005845.2/*.fna ./GCF_000005845.fna
cp ecoli_raw/ncbi_dataset/data/GCF_000008865.2/*.fna ./GCF_000008865.fna
cp ecoli_raw/ncbi_dataset/data/GCF_000013265.1/*.fna ./GCF_000013265.fna
cp ecoli_raw/ncbi_dataset/data/GCF_000019645.1/*.fna ./GCF_000019645.fna
cp ecoli_raw/ncbi_dataset/data/GCF_000026305.1/*.fna ./GCF_000026305.fna

# Clean up zip and raw folder
rm -rf ecoli_raw ecoli_genomes.zip

echo "Done! Files in data/:"

ls ./

conda deactivate ncbi