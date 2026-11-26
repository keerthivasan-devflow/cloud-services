## Timeline

- 00.00.00 - 00.27.00 - Jenkins Introduction (Architectural Representation)
- 29.00 - EC2 Instance Creation and Jenkins Installation
- 49.00 - Pipeline Job Creation

## CI/CD

Once the developer pushes code to the GitHub repository, GitHub triggers a webhook to notify Jenkins.

Jenkins then initiates a pipeline job that automatically pulls the latest code, builds it, and runs unit tests to validate functionality.

Upon successful completion of the build process, the resulting artifacts are uploaded to an Artifactory server.

Finally, the application is deployed to an AWS Cloud Server for production or staging use.

# Jenkins

github(version control) -> maven(build process) -> docker(containerization) -> ECR/DockerHub -> Kubernetes Cluster/Helm(deploy)

- Jenkins runs on by default some port number - 8080
- After jenkins installation, open the EC2 server's public ip with jenkins port number
- It will show a path to get password which will be useful to login into Jenkins dashboard
- Then install some suggested plugins by community
- Then signup an account on jenkins
- You will be redirected to Jenkins dashboard or home page

## Jenkins Pipeline Job

- server backup
- move code to different environment

## Upstream and DownStream - You can cofigure it using post build action options

- Dev
  - upstream - none
  - downstream - test env
- Test
  - upstream - dev
  - downstream - prod
- Prod
  - upstream - test
  - downstream - none

## Permissions and User Management in Jenkins

## Triggers

- What are the types of triggers?
  - Manual Trigger
  - Upstream and Downstream Trigger
  - Remote Trigger - Available in Jenkins based on URL click along with token
    - When I do have two server on US and India. Once US job finishes its execution, India's job should be executed. That's what remote trigger.
  - Periodic Trigger - Schedule a task to execute automatically at predefined intervals (Usually say it as cron job in Linux)
    - https://crontab.guru/
    - What is 5 Star? \* \* \* \* \* - Lowest value to set to run a job for every minute.
    - minute | hour | day(month) | month | day(week)
    - Where 1 to 24 railway time
    - Where weeks start from 0 to 6
    - Example - 10, 20, 25 on May month at 7.00 PM

- What is build queue?
- What is webhook trigger?
- What is Global role vs Item role vs Agent role?
- Difference between WebHook vs Poll SCM in Jenkins (Triggers)

## Configure Periodic Trigger

- Open a pipeline job
- Click Configure
- Choose Triggers
- Choose Build Triggers Periodically and paste a cron job interval

## References

SimplyByte Youtube Channel


