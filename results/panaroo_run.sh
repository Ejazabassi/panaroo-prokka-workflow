cd /home/ejaz/01_panaroo/results

mkdir -p results_panaroo

panaroo \
  -i ../gff_genomes/*.gff \
  -o results_panaroo \
  --clean-mode strict \
  --remove-invalid-genes \
  -t 8