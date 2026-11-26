## 1. Error Handling

- Error handling can be configured at both the pipeline level and individual stage levels using the post section.
- If a failure occurs at any stage, both the pipeline-level failure handler and the corresponding stage-level failure handler will be executed.
- If a pipeline contains 10 sequential stages and stage 3 fails, all subsequent stages will be skipped by default, even if they are valid.
- Is it possible to continue executing the remaining stages even if a failure occurs at Stage 3?
  Yes! It is possible to continue executing subsequent stages even when an earlier stage fails. Jenkins provides the catchError step for this purpose. It catches the error and allows the pipeline to continue executing subsequent stages.

## 2. Setting environment variables

- Declarative Pipeline supports an `environment` directive
- Scripted Pipeline must use the `withEnv` step.
- Jenkins Pipeline exposes environment variables via the global variable `env`.

1. An environment directive used in the top-level pipeline block will apply to all steps within the Pipeline.
2. An environment directive defined within a stage will only apply the given environment variables to steps within the stage.

## Default Environment Variables By Jenkins

The full list of environment variables accessible from within Jenkins Pipeline is documented at
`${YOUR_JENKINS_URL}/env-vars.html/`

- http://13.210.161.203:8080/env-vars.html/

## Setting environment variables dynamically

Environment variables can be set at run time and can be used by shell scripts (sh), Windows batch scripts (bat) and PowerShell scripts (powershell). Each script can either `returnStatus` or `returnStdout`.

## 3. Parameters [Parameterized Jobs]

- Declarative Pipeline allows the Pipeline to accept user-specified parameters at runtime via the `parameters` directive.
- Scripted Pipeline is done with the `properties` step, which can be found in the Snippet Generator.
- The parameters can be defined only at the pipeline level, not at the stage level.
- Those parameters are accessible as members of the `params` variable.
- Declarative Pipeline supports 6 commonly used built-in parameter types.

| Parameter Type | Available Arguments                           |
| -------------- | --------------------------------------------- |
| `string`       | `name`, `defaultValue`, `description`, `trim` |
| `text`         | `name`, `defaultValue`, `description`         |
| `booleanParam` | `name`, `defaultValue`, `description`         |
| `password`     | `name`, `defaultValue`, `description`         |
| `choice`       | `name`, `choices`, `description`              |
| `file`         | `name`, `description`                         |

## 4. Credentials

## For secret text, usernames and passwords, and secret files

Jenkins' declarative Pipeline syntax has the `credentials()` helper method `(used within the environment directive)` which supports secret text, username and password, as well as secret file credentials.

In a Declarative Pipeline, the credentials() helper method can be used only inside the environment directive whereas the environment can be defined at pipeline-level and also stage-level.

The credentials() helper method accepts the Credential ID configured in Jenkins. The ID specified in the pipeline must match the Credential ID created in Jenkins.

## 5. Parallel Stages

- Usually Jenkins run the pipeline job stages sequentially. Suppose if you would like to run them simultaneously, then define parallel section.

## 6. Agent vs Multiple Agents

## Interview Questions

1. Scripted Pipeline vs Declarative Pipeline
2. Can we execute three stages on three different operating systems?

Yes. Set `agent none` at the pipeline level and define a separate `agent` for each stage, specifying the required operating system or execution environment. This allows each stage to run on a different agent.
