conda create -n prokka -c conda-forge -c bioconda prokka=1.14.6 -y
conda activate prokka
prokka --version
blastp -version
cd ~/01_panaroo
mkdir -p prokka_output

for genome in ./fasta_genomes/*.fasta
do
    base=$(basename "$genome" .fasta)
    prokka --outdir "./prokka_output/$base" \
           --prefix "$base" \
           "$genome"
done