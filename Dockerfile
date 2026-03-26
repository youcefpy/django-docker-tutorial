from python:3.13.12-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1
#Prevents Python from buffering stdout and stderr
ENV PYTHONUNBUFFERED=1 
 
WORKDIR /app

#install curl 
RUN apt update
RUN apt-get install -y curl
  
#install uv in docker 
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

#copy the requirements.txt file in our dir of the image
COPY requirements.txt .
COPY entrypoint.sh .
RUN uv pip install -r requirements.txt --system

COPY . .

EXPOSE 8000
RUN chmod +x entrypoint.sh
CMD ["./entrypoint.sh"]