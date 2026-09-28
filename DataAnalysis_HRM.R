# =========================================
# Sensitivity, specificity and Kappa
# data analysis for MussGen-HRM in
# Mytilus spp., Aulacomya, Choromytilus genus
# =========================================

# Load epiR package
library(epiR)
library(fmsb)

#----- Load MussGen-HRM results
datos <- matrix(c(161,0,0,0,2,52,0,0,0,0,69,0,0,0,0,30), nrow = 4)
colnames(datos) <-c("M_Mytilus", "M_Aulacomya","M_Choromytilus","M_Perna")
rownames(datos) <-c("Mytilus", "Aulacomya","Choromytilus","M_Perna")
datos
sum(datos) # Total data

# Perform Kappa test over assigment results
Kappa.test(datos, conf.level=0.95)

#----- Aulacomya genus data
HRM_Aula <- matrix(
  c(52, 2,   # Positive results: VP, FN
    0, 260),  # Negative results: FP, VN
  nrow = 2,
  dimnames = list(
    Real = c("Outcomes", "Negativo"),
    Test = c("Positivo", "Negativo")))

#Show table for Aulacomya results and sensitivity/specificity values
HRM_Aula;epi.tests(HRM_Aula)

#----- Choromytilus genus data
HRM_Chmyt <- matrix(
  c(69, 0,   # Positive results: VP, FN
    0, 245),  # Negative results: FP, VN
  nrow = 2,
  dimnames = list(
    Real = c("Outcomes", "Negativo"),
    Test = c("Positivo", "Negativo")))

#Show table for Chromytilus results and sensitivity/specificity values
HRM_Chmyt; epi.tests(HRM_Chmyt)

#----- Mytilus spp. genus data
HRM_Myt <- matrix(
  c(176, 2,   # Positive results: VP, FN
    0, 151),  # Negative results: FP, VN
  nrow = 2,
  byrow = TRUE,
  dimnames = list(
    Real = c("Outcomes", "Negativo"),
    Test = c("Positivo", "Negativo")))

#Show table for Mytilus results and sensitivity/specificity values
HRM_Myt; epi.tests(HRM_Myt)

#----- Perna genus data
HRM_Perna <- matrix(
  c(30, 0,   # Positive results: VP, FN
    0, 284),  # Negative results: FP, VN
  nrow = 2,
  dimnames = list(
    Real = c("Outcomes", "Negativo"),
    Test = c("Positivo", "Negativo")))

#Show table for Perna results and sensitivity/specificity values
HRM_Perna;epi.tests(HRM_Perna)

