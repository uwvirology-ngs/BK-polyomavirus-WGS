/*
 * Step 1 of the reference_prep subworkflow
 *
 * Splits the interleaved fastq file of paired-end reads from BWA 
 # into separate R1 and R2 files for input into reference_prep. 
 */
process SEQTK_SEQ {

    container 'community.wave.seqera.io/library/seqtk:1.5--5052f9b67c64bb28'
    label 'process_medium'

    input:
    tuple val(meta), path(umi_extracted_fastq_interleaved)

    output:
    tuple val(meta), path("${meta.id}_umi_extracted_R*"),   emit: umi_extracted_fastq_paired

    script:
    """    
    seqtk seq -1 ${umi_extracted_fastq_interleaved} > "${meta.id}_umi_extracted_R1.fastq"
    seqtk seq -2 ${umi_extracted_fastq_interleaved} > "${meta.id}_umi_extracted_R2.fastq"
    """
}
