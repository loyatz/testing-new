# Add the service principal application ID and secret here
ServicePrincipalId="85494321-a685-4f4d-86f7-4516e8e5edf5";
ServicePrincipalClientSecret="Q~A8Q~xD7CZk5jhrvwgxE~oocP1vDA1iHs9gBbES";


export subscriptionId="87365253-b426-4b96-a766-16c2b8a046dd";
export resourceGroup="Sentinel-Practice";
export tenantId="6bd180e5-0af3-4af3-9ce4-c7faed6b04cb";
export location="eastus";
export authType="principal";
export correlationId="d8e91b39-effb-4be6-b8d8-8b5589063889";
export cloud="AzureCloud";


# Download the installation package
LINUX_INSTALL_SCRIPT="/tmp/install_linux_azcmagent.sh"
if [ -f "$LINUX_INSTALL_SCRIPT" ]; then rm -f "$LINUX_INSTALL_SCRIPT"; fi;
output=$(wget https://gbl.his.arc.azure.com/azcmagent-linux -O "$LINUX_INSTALL_SCRIPT" 2>&1);
if [ $? != 0 ]; then wget -qO- --method=PUT --body-data="{\"subscriptionId\":\"$subscriptionId\",\"resourceGroup\":\"$resourceGroup\",\"tenantId\":\"$tenantId\",\"location\":\"$location\",\"correlationId\":\"$correlationId\",\"authType\":\"$authType\",\"operation\":\"onboarding\",\"messageType\":\"DownloadScriptFailed\",\"message\":\"$output\"}" "https://gbl.his.arc.azure.com/log" &> /dev/null || true; fi;
echo "$output";

# Install the hybrid agent
bash "$LINUX_INSTALL_SCRIPT";
sleep 5;

# Run connect command
sudo azcmagent connect --service-principal-id "$ServicePrincipalId" --service-principal-secret "$ServicePrincipalClientSecret" --resource-group "$resourceGroup" --tenant-id "$tenantId" --location "$location" --subscription-id "$subscriptionId" --cloud "$cloud" --enable-automatic-upgrade --correlation-id "$correlationId";
