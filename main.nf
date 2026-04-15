nextflow.enable.dsl=2

include { SEQKIT } from './modules/seqkit.nf'
include { PROKKA } from './modules/prokka.nf'
include { ASSEMBLY_STATS } from './modules/quast.nf'
include { SEQKIT_FAA } from './modules/seqkit_faa.nf'

workflow {
    Channel
        .fromPath(params.input)
        .map { file -> [[id: file.baseName], file] }
        .set { fasta_files }

    // Module 1: QC stats on raw assembly
    SEQKIT(fasta_files)

    // Module 2: Annotate genome - sequential after SEQKIT
    PROKKA(SEQKIT.out.stats.join(fasta_files).map { meta, stats, fna -> [meta, fna] })

    // Modules 3 & 4: parallel - both take PROKKA's .faa output
    ASSEMBLY_STATS(PROKKA.out.faa)
    SEQKIT_FAA(PROKKA.out.faa)
}