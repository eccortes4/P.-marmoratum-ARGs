library(cachem)
library(dplyr)
library(vcfR)
library(stringr)
library(ggplot2)

# Writes all scaffolds w/ more than 100 variable sites to txt file for input to bcftools
# Commented code is for initial retrieval, consectutive runs use cached dataset
# vcf <- read.vcfR("/space/s1/eccortes/frogs/working/var_sites_maf.vcf.gz")


# meta_lines <- vcf@meta
# contig_lines <- grep("##contig=<ID=", meta_lines, value = TRUE)

# contig_info_df <- data.frame(str_split_fixed(contig_lines, ',', 2))
# colnames(contig_info_df) <- c("ID", "Length")

# contig_info_df$ID <- str_remove(contig_info_df$ID, "##contig=<ID=")
# contig_info_df$Length <- as.numeric(gsub("\\D", "", contig_info_df$Length))


# var_counts <- data.frame(table(getCHROM(vcf)))
# colnames(var_counts) <- c("ID", "variable_sites")

# print("Joining")
# contig_info_df <- inner_join(contig_info_df, var_counts, by="ID")

disk_cache <- cache_disk(dir = "/space/s1/eccortes/frogs/r_cache")
#scaffold_counts <- disk_cache$set("contig_info_maf", contig_info_df)

contig_info_df <- disk_cache$get("contig_info_maf")
print(head(contig_info_df))
print("Scaffolds w/ less than 100 variable sites")
print(nrow(contig_info_df[contig_info_df$variable_sites < 100, ]))
print(nrow(contig_info_df))

contig_info_df <- contig_info_df |> filter(variable_sites >= 100)

# Write scaffolds for input for beagle
writeLines(as.character(contig_info_df$ID), "./input_text/maf_scaffolds.txt")

var_sites_bar <- ggplot(data = contig_info_df,
                        mapping = aes(x = variable_sites)) +
  geom_histogram() +
  labs(
       title = "Variable site counts per scaffold for maf filtered VCF",
       X = "Number of sites") +
  xlim(90, 750)

ggsave("variable_per_scaffold_plot_maf.png", path = "../plots", plot=var_sites_bar, device = "png", dpi = 300)
writeLines(paste(as.character(contig_info_df$ID),
                 as.character(contig_info_df$variable_sites),
                 as.character(contig_info_df$Length), sep = "  "),
           "../etc/Lengths_maf.txt", sep = "\n")
