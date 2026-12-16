param([string]$Stack,[string]$Port)
if (-not $Stack) { $Stack = Read-Host 'Stack [node/python/go/java]' }; if (-not $Port) { $Port = Read-Host 'Expose port [enter to skip]' }
$content = switch ($Stack) {
 node { "FROM node:22-alpine`n`nWORKDIR /app`nCOPY package*.json ./`nRUN npm install`nCOPY . .`n$(if($Port){"EXPOSE $Port`n"})`nCMD [`"npm`",`"run`",`"dev`"]" }
 python { "FROM python:3.12-slim`n`nWORKDIR /app`nCOPY requirements.txt ./`nRUN pip install --no-cache-dir -r requirements.txt`nCOPY . .`n$(if($Port){"EXPOSE $Port`n"})`nCMD [`"python`",`"main.py`"]" }
 go { "FROM golang:1.24-alpine AS builder`nWORKDIR /app`nCOPY go.* ./`nRUN go mod download`nCOPY . .`nRUN go build -o app .`nFROM alpine:3.22`nWORKDIR /app`nCOPY --from=builder /app/app ./app`n$(if($Port){"EXPOSE $Port`n"})`nCMD [`"./app`"]" }
 java { "FROM eclipse-temurin:21-jdk AS builder`nWORKDIR /app`nCOPY . .`nRUN mvn package -DskipTests`nFROM eclipse-temurin:21-jre`nWORKDIR /app`nCOPY --from=builder /app/target/*.jar app.jar`n$(if($Port){"EXPOSE $Port`n"})`nCMD [`"java`",`"-jar`",`"app.jar`"]" }
 default { throw 'Supported stacks: node, python, go, java' }
}
if (Test-Path Dockerfile) { throw 'Dockerfile already exists' }; Set-Content Dockerfile $content
