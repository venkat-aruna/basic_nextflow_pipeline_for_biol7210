process PROKKA {
    tag "$meta.id"
    publishDir "${params.outdir}/prokka", mode: 'copy'

    input:
    tuple val(meta), path(fasta)

    output:
    tuple val(meta), path("prokka_${meta.id}"), emit: results
    tuple val(meta), path("prokka_${meta.id}/${meta.id}.faa"), emit: faa

    script:
    """
    prokka ${fasta} \
        --outdir prokka_${meta.id} \
        --prefix ${meta.id} \
        --cpus ${task.cpus} \
        --force
    """
}