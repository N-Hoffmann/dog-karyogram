#!/usr/bin/env bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

DATA_DIR="$1"
DATA_DIR="$(cd "${DATA_DIR}" && pwd)"
cd "${DATA_DIR}" || exit 1

# Automatically detect sample by listing *.wf_sv.vcf.gz files and extracting prefix
SAMPLE=$(ls *.wf_sv.vcf.gz 2>/dev/null | head -n 1 | cut -d '.' -f 1)

if [ -z "$SAMPLE" ]; then
  echo "No sample file found matching '*.wf_sv.vcf.gz' in ${DATA_DIR}"
  exit 1
fi

python3 "${SCRIPT_DIR}/retrieve_svs.py" "${SAMPLE}"

python3 "${SCRIPT_DIR}/bin/workflow_glue/report_sv.py" \
    "${DATA_DIR}/${SAMPLE}.wf-dog-sv-report.html" \
    --vcf "${DATA_DIR}/${SAMPLE}.wf_sv.vcf.gz" \
    --params "${DATA_DIR}/params.json" \
    --params-hidden 'help,schema_ignore_params,show_hidden_params,validate_params,monochrome_logs,aws_queue,aws_image_prefix,wf,min_read_support,min_read_support_limit,fastq_only' \
    --versions "${SCRIPT_DIR}/versions.txt" \
    --revision null \
    --commit null \
    --output_json "${DATA_DIR}/${SAMPLE}.svs.json" \
    --workflow_version 2.7.3 \
    --workflow_name wf-human-variation

echo "Dog karyogram written to ${DATA_DIR}/${SAMPLE}.wf-dog-sv-report.html"