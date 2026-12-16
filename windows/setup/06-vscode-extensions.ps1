$extensions = @('ms-python.python','ms-python.vscode-pylance','golang.go','ms-azuretools.vscode-docker','eamodio.gitlens','esbenp.prettier-vscode','dbaeumer.vscode-eslint','github.copilot','github.copilot-chat','ms-vscode-remote.remote-containers')
foreach ($extension in $extensions) { code --install-extension $extension }
