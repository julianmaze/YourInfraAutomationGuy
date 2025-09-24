# Call external commands on path
man cp
curl "https://api.kanye.rest/"
terraform version | grep "Terraform"
python3.10 --version

# Call nushell built-in commands
ls
ps
ps | length
cd ..
echo "Hello, Nushell!" | save hello.txt 

# Call nushell scripts
./0_hello_nushell.nu

# Set environment variables
$env
$env.PATH
$env.MY_CUSTOM_VAR = "my_value"
$env.MY_CUSTOM_VAR

# Source nushell scripts
source ./1_source_hello_nushell.nu

# Nushell config file
  # config.nu is commonly used to:
  # Set environment variables for Nushell and other applications
  # Set Nushell settings in $env.config
  # Load modules or source files so that their commands are readily available
  # Run any other applications or commands at startup
code $"($nu.default-config-dir)/config.nu"

# or 
$env.EDITOR = "code"
config nu