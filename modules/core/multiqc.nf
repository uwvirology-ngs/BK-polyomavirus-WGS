/*
 * Runs MULTIQC on collected FASTQC outputs
 */
process MULTIQC {

    container 'community.wave.seqera.io/library/multiqc:1.35--c5313f6c74976ae9'
    label 'process_low'

    input:
    path(fastqc)

    output:
    path("*"),  emit: multiqc

    script:
    """
    multiqc .
    """
}
