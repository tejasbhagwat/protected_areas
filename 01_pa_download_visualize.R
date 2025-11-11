#-------------------------------------------------------------------------------------------------------------------------
# Load necessary packages 
#install.packages("wdpar")
library(wdpar); library(dplyr); library(ggplot2); library(sf); library(rnaturalearth); library(rnaturalearthdata)
library(terra)
#-------------------------------------------------------------------------------------------------------------------------
# Download WDPA data for a specific country
cameroon_pa <- wdpa_fetch("Cameroon", wait = TRUE) %>% st_make_valid()
#-------------------------------------------------------------------------------------------------------------------------
# Download administrative data for the same country
cameroon_admin <- ne_countries(country = "Cameroon", returnclass = "sf") %>% st_make_valid()
#-------------------------------------------------------------------------------------------------------------------------
# Make sure they have the same projections and valid geometries 
cameroon_pa <- st_transform(cameroon_pa, st_crs(cameroon_admin))
crs(cameroon_pa, proj = T); crs(cameroon_admin, proj = T) # Should be the same
#-------------------------------------------------------------------------------------------------------------------------
# Plot the protected areas over the country map
ggplot() +
  geom_sf(data = cameroon_admin, fill = "lightgrey", color = "white") +
  geom_sf(data = cameroon_pa, aes(fill = IUCN_CAT), color = "black", alpha = 0.6) +
  theme_minimal() +
  labs(title = "Protected Areas in Cameroon",
       fill = "IUCN Category")
#-------------------------------------------------------------------------------------------------------------------------
# Filter to Ebo Forest and plot again to the extent of Ebo forest
ebo_forest <- cameroon_pa %>% filter(NAME == "Ebo")
ebo_extent <- st_bbox(ebo_forest) %>% st_as_sfc() %>% st_set_crs(st_crs(cameroon_admin))
ggplot() +
  geom_sf(data = cameroon_admin, fill = "lightgrey", color = "white") +
  geom_sf(data = ebo_forest, aes(fill = IUCN_CAT), color = "black", alpha = 0.6) +
  coord_sf(xlim = c(st_bbox(ebo_extent)$xmin, st_bbox(ebo_extent)$xmax),
           ylim = c(st_bbox(ebo_extent)$ymin, st_bbox(ebo_extent)$ymax)) +
  theme_minimal() +
  labs(title = "Ebo Forest Protected Area in Cameroon",
       fill = "IUCN Category")
#-------------------------------------------------------------------------------------------------------------------------







