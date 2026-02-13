param(
  [string]$RepoName,
  [ValidateSet("public","private")][string]$Visibility = "public"
)

if (-not $RepoName) {
  $RepoName = Read-Host "Enter the repository name (e.g. my-valentine)"
}

# Check for required tools
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  Write-Error "GitHub CLI 'gh' is not installed or not in PATH. Install from https://cli.github.com/"
  exit 1
}
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Write-Error "'git' is not installed or not in PATH. Install Git from https://git-scm.com/"
  exit 1
}

# Ensure we're in the project folder (current directory)
$cwd = Get-Location
Write-Output "Working in: $cwd"

# Initialize git repo if needed
$inside = $false
try {
  git rev-parse --is-inside-work-tree 2>$null | Out-Null
  $inside = $true
} catch {
  $inside = $false
}

if (-not $inside) {
  git init
  Write-Output "Initialized empty git repository"
}

# Ensure main branch exists and is checked out
try {
  $currentBranch = git branch --show-current
} catch {
  $currentBranch = ""
}
if (-not $currentBranch) {
  git checkout -b main
} else {
  git branch --show-current | Out-Null
  git checkout main 2>$null || git checkout -b main
}

# Stage all files and commit if there are no commits yet or there are staged changes
$hasHead = $true
try {
  git rev-parse --verify HEAD >$null 2>&1
} catch {
  $hasHead = $false
}

git add .

if (-not $hasHead) {
  git commit -m "Initial commit" --quiet
  Write-Output "Created initial commit"
} else {
  $status = git status --porcelain
  if ($status) {
    git commit -m "Update site" --quiet || Write-Output "No changes to commit"
  } else {
    Write-Output "No changes to commit"
  }
}

# Create the repo and push using gh
$visFlag = if ($Visibility -eq 'private') { '--private' } else { '--public' }
Write-Output "Creating GitHub repository '$RepoName' ($Visibility)..."

# Use gh to create the repo, set remote and push
gh repo create $RepoName $visFlag --source . --remote origin --push --confirm

if ($LASTEXITCODE -ne 0) {
  Write-Error "Failed to create or push the repository via 'gh'. Check the output above for errors."
  exit 1
}

# Show the repo URL
$remoteUrl = (git remote get-url origin) -replace "\.git$",""
Write-Output "Repository pushed: $remoteUrl"
Write-Output "Visit $remoteUrl in your browser. To enable GitHub Pages, open the repo Settings → Pages and select branch 'main' with folder '/'."

Write-Output "Done."
