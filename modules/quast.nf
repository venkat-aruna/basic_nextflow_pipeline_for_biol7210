process ASSEMBLY_STATS {
    tag "$meta.id"
    publishDir "${params.outdir}/protein_stats", mode: 'copy'

    input:
    tuple val(meta), path(faa)

    output:
    tuple val(meta), path("${meta.id}_protein_stats.txt"), emit: results

    script:
    """
    assembly-stats ${faa} > ${meta.id}_protein_stats.txt
    """
}