#!/bin/bash

AWS_REGION="us-east-1"
ACCOUNT_ID="802655955683"
REPOSITORY_NAME="lambda-final-mgt"

IMAGE_URI="$ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/$REPOSITORY_NAME:latest"

echo "Construyendo imagen Docker..."
docker build -t $REPOSITORY_NAME .

echo "Asignando tag latest..."
docker tag $REPOSITORY_NAME:latest $IMAGE_URI

echo "Login en AWS ECR..."
aws ecr get-login-password --region $AWS_REGION | docker login --username AWS --password-stdin $ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com

echo "Subiendo imagen..."
docker push $IMAGE_URI

echo "Proceso completado."