FROM python:3.11.11-alpine3.21

ENV PYTHONUNBUFFERED=1
# just apk add  which grep INSIDE THE CONTAINER ONLY (docker exec -it <container> bash [...then do your thing])  
RUN apk add --no-cache bash binutils g++ \ 
                        geos-dev geos \
                        proj-dev proj \
                        gdal-dev gdal \
                        sfcgal sfcgal-dev  

ENV LD_LIBRARY_PATH=/usr/local/lib:/usr/lib