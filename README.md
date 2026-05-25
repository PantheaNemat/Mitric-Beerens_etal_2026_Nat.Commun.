This script entails example code to perform mulitlevel analysis on data related to structural synaptic plasticity.


Since data on structural synaptic plasticity parameters violates the assumption of independent observation of commonly used statistical tests, 
multilevel analysis is one approach to account for nested data structures (Aarts et al., 2014). 


The script is divided into variables on dendrite level (e.g. spine density, spine type density) and spine level (e.g. spine volume, spine length), 
as variables on spine level require testing of more random intercepts levels and their nested terms. 

To determine the correct random intercept, all levels of the nested data structure are tested seperately or as nested terms.
The random intercept term explaining most variance (lowest AIC score) is chosen as the random intercept of choice. 

Each analysis is built in a hierarchical manner, requiring the statistical comparison of a simpler model to a more complex model. 
In this manner, the fixed intercept model is compared to the random intercept model. 
In case of statistical signficance, the random intercept model is compared to the predictor model including the determined random intercept. 
The predictor model is only accepted if it explains significantly more variance as the random intercept model. 

After loading the data set of choice, the variable name needs to be adjusted ("dendrite_var1" or "spine_var2") to the variable of choice. 
The included random intercepts are in line with the example data set. 
However, in case of using a different data set the number of nested data levels needs to be analysed and adjusted in the script. 



References 

Aarts, E., Verhage, M., Veenvliet, J. et al. A solution to dependency: using multilevel analysis to accommodate nested data. Nat Neurosci 17, 491–496 (2014). https://doi.org/10.1038/nn.3648
