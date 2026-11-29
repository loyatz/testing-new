# Add the service principal application ID and secret here
ServicePrincipalId="6e75b36e-7679-4bd1-9648-1bb0f773244d";
ServicePrincipalClientSecret="G-C8Q~YWKcsJv72Rzq8dCzfPagZwnCFvoF5NgbF";


export subscriptionId="87365253-b426-4b96-a766-16c2b8a046dd";
export resourceGroup="Sentinel-Practice";
export tenantId="6bd180e5-0af3-4af3-9ce4-c7faed6b04cb";
export location="eastus";
export authType="principal";
export correlationId="2230c52c-ef56-4d26-b0ef-b02cb9935670";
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
