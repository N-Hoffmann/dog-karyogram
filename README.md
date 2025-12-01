# dog-variation

This repository is adapted from [wf-human-variaton](https://github.com/epi2me-labs/wf-human-variation) and [ezcharts](https://github.com/epi2me-labs/ezcharts) created by [epi2me-labs](https://github.com/epi2me-labs).

It generates a new graphical for structural variants (`wf-human-sv-report.html`) with the karyogram now containing canine chromosomes (1-38 and X). The karyogram is generated for canFam4 and the data to plot it was obtained from UCSC: 
- https://hgdownload.cse.ucsc.edu/goldenPath/canFam4/bigZips/canFam4.chrom.sizes
- https://hgdownload.cse.ucsc.edu/goldenPath/canFam4/database/cytoBandIdeo.txt.gz

The data was slightly adapted in `ezcharts/data/reference/canFam4` to conform to the structure required by ezcharts.

This script is adapted to wf-human-variation v2.7.3.

# Usage

After fully running wf-human-variation, you should have an output folder similar to this: 

```
output/
├── SAMPLE.flagstat.tsv
├── SAMPLE.mosdepth.global.dist.txt
├── SAMPLE.mosdepth.summary.txt
├── SAMPLE.readstats.tsv.gz
├── SAMPLE.regions.bed.gz
├── SAMPLE.stats.json
├── SAMPLE.thresholds.bed.gz
├── SAMPLE.wf-human-alignment-report.html
├── SAMPLE.wf-human-snp-report.html
├── SAMPLE.wf-human-sv-report.html
├── SAMPLE.wf_snp.vcf.gz
├── SAMPLE.wf_snp.vcf.gz.tbi
├── SAMPLE.wf_sv.snf
├── SAMPLE.wf_sv.vcf.gz
├── SAMPLE.wf_sv.vcf.gz.tbi
├── execution
└── params.json
```

To create the new report, use this command:

```
bash /absolute/path/to/karyogram.sh /path/to/output
```

This will generate SAMPLE.svs.json, containing SV information in the initial report, and SAMPLE.dog-human-sv-report.html, the report with the new karyogram.

# Adapt to other genomes/organisms

The script is easy to adapt for other karyograms.

1. After obtaining .chrom.sizes and cytoBandIdeo.txt.gz for your genome of interest, add them to:

`ezcharts/data/reference/GENOME`

Depending on the genome, you might have to adapt the data so that it ressembles to the one in hg19/hg38 (add new column) and rearrange the order of the chromosomes.

2. Adjust the number of chromosomes in your organism in:

`bin/workflow_glue/report_utils/common.py`

at line 12-14:

```
CHROMOSOMES = {str(i): i for i in range(1,39)}
CHROMOSOMES.update({f"chr{i}": int(i) for i in CHROMOSOMES})
CHROMOSOMES.update({'X': 39, 'chrX': 39})
```

3. Finally, change the genome to the name of your new folder created in step 1 in:

`bin/workflow_glue/report_sv.py`

at line 243:

`plt = ideogram(blocks=df, genome="canFam4")`