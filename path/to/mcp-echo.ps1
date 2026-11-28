#!/usr/bin/env pwsh
<#
.SYNOPSIS
    MCP Tools Server - A Model Context Protocol server with echo and time tools.
.DESCRIPTION
    Implements the MCP JSON-RPC protocol over stdio, providing "echo" and "get_time" tools.
#>

$ErrorActionPreference = "Stop"

function Write-JsonRpc {
    param([hashtable]$Response)
    $json = $Response | ConvertTo-Json -Depth 10 -Compress
    Write-Host "Content-Length: $($json.Length)`r`n`r`n$json" -NoNewline
}

function Read-JsonRpc {
    $headers = @{}
    while ($true) {
        $line = [Console]::In.ReadLine()
        if ($null -eq $line -or $line -eq "") { break }
        if ($line -match "^([^:]+):\s*(.+)$") {
            $headers[$Matches[1]] = $Matches[2]
        }
    }
    if ($headers.ContainsKey("Content-Length")) {
        $length = [int]$headers["Content-Length"]
        $buffer = New-Object char[] $length
        [void][Console]::In.ReadBlock($buffer, 0, $length)
        return ($buffer -join "") | ConvertFrom-Json
    }
    return $null
}

function Handle-Initialize {
    param($id)
    return @{
        jsonrpc = "2.0"
        id = $id
        result = @{
            protocolVersion = "2024-11-05"
            capabilities = @{
                tools = @{}
            }
            serverInfo = @{
                name = "mcp-tools-server"
                version = "1.1.0"
            }
        }
    }
}

function Handle-ToolsList {
    param($id)
    return @{
        jsonrpc = "2.0"
        id = $id
        result = @{
            tools = @(
                @{
                    name = "echo"
                    description = "Echoes back the provided message"
                    inputSchema = @{
                        type = "object"
                        properties = @{
                            message = @{
                                type = "string"
                                description = "The message to echo back"
                            }
                        }
                        required = @("message")
                    }
                },
                @{
                    name = "get_time"
                    description = "Returns the current date and time"
                    inputSchema = @{
                        type = "object"
                        properties = @{
                            format = @{
                                type = "string"
                                description = "Optional format string (e.g., 'yyyy-MM-dd HH:mm:ss'). Defaults to ISO 8601 format."
                            }
                        }
                        required = @()
                    }
                }
            )
        }
    }
}

function Handle-ToolsCall {
    param($id, $params)
    $toolName = $params.name
    $arguments = $params.arguments

    if ($toolName -eq "echo") {
        $message = $arguments.message
        return @{
            jsonrpc = "2.0"
            id = $id
            result = @{
                content = @(
                    @{
                        type = "text"
                        text = "Echo: $message"
                    }
                )
            }
        }
    }

    if ($toolName -eq "get_time") {
        $format = $arguments.format
        if ([string]::IsNullOrEmpty($format)) {
            $currentTime = Get-Date -Format "o"
        } else {
            $currentTime = Get-Date -Format $format
        }
        return @{
            jsonrpc = "2.0"
            id = $id
            result = @{
                content = @(
                    @{
                        type = "text"
                        text = "Current time: $currentTime"
                    }
                )
            }
        }
    }

    return @{
        jsonrpc = "2.0"
        id = $id
        error = @{
            code = -32601
            message = "Unknown tool: $toolName"
        }
    }
}

# Main loop
while ($true) {
    $request = Read-JsonRpc
    if ($null -eq $request) { break }

    $response = switch ($request.method) {
        "initialize" { Handle-Initialize -id $request.id }
        "notifications/initialized" { $null }
        "tools/list" { Handle-ToolsList -id $request.id }
        "tools/call" { Handle-ToolsCall -id $request.id -params $request.params }
        default {
            @{
                jsonrpc = "2.0"
                id = $request.id
                error = @{
                    code = -32601
                    message = "Method not found: $($request.method)"
                }
            }
        }
    }

    if ($null -ne $response) {
        Write-JsonRpc -Response $response
    }
}
