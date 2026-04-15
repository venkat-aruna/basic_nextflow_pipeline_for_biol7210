process SEQKIT {
    tag "$meta.id"
    publishDir "${params.outdir}/seqkit", mode: 'copy'

    input:
    tuple val(meta), path(fasta)

    output:
    tuple val(meta), path("${meta.id}_seqkit_stats.txt"), emit: stats

    script:
    """
    seqkit stats -a ${fasta} > ${meta.id}_seqkit_stats.txt
    """
}