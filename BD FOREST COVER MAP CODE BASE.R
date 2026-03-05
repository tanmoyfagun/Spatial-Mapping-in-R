setwd("D:/Time Series")
getwd(D:/Time Series)
getwd()
install.packages("remotes")
remotes::install_github("tylermorganwall//rayshader")
remotes::install_github("tylermorganwall/rayshader")
install.packages("rayshader")
remotes::install_github("tylermorganwall/rayshader", force = TRUE)
3
remotes::install_github("tylermorganwall/rayrender", force = TRUE)
remotes::install_github(("dmurdoch/rgl"))
libs<-c("tidyverse","terra","giscoR","sf","rayshader")
installed_libraries <- libs %in% rownames(installed.packages())
if (any(installed_libraries == F)){
  install.packages(libs[!installed_libraries])
}
invisible(lapply(libs, library, character.only = T))
crsLONGLAT <- "+proj=longlat+datum=WGS84+no_defs"
get_country_borders <- function() {
  country_borders <- giscoR::gisco_get_countries(
    resolution = "10",
    country = "SE"
  )
  return(country_borders)
}


country_borders <- get_country_borders() |>
  sf::st_transform(crsLONGLAT)
country_borders <- get_country_borders() |> sf::st_transform(crsLONGLAT)
country_borders <- get_country_borders() |>
  sf::st_transform(crsLONGLAT)
country_borders <- get_country_borders() |>
  sf::st_transform(crsLONGLAT)
crsLONGLAT <- "+proj=longlat +datum=WGS84 +no_defs"
get_country_borders <- function() {
  country_borders <- giscoR::gisco_get_countries(
    resolution = "10",
    country = "SE"
  )
  return(country_borders)
}
country_borders <- get_country_borders() |>
  sf::st_transform(crsLONGLAT)
plot(sf::st_geometry(country_borders))
start_url <- "https://s3-eu-west-1.amazonaws.com/vito.landcover.global/v3.0.1/2019/"
var_url <- c("E000N60/E000N60", "E000N80/E000N80", "E020N80/E020N80")
end <- "_PROBAV_LC100_global_v3.0.1_2019-nrt_Tree-CoverFraction-layer_EPSG-4326.tif"
urls <- paste0(start_url, var_url, end)
for (url in urls) {
  download.file(url, destfile = basename(url), mode = "wb",timeout = 999)
}
raster_files <- list.files(
  path = getwd(),
  pattern = end,
  full.names = T
)
raster_files
forest_cover <- lapply(raster_files, terra::rast)
forest_cover_mosaic <- do.call(terra::mosaic, forest_cover)
raster_files
forest_cover <- lapply(raster_files, terra::raster)
forest_cover_mosaic <- do.call(terra::mosaic, forest_cover)
library(raster)

# Read TIFF files using raster()
forest_cover <- lapply(raster_files, raster)

# Verify if the files were read correctly
print(forest_cover)
install.packages("GDAL")
getwd()
setwd("D:/Time Series")
getwd()
plot(forest_cover_mosaic)
plot(sf::st_geometry(country_borders), add = T)
get_forest_cover_cropped <- function() {
  country_borders_vect <- terra::vect(
    country_borders
  )
  forest_cover_cropped <- terra::crop(
    forest_cover_mosaic, country_borders_vect,
    snap = "in", mask = T
  )  
  get_forest_cover_cropped <- function() {
    country_borders_vect <- terra::vect(
      country_borders
    )
    forest_cover_cropped <- terra::crop(
      forest_cover_mosaic, country_borders_vect,
      snap = "in", mask = T
    )
    
    return(forest_cover_cropped)
  }
   
  forest_cover_df <- forest_cover_cropped |>
    as.data.frame(xy = T)  
  names(forest_cover_df)
  names(forest_cover_df)[3] <- "percent_cover"
  summary(forest_cover_df$percent_cover)
  min_val <- min(forest_cover_df$percent_cover)
  max_val <- max(forest_cover_df$percent_cover)
  limits <- c(min_val, max_val)
  breaks <- seq(from = min_val, to = max_val, by = 20)
  cols <- rev(c("#276604", "#ddb746", "#ffd3af", "#ffeadb"))
  texture <- colorRampPalette(cols)(256)
  get_country_borders <- function() {
    country_borders <- giscoR::gisco_get_countries(
      resolution = "10",
      country = "SE"
    )
    return(country_borders)
  }
  country_borders <- get_country_borders() |>
    sf::st_transform(crsLONGLAT)
  plot(sf::st_geometry(country_borders))
  setwd("D:/Time Series")
getwd()  
for (url in urls) {
  download.file(url, destfile = basename(url), mode = "wb",timeout = 999)
}
