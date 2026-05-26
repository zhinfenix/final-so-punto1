#!/bin/bash

AWS_REGION="us-east-2"
AWS_ACCOUNT_ID="380607195039"
REPO_NAME="lambda-final-so"
IMAGE_URI="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${REPO_NAME}"

echo "Iniciando proceso de despliegue..."

aws ecr get-login-password --region $AWS_REGION | docker login --username AWS --password-stdin ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com

docker build --provenance=false -t $REPO_NAME .

docker tag ${REPO_NAME}:latest ${IMAGE_URI}:latest

docker push ${IMAGE_URI}:latest

echo "Despliegue finalizado con exito."
