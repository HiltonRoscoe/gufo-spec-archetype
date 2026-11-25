#Requires -Version 7.0
<#
    Generate a specification repository from this archetype.
    Installs gufo-coverage, gufo-harness, and this archetype into the local Maven repository first.
#>
param(
    [Parameter(Mandatory = $true)]
    [string] $ArtifactId,

    [string] $Prefix,

    [string] $SpecName,

    [string] $Namespace,

    [string] $GroupId = 'com.hiltonroscoe.gufo',

    [string] $Package,

    [string] $Destination,

    # Also the archetype version and the generated project version.
    # Split the three if those artifacts stop sharing one version.
    [string] $HarnessVersion = '0.1.0-SNAPSHOT',

    [Parameter(Mandatory = $true)]
    [ValidateSet('iso', 'w3c', 'original')]
    [string] $CopyrightPolicy,

    [string] $CoverageRef = '19796f63140573fccad9bebe2a8a2bc4ac0a22b3',

    [string] $HarnessRef = '56e542d3e188f9cc96c2591f2ba8a86360cf2f1b',

    [string] $MarkupRef = '9cd022461ae88ef8bef2cfca6b50bdcbe718b3d5'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if ($ArtifactId -notmatch '^[a-z][a-z0-9-]+$') {
    throw "ArtifactId must be a lowercase Maven id, for example gufo-example."
}

$short = $ArtifactId -replace '^gufo-', ''
# Canonical Turtle prefixes used by the existing family repositories.
$prefixMap = @{
    'gufo-sgml'     = 'sgml'
    'gufo-dsssl'    = 'dsssl'
    'gufo-hytime'   = 'hytime'
    'gufo-grove'    = 'grove'
    'gufo-markup'   = 'markup'
    'gufo-xml'      = 'xml1'
    'gufo-xmlns'    = 'xmlns'
    'gufo-xpath10'  = 'xpath'
    'gufo-coverage' = 'cov'
}
if (-not $Prefix) {
    if ($prefixMap.ContainsKey($ArtifactId)) {
        $Prefix = $prefixMap[$ArtifactId]
    }
    else {
        $Prefix = ($short -replace '[^A-Za-z0-9]', '')
        if ($Prefix.Length -gt 8) { $Prefix = $Prefix.Substring(0, 8) }
        Write-Warning "Prefix not in the canonical map; derived '$Prefix' from '$ArtifactId'. Pass -Prefix to override."
    }
}
if ($Prefix -notmatch '^[A-Za-z][A-Za-z0-9]*$') {
    throw "Prefix must be a Turtle-safe name. Got '$Prefix'."
}
$reserved = @('rdf', 'rdfs', 'owl', 'xsd', 'sh', 'skos', 'dc', 'dct', 'dcterms', 'vann', 'time', 'gufo', 'co', 'cov')
if ($reserved -contains $Prefix) {
    throw "Prefix '$Prefix' is reserved for a shared vocabulary. Pass -Prefix to choose another."
}
if (-not $SpecName) {
    $SpecName = (Get-Culture).TextInfo.ToTitleCase($short -replace '-', ' ')
}
if (-not $Namespace) {
    $Namespace = "https://hiltonroscoe.com/ns/gufo/$short#"
}
if (-not $Namespace.EndsWith('#') -and -not $Namespace.EndsWith('/')) {
    throw "Namespace must end with '#' or '/'. Got '$Namespace'."
}
if (-not $Package) {
    $Package = "$GroupId.$($short -replace '-', '')"
}
if ($Package -notmatch '^[A-Za-z_][A-Za-z0-9_]*(\.[A-Za-z_][A-Za-z0-9_]*)*$') {
    throw "Package is not a Java package name. Got '$Package'."
}

$here = $PSScriptRoot
$repos = Split-Path -Parent $here
if (-not $Destination) {
    $Destination = Join-Path $repos $ArtifactId
}
if (Test-Path $Destination) {
    throw "Destination already exists: $Destination"
}

$coverage = Join-Path $repos 'gufo-coverage'
if (-not (Test-Path (Join-Path $coverage 'pom.xml'))) {
    throw "gufo-coverage was not found at $coverage. Install that sibling before generating."
}

$harness = Join-Path $repos 'gufo-harness'
if (-not (Test-Path (Join-Path $harness 'pom.xml'))) {
    throw "gufo-harness was not found at $harness. Install com.hiltonroscoe.gufo:gufo-harness:$HarnessVersion before generating."
}

Write-Host "Installing gufo-coverage"
& (Join-Path $coverage 'mvnw.cmd') -f (Join-Path $coverage 'pom.xml') -q install
if ($LASTEXITCODE -ne 0) { throw "gufo-coverage install failed" }

Write-Host "Installing gufo-harness $HarnessVersion"
& (Join-Path $harness 'mvnw.cmd') -f (Join-Path $harness 'pom.xml') -q install
if ($LASTEXITCODE -ne 0) { throw "gufo-harness install failed" }

Write-Host "Installing gufo-spec-archetype"
& (Join-Path $here 'mvnw.cmd') -f (Join-Path $here 'pom.xml') -q install
if ($LASTEXITCODE -ne 0) { throw "archetype install failed" }

$parent = Split-Path -Parent $Destination
New-Item -ItemType Directory -Force -Path $parent | Out-Null

Write-Host "Generating $ArtifactId in $Destination"
& (Join-Path $here 'mvnw.cmd') -f (Join-Path $here 'pom.xml') -q archetype:generate `
    "-DinteractiveMode=false" `
    "-DarchetypeGroupId=com.hiltonroscoe.gufo" `
    "-DarchetypeArtifactId=gufo-spec-archetype" `
    "-DarchetypeVersion=$HarnessVersion" `
    "-DarchetypeCatalog=local" `
    "-DgroupId=$GroupId" `
    "-DartifactId=$ArtifactId" `
    "-Dversion=$HarnessVersion" `
    "-Dpackage=$Package" `
    "-Dprefix=$Prefix" `
    "-Dnamespace=$Namespace" `
    "-DspecName=$SpecName" `
    "-DharnessVersion=$HarnessVersion" `
    "-DcopyrightPolicy=$CopyrightPolicy" `
    "-DcoverageRef=$CoverageRef" `
    "-DharnessRef=$HarnessRef" `
    "-DmarkupRef=$MarkupRef" `
    "-DoutputDirectory=$parent"
if ($LASTEXITCODE -ne 0) { throw "archetype:generate failed" }

Write-Host "Generated $Destination"
Write-Host "Prefix $Prefix  Namespace $Namespace  Package $Package"
