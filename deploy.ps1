$ErrorActionPreference = "Stop"

$SERVER    = "zn-server"
$NGINX_DIR = "/home/zincoid/nginx"
$WORK_DIR  = "$NGINX_DIR/dist/zincoid"
$TAR_NAME  = "dist.tar.gz"
$SSH_OPTS  = "-o StrictHostKeyChecking=accept-new"

function Exec {
    param([string]$Command)
    Write-Host "> $Command" -ForegroundColor DarkGray
    Invoke-Expression $Command
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Command failed with exit code $LASTEXITCODE" -ForegroundColor Red
        exit $LASTEXITCODE
    }
}

Write-Host "[ === Nginx Deployment === ]" -ForegroundColor Cyan

Write-Host "[ === [1/7] Building === ]" -ForegroundColor Cyan
Exec "npm run build"

Write-Host "[ === [2/7] Packing $TAR_NAME === ]" -ForegroundColor Cyan
Exec "tar -czvf $TAR_NAME -C dist ."

Write-Host "[ === [3/7] Uploading to ${SERVER}:$NGINX_DIR/dist === ]" -ForegroundColor Cyan
Exec "scp $SSH_OPTS $TAR_NAME ${SERVER}:${NGINX_DIR}/dist"

Write-Host "[ === [4/7] Recreating $WORK_DIR on server === ]" -ForegroundColor Red
Exec "ssh $SSH_OPTS $SERVER rm -rf $WORK_DIR"
Exec "ssh $SSH_OPTS $SERVER mkdir -p $WORK_DIR"

Write-Host "[ === [5/7] Extracting on server === ]" -ForegroundColor Cyan
Exec "ssh $SSH_OPTS $SERVER tar -xzvf $NGINX_DIR/dist/$TAR_NAME -C $WORK_DIR"

Write-Host "[ === [6/7] Reloading nginx === ]" -ForegroundColor Cyan
Exec "ssh $SSH_OPTS $SERVER sudo /usr/local/sbin/nginx -c $NGINX_DIR/conf/nginx.conf -s reload"

Write-Host "[ === [7/7] Removing $TAR_NAME === ]" -ForegroundColor Red
Exec "rm $TAR_NAME"
Exec "ssh $SSH_OPTS $SERVER rm -f $NGINX_DIR/dist/$TAR_NAME"

Write-Host "[ === Nginx Deployment Done === ]" -ForegroundColor Green
