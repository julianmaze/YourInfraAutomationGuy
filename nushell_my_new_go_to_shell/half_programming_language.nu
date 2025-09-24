# Everything is typed!
# Describe command - lists the data type of a value
let int = 1
let float = 3.14
let boolean = true
let string = "Hello, Nushell!"
let list = [1, 2, 3]
let record = {name: "Nushell", version: "0.107.0"}
let table = [[heading1 heading2]; [0 0] [1 1] [2 2]]

print ($int | describe)
print ($float | describe)
print ($boolean | describe)
print ($string | describe)
print ($list | describe)
print ($record | describe)
print ($table | describe)

# Variables
let my_var = "Hello, World!"
mut my_mut_var = 42
let static_int = $my_mut_var + 8
let tech_stack = ["Nushell", "Rust", "Go", "Python"]
mut favorite_tech = []

# Control Flow
# If/Else statement
if $my_mut_var < 50 and $my_mut_var == 42 {
  echo "Less than 50"
} else if $my_mut_var == 50 {
  echo "Equal to 50"
} else {
  echo "Greater than 50"
}

match "YourInfraAutomationGuy" {
  "Hello, World!" => { echo "Greeting detected!" }
  "YourInfraAutomationGuy" => { echo "Special greeting detected!" }
  "Hello, Nushell!" => { echo "Nushell greeting detected!" }
  _ => { echo "Default greeting." }
}

$my_mut_var = $my_mut_var + 10
$my_mut_var

# Loops
# For loop statement - no guaranteed output
mut array = []
for i in (1..5) {
  echo "Iteration $i"
  $array = $array | append $i
}

for tech in $tech_stack {
  if ($tech == "Go" or $tech == "Nushell") {
    $favorite_tech = $favorite_tech | append $tech
  }
}

# Each expression - guaranteed output
$tech_stack | each { |it| # it is the iterator variable
  if ($it == "Go" or $it == "Nushell") { 
    $it 
  } 
}

let tech_subset = ($tech_stack | each { # Default iterator variable is $in - https://www.nushell.sh/book/pipelines.html#pipeline-input-and-the-special-in-variable
  if ($in == "Go" or $in == "Nushell") { 
    $in 
  } 
})

# Real implementation - loop through pod names and print the output
$env.KUBECONFIG = "/Users/jmaze/Downloads/jmaze-k8s-cilium.yaml"
let pod_name_namespaces = ["kube-system", "dns", "kube-system"]
let pod_names = ["cilium-5gtph", "coredns-6555775456-64pbm", "csi-nfs-node-b8tvn"]
for pod in ($pod_names | enumerate) {
  print $"Processing pod: ($pod.item)"
  kubectl get pod $pod.item -n ($pod_name_namespaces | get $pod.index)
}

# Use a table to get report in yaml format
let table = [[pod_name namespace]; [cilium-5gtph kube-system] [coredns-6555775456-64pbm dns] [csi-nfs-node-b8tvn kube-system]]
let $report = $table | each { |pod|
  kubectl get pod $pod.pod_name -n $pod.namespace -o yaml | from yaml
}

# Show the select command to just get metadata and kind
$report | select metadata kind

# Save report of all pods and pods deployed with helm charts
$report | to yaml | save pods_report.yaml
$report | where metadata.labels has "helm.sh/chart" | to yaml | save pods_deployed_with_helm_charts.yaml