### Example Analysis Code - Mitric, Beerens et al., 2026. 
### Threat intensity shapes cortical engram architecture supporting remote memory retrieval. Nature Communications
## FIG 6 - structural analysis 

#### set up R 
# clear existing workspace objects 
rm(list = ls())
graphics.off()

# set working directory to where the data file is located & results should be saved (change to your own directory)
setwd("~/Documents/Spine analysis data")


### example analysis multilevel analysis 

## on dendrite level 
# e.g. spine density, spine type density 
# exchange dendrite_var1 for variable of interest 

df1 <- read.table("SpineDensity.csv", sep=";", dec=",", header=TRUE)
#OR
df1 <- read.table("SpineTypeDensity.csv", sep=";", dec=",", header=TRUE)

# fixed intercept model 
var1_model0 <- glm(dendrite_var1 ~ 1, data = df1) 
summary(var1_model0)

# random intercept model 
var1_model1 <- glmer(dendrite_var1 ~ 1 + (1 |animal), data = df1, family = Gamma(link="log"))
summary(var1_model1)
var1_model2 <- glmer(dendrite_var1 ~ 1 + (1 |animal_slice), data = df1, family = Gamma(link="log")) 
summary(var1_model2)
var1_model3 <- glmer(dendrite_var1 ~ 1 + (1 |animal_slice_cell), data = df1, family = Gamma(link="log")) 
summary(var1_model3)
var1_model4 <- glmer(dendrite_var1 ~ 1 + (1 |animal/animal_slice), data = df1, family = Gamma(link="log"))
summary(var1_model4)
var1_model5 <- glmer(dendrite_var1 ~ 1 + (1 |animal_slice/animal_slice_cell), data = df1, family = Gamma(link="log")) 
summary(var1_model5)
var1_model6 <- glmer(dendrite_var1 ~ 1 + (1 |animal/animal_slice/animal_slice_cell), data = df1, family = Gamma(link="log")) 
summary(var1_model6)

# Chi square test random intercept model with smallest AIC vs fixed intercept model 
anova(var1_modelx, var1_model0, test="Chisq")

# if sig, continue with predictor model 

# predictor model 
# adjust random_intercept 
var1_model7 <- glmer(dendrite_var1 ~ 1 + engram_status + (1 |random_intercept), data = df1,family = Gamma(link="log")) 
summary(var1_model7)

# Chi square test predictor model vs random intercept model 
anova(var1_model7, var1_modelx, test="Chisq")

emmeans(var1_model7, pairwise ~  engram_status, adjust = "fdr")



## on spine level 
# e.g. spine volume, spine length
# exchange spine_var2 for variable of interest 

df2 <- read.table("Morphology.csv", sep=";", dec=",", header=TRUE)

# fixed intercept model 
var2_model0 <- glm(spine_var2 ~ 1, data = df2, family = Gamma(link="log")) 
summary(var2_model0)

# random intercept model 
var2_model1 <- glmer(spine_var2 ~ 1 + (1 |animal), data = df2, family = Gamma(link="log"))
summary(var2_model01)
var2_model2 <- glmer(spine_var2 ~ 1 + (1 |animal_slice), data = df2, family = Gamma(link="log")) 
summary(var2_model02)
var2_model3 <- glmer(spine_var2 ~ 1 + (1 |animal_slice_cell), data = df2, family = Gamma(link="log")) 
summary(var2_model03)
var2_model4 <- glmer(spine_var2 ~ 1 + (1 |animal_slice_cell_dendrite), data = df2, family = Gamma(link="log")) 
summary(var2_model04)
var2_model5 <- glmer(spine_var2 ~ 1 + (1 |animal/animal_slice), data = df2, family = Gamma(link="log"))
summary(var2_model05) 
var2_model6 <- glmer(spine_var2 ~ 1 + (1 |animal_slice/animal_slice_cell), data = df2, family = Gamma(link="log")) 
summary(var2_model06)
var2_model7 <- glmer(spine_var2 ~ 1 + (1 |animal_slice_cell/animal_slice_cell_dendrite), data = df2, family = Gamma(link="log")) 
summary(var2_model07)
var2_model8 <- glmer(spine_var2 ~ 1 + (1 |animal/animal_slice/animal_slice_cell), data = df2, family = Gamma(link="log")) 
summary(var2_model08)
var2_model9 <- glmer(spine_var2 ~ 1 + (1 |animal_slice/animal_slice_cell/animal_slice_cell_dendrite), data = df2, family = Gamma(link="log")) 
summary(var2_model09)
var2_model10 <- glmer(spine_var2 ~ 1 + (1 |animal/animal_slice/animal_slice_cell/animal_slice_cell_dendrite), data = df2, family = Gamma(link="log")) 
summary(var2_model10)

# Chi square test random intercept model with smallest AIC vs fixed intercept model 
anova(var2_model07, var2_model0, test="Chisq")


# if sig, continue with predictor model 

# predictor model 
# adjust random_intercept 
var2_model11 <- glmer(spine_var2 ~ 1 + engram_status + (1 |random_intercept), data = df2,family = Gamma(link="log")) 
summary(var2_model11) 

# Chi square test predictor model vs random intercept model 
anova(var2_model11, var2_model07, test="Chisq")

emmeans(var2_model11, pairwise ~  engram_status, adjust = "fdr")


