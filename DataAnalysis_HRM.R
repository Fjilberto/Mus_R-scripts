# =========================================
# Sensitivity and specificity data analysis
#                 Mus-HRM

#   Mytilus spp., Aulacomya, Choromytilus 
# =========================================

# Load epiR package
library(epiR)

# 2x2 Confusion Table
# Rows = real condition
# Columns = test result
# =========================================

# Mytilus spp. genus data
HRM_Myt <- matrix(
  c(176, 2,   # Positivos reales: VP, FN
    0, 121),  # Negativos reales: FP, VN
  nrow = 2,
  byrow = TRUE,
  dimnames = list(
    Real = c("Outcomes", "Negativo"),
    Test = c("Positivo", "Negativo")))
    
#Show table
HRM_Myt

# Calculate sensitivity and specificity
epi.tests(HRM_Myt)

# =========================================

# Aulacomya genus data
HRM_Aula <- matrix(
  c(52, 0,   # Positivos reales: VP, FN
    2, 245),  # Negativos reales: FP, VN
  nrow = 2,
  byrow = TRUE,
  dimnames = list(
    Real = c("Outcomes", "Negativo"),
    Test = c("Positivo", "Negativo")))
    
#Show table
HRM_Aula

# Calculate sensitivity and specificity
epi.tests(HRM_Aula)

# =========================================

# Choromytilus genus data
HRM_Chmyt <- matrix(
  c(69, 2,   # Positivos reales: VP, FN
    0, 228),  # Negativos reales: FP, VN
  nrow = 2,
  byrow = TRUE,
  dimnames = list(
    Real = c("Outcomes", "Negativo"),
    Test = c("Positivo", "Negativo")))
    
#Show table
HRM_Chmyt

# Calculate sensitivity and specificity
epi.tests(HRM_Chmyt)
