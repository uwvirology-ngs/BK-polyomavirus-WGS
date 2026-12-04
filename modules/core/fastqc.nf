/*
 * Runs FASTQC
 */
process FASTQC {

    container 'community.wave.seqera.io/library/fastqc:0.13.0--2c4c602b2f8488b1'
    label 'process_low'

    input:
    tuple val(meta), path(reads)

    output:
    path("*"),  emit: fastqc

    script:
    """
    fastqc ${reads}
    """
}
