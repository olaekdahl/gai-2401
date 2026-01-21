# base image with python 3.10, optimized for minimal size
FROM python:3.10-slim

# install pytorch (cpu), torchvision, torchaudio using official CPU package index
RUN pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu

# install additional dependencies for hugging face and serving api
RUN pip install transformers flask

# set hugging face cache directory inside container (helps with permissions and cache management)
ENV HF_HOME=/tmp/hf_home

# pre-download distilgpt2 weights at build time to accelerate first container start
RUN python -c "from transformers import pipeline; pipeline('text-generation', model='distilgpt2')"

# copy application source code into container
COPY app.py /app/app.py

# set working directory for running app
WORKDIR /app

# launch flask app
CMD ["python", "app.py"]