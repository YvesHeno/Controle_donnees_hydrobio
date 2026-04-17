f_recup_liste_en_cours <- function()
  #charge la liste a controler
  #data de l'année, non qualifiée
{

  Liste_fichiers <-  list.files("Data/MINV",pattern="*.txt",full.names = TRUE)
  n <- length(Liste_fichiers)
  data_entree <- NULL
  for (i in 1:n){
    data_temp <- read.table(Liste_fichiers[i], header = TRUE, sep = "\t",
                            stringsAsFactors = FALSE, quote = "\"",
                            encoding="CP1252",
                            colClasses = c(CODE_OPERATION = "character",
                                           CODE_STATION   = "character",
                                           CODE_TAXON     = "character"),
                            fileEncoding = "CP1252") %>%
      filter(RESULTAT > 0)
    data_entree <- rbind(data_entree,data_temp)
    
  }
  return(data_entree)
}