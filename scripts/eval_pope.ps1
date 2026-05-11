# POPE evaluation via lmms-eval (Windows). Run from project root in PowerShell.
# Prerequisites: pip install LLaVA-NeXT + lmms-eval; see docs/POPE_REPLICATION.md

# Native tools (accelerate) write benign messages to stderr; Stop would abort the script.
$ErrorActionPreference = "Continue"

if (-not $env:CUDA_VISIBLE_DEVICES) { $env:CUDA_VISIBLE_DEVICES = "0" }

$ProjectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$Stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$OutputRoot = if ($env:OUTPUT_ROOT) { $env:OUTPUT_ROOT } else { Join-Path $ProjectRoot "results\pope_$Stamp" }

$Pretrained = if ($env:PRETRAINED) { $env:PRETRAINED } else { "lmms-lab/llama3-llava-next-8b" }
$ConvTemplate = if ($env:CONV_TEMPLATE) { $env:CONV_TEMPLATE } else { "llava_llama_3" }
$NumProcesses = if ($env:NUM_PROCESSES) { $env:NUM_PROCESSES } else { "1" }
# Use "sdpa" (PyTorch) by default; "None" is rejected by transformers 4.46+.
$AttnImpl = if ($env:ATTN_IMPL) { $env:ATTN_IMPL } else { "sdpa" }
if (-not $env:WANDB_MODE) { $env:WANDB_MODE = "disabled" }

$ModelArgs = "pretrained=$Pretrained,conv_template=$ConvTemplate,attn_implementation=$AttnImpl"

$LimitArg = @()
if ($env:LIMIT -and $env:LIMIT -ne "") {
  $LimitArg = @("--limit", $env:LIMIT)
  Write-Warning "LIMIT=$($env:LIMIT) - smoke tests only; do not use for reported pope_accuracy."
}

New-Item -ItemType Directory -Force -Path $OutputRoot | Out-Null

Write-Host "POPE eval - output: $OutputRoot"
Write-Host "Model: $Pretrained | conv_template: $ConvTemplate | processes: $NumProcesses"

$LogFile = Join-Path $OutputRoot "pope_eval.log"

$Python = Join-Path $ProjectRoot ".venv\Scripts\python.exe"
if (-not (Test-Path $Python)) { $Python = "python" }

& $Python -m accelerate.commands.launch --num_processes=$NumProcesses `
  -m lmms_eval `
  --model llava `
  --model_args $ModelArgs `
  --tasks pope `
  --batch_size 1 `
  @LimitArg `
  --log_samples `
  --log_samples_suffix "llava_next_pope_$Stamp" `
  --output_path $OutputRoot `
  2>&1 | Tee-Object -FilePath $LogFile

Write-Host "Done. Main log: $LogFile"
