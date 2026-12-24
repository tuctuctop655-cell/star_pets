FROM python:3.12-slim
WORKDIR /app
COPY StarPets_Railway_2_Columns.zip /tmp/site.zip
RUN python -m zipfile -e /tmp/site.zip /app
ENV PYTHONUNBUFFERED=1
EXPOSE 8080
CMD ["python", "server.py"]
