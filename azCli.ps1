az --help
az -h
az login --help
az login
az login --use-device-code

#configure az login to not prompt WAM
az config set core.enable_broker_on_windows=false

#details of account we are signed in
az account show

#switch the subscription
az --help
az account list 
az account list --help
az account list --output table  --> list it in table format

az account set -n "subscription name"

az resource list | convertFrom-Json | select-object name, resorceGroup, type | where-object name -like "pay"

# use JMESPATH to select properties  we wanted to returned
az resource list --query "[].name"
az resource list --query "[].{resource:name, rg:resourceGroup, type:type}"

#filter to get resource with pay in the name and otput as a table
az resource list --query "[?contains(name, 'pay')].{resource:name, rg:resourceGroup, type:type}" --output table
az resource list --query "[?contains(name, 'pay')].{resource:name, rg:resourceGroup, type:type}" --output tsv

#sort by function with filter and properties
az resource list --query 'sort_by([], &name)[].name' --output table

#STORAGE
az storage --help   
az storage account --help  
az storage account create --help
az storage account create -n "corpotestcli002" -g "rg-cc-test-001" -l "canadacentral"

az storage account create -name "corpotestcli002" -resource-group "rg-cc-test-001" -location "canadacentral"