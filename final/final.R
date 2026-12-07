# 기말보고서 - 탄소 수와 작용기에 따른 XLogP

library(jsonlite)
library(dplyr)

# 1. 화합물 이름
alcohol <- c("methanol", "ethanol", "1-propanol", "1-butanol", "1-pentanol",
             "1-hexanol", "1-heptanol", "1-octanol", "1-nonanol", "1-decanol")
acid <- c("formic acid", "acetic acid", "propanoic acid", "butanoic acid", "pentanoic acid",
          "hexanoic acid", "heptanoic acid", "octanoic acid", "nonanoic acid", "decanoic acid")
amine <- c("methylamine", "ethylamine", "propylamine", "butylamine", "pentylamine",
           "hexylamine", "heptylamine", "octylamine", "nonylamine", "decylamine")

names <- c(alcohol, acid, amine)

# 2. PubChem에서 JSON으로 데이터 받기
result <- data.frame()

for (n in names) {
  url <- paste0("https://pubchem.ncbi.nlm.nih.gov/rest/pug/compound/name/",
                URLencode(n),
                "/property/MolecularFormula,MolecularWeight,XLogP/JSON")
  data <- fromJSON(url)
  result <- rbind(result, data$PropertyTable$Properties)
  Sys.sleep(0.5)
}

result$name <- names
result$carbon <- rep(1:10, 3)
result$group <- rep(c("alcohol", "acid", "amine"), each = 10)

result <- mutate(result,
                 MolecularWeight = as.numeric(MolecularWeight),
                 group_factor = as.factor(group))

result
str(result)
summary(result)

# 3. 회귀 모형
model1 <- lm(XLogP ~ carbon, data = result)
summary(model1)

model2 <- lm(XLogP ~ carbon + group_factor, data = result)
summary(model2)

# 4. 그래프
plot(result$carbon, result$XLogP,
     col = result$group_factor, pch = 19,
     xlab = "Number of carbons", ylab = "XLogP")
legend("topleft", legend = levels(result$group_factor), col = 1:3, pch = 19)
