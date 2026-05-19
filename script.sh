#!/bin/bash
#SBATCH --account=e32559
#SBATCH --partition=normal
#SBATCH --time=48:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --mem=2G

module purge
module load nextflow/23.04.3
module load singularity/3.8.1

nextflow run nf-core/hic --email qianliliu2020@u.northwestern.edu \
	 --input ./samplesheet.csv \
	 --genome hg38 \
	 --outdir ../Output \
	 --digestion mboi --min_mapq 10 \
	 --min_restriction_fragment_size 100 \
	 --max_restriction_fragment_size 600 \
	 --min_insert_size 100 --max_insert_size 100000 \
	 --bin_size 1000000,500000,250000,100000,40000 \
	 -c ./nextflow.config \
	 -with-report \
	 -with-trace

