# Script to run singer
SINGER="/home/eccortes/local/singer-0.1.9-beta-linux-x86_64"

# Won't run yet, need to ask about some of the parameters
    $SINGER/singer_master \
    -Ne 1e3 \
    -m 1e-9 \
    -ratio 1 \
    -vcf ~/Frog_ARGs/beagle_out/filtered.gt \
    -output ~/Frog_ARGs/singer_out/out.test \
    -start 0 \
    -end 1e4

# Ne = [diploid Ne calculated from pi=4Ne*mu] 