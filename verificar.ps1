param(
    [Parameter(Mandatory=$true)][string]$MpsHome,
    [string]$JdkHome = $env:JAVA_HOME,
    [ValidateSet('verify','language','sandbox','tests')][string]$Objetivo = 'verify'
)
$ErrorActionPreference = 'Stop'
if (-not $JdkHome) { $JdkHome = Join-Path $MpsHome 'jbr' }
$java = Join-Path $JdkHome 'bin/java.exe'
if (-not (Test-Path -LiteralPath $java)) { throw 'Indica -JdkHome con el JDK compatible con tu distribución de MPS.' }
$mpsPath = (Resolve-Path -LiteralPath $MpsHome).Path
$ant = Join-Path $mpsPath 'lib/ant'
& $java "-Dant.home=$ant" -cp "$ant/lib/*;$mpsPath/lib/*" org.apache.tools.ant.Main "-Dmps.home=$mpsPath" -f (Join-Path $PSScriptRoot 'build.xml') $Objetivo
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
if ($Objetivo -in @('verify','tests')) {
    $junit = Join-Path $PSScriptRoot 'build/test-reports/TEST-junit-jupiter.xml'
    $suite = ([xml](Get-Content -Raw -Encoding UTF8 -LiteralPath $junit)).testsuite
    if ([int]$suite.tests -lt 8 -or [int]$suite.skipped -gt 0 -or [int]$suite.failures -gt 0 -or [int]$suite.errors -gt 0) {
        throw 'La suite nativa de MPS no completó todas las pruebas.'
    }
    Write-Output "MPS completó $($suite.tests) pruebas."
}
if ($Objetivo -in @('verify','sandbox')) {
    $reports = Join-Path $PSScriptRoot 'sandbox/source_gen/protoclin/sandbox'
    $expected = @{
        Triaje = @('Cumple en todas las trazas ejecutables.', 'sin cierre posible: ninguno')
        Medicacion = @('Cumple en todas las trazas ejecutables.', 'inalcanzables: ninguno')
        Observacion = @('Cumple en todas las trazas ejecutables.', 'sin cierre posible: ninguno')
        DestinoAjeno = @('C1 · Origen y destino deben pertenecer al protocolo.')
        RolAusente = @('T1 · El rol de «tratar» no participa en el protocolo.')
        DosIniciales = @('C3 · Se requiere exactamente un estado inicial.')
        Atajo = @('inalcanzables: Archivo', 'sin cierre posible: Abandono', 'Contraejemplo mínimo: tratar', 'Ingreso —tratar→ Abandono')
        AtajoSilencioso = @('Contraejemplo mínimo: tratar', 'Ingreso —λ→ Espera —tratar→ Abandono')
    }
    foreach ($caseName in $expected.Keys) {
        $report = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $reports "$caseName/$caseName.md")
        foreach ($fragment in $expected[$caseName]) {
            if (-not $report.Contains($fragment)) { throw "$caseName no produjo el texto esperado [$fragment]." }
        }
    }
    Write-Output 'Los ocho informes coinciden con los resultados esperados.'
}
