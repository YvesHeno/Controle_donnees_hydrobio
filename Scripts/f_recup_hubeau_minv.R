f_recup_hubeau_minv <- function(stations)
{
  library(hubeau)
  f_get_liste_taxo_minv <- function(cdstation){ 
    get_hydrobio_taxons(code_station_hydrobio=cdstation,code_support=13) 
  }
  
  Liste_taxo <- map_df(Stations,f_get_liste_taxo_minv)
  return(Liste_taxo)
  
}
