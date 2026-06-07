# SecOps AI Agent - VMG7

## Descripción
Agente de inteligencia artificial especializado en auditoría y hardening de seguridad perimetral (SecOps AI), desarrollado como proyecto final para la asignatura Énfasis 3: Aplicaciones y Servicios Telemáticos - Universidad del Cauca 2026-1.

## Arquitectura
## Stack Tecnológico
- **LLM**: Qwen2.5-7B-Instruct-Q4_K_M via Ollama
- **Framework Agente**: OpenClaw 2026.6.1
- **Canal**: Telegram Bot API
- **VM**: Ubuntu 22.04 | 4 vCPUs | 16GB RAM | 30GB Disco

## Agent Skills

### audit-network
Escaneo silencioso de puertos con nmap sobre la VM local.
- Comando: `/audit_network`
- Ejecución: Autónoma (lectura)

### check-firewall
Verificación de reglas UFW e iptables.
- Comando: `/check_firewall`
- Ejecución: Autónoma (lectura)

### check-logs
Análisis de logs de autenticación para detectar actividad sospechosa.
- Comando: `/check_logs`
- Ejecución: Autónoma (lectura)

### harden-port
Bloqueo de puertos vulnerables mediante UFW.
- Comando: `/harden [puerto]`
- Ejecución: **Requiere aprobación explícita del usuario** (escritura)

## Guardrails (Control de Seguridad)
- Operaciones de **lectura**: se ejecutan de forma autónoma
- Operaciones de **escritura**: requieren confirmación explícita del usuario
- Principio de mínimo privilegio aplicado

## Flujo ReAct
1. **THINK**: El agente analiza la solicitud del usuario
2. **ACT**: Ejecuta la herramienta correspondiente
3. **OBSERVE**: Analiza los resultados
4. **THINK**: Identifica vulnerabilidades o amenazas
5. **ACT**: Reporta y propone acciones de mitigación

## Instalación

### Requisitos
- Ubuntu 22.04
- Node.js v20+
- Ollama

### Pasos
```bash
# Instalar Ollama
curl -fsSL https://ollama.com/install.sh | sh

# Descargar modelo
ollama pull qwen2.5:7b-instruct-q4_K_M

# Instalar OpenClaw
curl -fsSL https://openclaw.ai/install.sh | bash

# Configurar con Ollama y Telegram
openclaw onboard
```

## Integrantes
- Andres Fernando Pabon - Grupo 7

## Universidad del Cauca - 2026
