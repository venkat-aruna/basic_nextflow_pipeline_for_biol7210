process SEQKIT_FAA {
    tag "$meta.id"
    publishDir "${params.outdir}/seqkit_faa", mode: 'copy'

    input:
    tuple val(meta), path(faa)

    output:
    tuple val(meta), path("${meta.id}_protein_lengths.txt"), emit: lengths

    script:
    """
    seqkit fx2tab -l -n ${faa} > ${meta.id}_protein_lengths.txt
    """
}