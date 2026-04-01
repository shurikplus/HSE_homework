FROM python:3.11-slim-bookworm

RUN python -m pip install Django

COPY minimal_django.py /home/

WORKDIR /home
EXPOSE 80

CMD ["python", "minimal_django.py", "runserver", "0.0.0.0:80"]

