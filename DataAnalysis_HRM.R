# =========================================
# Sensitivity, specificity and Kappa
# data analysis for MussGen-HRM in
# Mytilus spp., Aulacomya, Choromytilus genus
# =========================================

# Load epiR package
library(epiR)

#----- Load MussGen-HRM results
datos <- matrix(c(161,0,0,2,52,0,0,0,69), nrow = 3)
colnames(datos) <-c("M_Mytilus", "M_Aulacomya","M_Choromytilus")
rownames(datos) <-c("Mytilus", "Aulacomya","Choromytilus")
datos
sum(datos) # Total data

# Perform Kappa test over assigment results
Kappa.test(datos, conf.level=0.95)
round(mcc(confusionM = datos),4)

#----- Aulacomya genus data
HRM_Aula <- matrix(
  c(52, 2,   # Positive results: VP, FN
    0, 230),  # Negative results: FP, VN
  nrow = 2,
  dimnames = list(
    Real = c("Outcomes", "Negativo"),
    Test = c("Positivo", "Negativo")))

#Show table for Aulacomya results and sensitivity/specificity values
HRM_Aula;epi.tests(HRM_Aula)

#----- Choromytilus genus data
HRM_Chmyt <- matrix(
  c(69, 0,   # Positive results: VP, FN
    0, 215),  # Negative results: FP, VN
  nrow = 2,
  dimnames = list(
    Real = c("Outcomes", "Negativo"),
    Test = c("Positivo", "Negativo")))

#Show table for Chromytilus results and sensitivity/specificity values
HRM_Chmyt; epi.tests(HRM_Chmyt)

#----- Mytilus spp. genus data
HRM_Myt <- matrix(
  c(176, 2,   # Positive results: VP, FN
    0, 121),  # Negative results: FP, VN
  nrow = 2,
  byrow = TRUE,
  dimnames = list(
    Real = c("Outcomes", "Negativo"),
    Test = c("Positivo", "Negativo")))
    
#Show table for Mytilus results and sensitivity/specificity values
HRM_Myt; epi.tests(HRM_Myt)
