# Geospatial command-line tools

Inspect raster metadata:

```bash
gdalinfo input.tif
```

Reproject a raster:

```bash
gdalwarp -t_srs EPSG:3035 input.tif output-3035.tif
```

Inspect vector data:

```bash
ogrinfo -so -al input.gpkg
```

Transform a coordinate:

```bash
printf '%s\n' '13.4 52.5' | cs2cs EPSG:4326 EPSG:3035
```

Use a Pixi environment when a project requires Python bindings that must match
specific GDAL or PROJ versions.

