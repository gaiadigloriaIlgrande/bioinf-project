# Usa un'immagine RockeR (già contiene R, Tidyverse, e dipendenze di sistema)
FROM rocker/r-ver:4.4.1

# Installa PIP (gestore pacchetti Python) e JupyterLab
RUN apt-get update && apt-get install -y --no-install-recommends python3-pip

# Installa i pacchetti R necessari
RUN R -e "install.packages(c('IRkernel', 'jupyterlab'), repos = 'https://cloud.r-project.org/')"

# Installa JupyterLab tramite pip (ora funzionerà)
RUN pip install jupyterlab

# Installa il kernel R per Jupyter (ora funzionerà perché 'jupyter' è installato)
RUN R -e "IRkernel::installspec(name = 'ir', displayname = 'R 4.4.1')"

# Installa il pacchetto data.table (e rmarkdown che è utile)
RUN R -e "install.packages(c('data.table', 'rmarkdown'), repos = 'https://cloud.r-project.org/')"

# Imposta la directory di lavoro (dove verranno montati i tuoi dati)
WORKDIR /home/rstudio

# Espone la porta e avvia JupyterLab
EXPOSE 8888

# Avvia JupyterLab (con la directory di lavoro montata)
CMD ["jupyter", "lab", "--ip='0.0.0.0'", "--port=8888", "--no-browser", "--allow-root", "--NotebookApp.token=''"]