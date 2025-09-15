# Backup angular.json first
Copy-Item angular.json angular.json.backup

# Ensure defaultProject is set correctly
$json = Get-Content angular.json -Raw | ConvertFrom-Json

if (-not $json.defaultProject -or $json.defaultProject -eq "") {
    $projectNames = $json.projects.PSObject.Properties.Name
    if ($projectNames.Count -gt 0) {
        $json.defaultProject = $projectNames[0]
        $json | ConvertTo-Json -Depth 10 | Set-Content angular.json
        Write-Host "defaultProject set to '$($projectNames[0])'"
    } else {
        Write-Host "No projects found in angular.json. Please check manually."
    }
} else {
    Write-Host "defaultProject is already set to '$($json.defaultProject)'"
}

# Function to update Angular version safely
function Update-AngularVersion {
    param(
        [int]$version
    )
    Write-Host "`nUpdating Angular to version $version..."
    ng update @angular/core@$version @angular/cli@$version --force
}

# Step-by-step updates
Update-AngularVersion -version 18
Update-AngularVersion -version 19
Update-AngularVersion -version 20

Write-Host "`nAngular update sequence completed!"
Write-Host "Don't forget to run 'npm install' afterwards and test your app."