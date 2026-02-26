# ~/.zsh/conf.d/aws.zsh — AWS aliases

alias aws-whoami="aws sts get-caller-identity"
alias aws-profiles="aws configure list-profiles"

alias aws-dev="export AWS_DEFAULT_PROFILE=dev && kc-dev"
alias aws-stg="export AWS_DEFAULT_PROFILE=stg && kc-stg"
alias aws-prod="export AWS_DEFAULT_PROFILE=prod && kc-prod"

alias ecr-login="aws ecr get-login-password --region eu-west-1 | docker login --username AWS --password-stdin 012738153021.dkr.ecr.eu-west-1.amazonaws.com"
