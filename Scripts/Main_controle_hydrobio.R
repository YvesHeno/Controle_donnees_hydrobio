Main_controle_hydrobio <- function()
{
  ## CHARGEMENT DES PACKAGES ----
  dependencies <- c("dplyr", "sfsmisc", "tidyr","purrr","stringr","mapview",
                    "vegan", "ade4", "ranger", "mlr","sf","tidyverse","httr")
  map(.x = dependencies,.f=library,character.only = TRUE)
  ## chargement des fonctions
  functions <- list.files(path = "Scripts",
                          pattern = ".R$",
                          full.names = TRUE)
  map(.x = functions,
      .f = source)
  
  
  ###########################################################
  #     macro invertébrés                      
  ###########################################################
  
  Liste_en_cours <- f_recup_liste_en_cours()
  Liste_minv <- f_recup_hubeau_minv(Liste_en_cours$CODE_STATION)
  Liste_minv <- f_rajoute_data_encours(Liste_minv)
  Liste_minv <- f_clean(Liste_minv)#nettoyage, dedoublonnage...
  i2m2 <- f_calcule_i2m2(Liste_minv)
  
}