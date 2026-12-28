library(ggplot2)
library(dplyr)
library(vcfR)
library(cachem)
library(scales)

disk_cache <- cache_disk(dir = "/space/s1/eccortes/frogs/r_cache")
# Might need to change path later
# vcf <- read.vcfR("~/Frog_ARGs/beagle_out/called.maf.gt.vcf.gz")
# vcf_df <- vcfR2tidy(vcf, info_only = TRUE)
# disk_cache$set("called_vcf", vcf_df)

vcf_df <- disk_cache$get("called_vcf")
vcf_df <- vcf_df$fix

DR2_maf_bar <- ggplot(
  data = vcf_df,
  mapping = aes(
    x = DR2,
    fill = DR2 >= 0.8
  )
) +
  theme(
    legend.position = "inside",
    legend.position.inside = c(0.2, 0.75), # (X, Y) coordinates from 0 to 1
    legend.key.size = unit(0.25, "cm"),
    legend.margin = margin(t = 0, r = 0, b = 0, l = 0, unit = "pt") 
  ) +
  geom_histogram(
    binwidth = 0.01
  ) +
  scale_fill_manual(
    values = c("TRUE" = "darkgreen", "FALSE" = "gray70")
  ) +
  scale_y_continuous(labels = label_number(scale = 1/1000, suffix = "k")) +
  labs(
    x = "R²",
    title = "Overall Imputation Accuracy",
    fill = "R² >= 0.8"
  )

ggsave("DR2_maf_bar.png", path = "../plots", plot=DR2_maf_bar, device = "png",
       dpi = 500, width = 1700, height = 1080, units = "px")

sprintf("Number of sites above 0.8 R^2 value: %s out of %s",
        sum(vcf_df$DR2 >= 0.8), nrow(vcf_df))

# # Filter by DR2 value
# vcf_df <- vcf_df |> filter(DR2 >= 0.8)

# # Put into text file
# writeLines(paste(as.character(vcf_df$CHROM),
#                  as.character(vcf_df$POS), sep = "\t"),
#            "filtered_maf.txt", sep = "\n")
