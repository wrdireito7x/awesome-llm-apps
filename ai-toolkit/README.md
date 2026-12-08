# Central de ferramentas de IA

Esta configuração adicional preserva os projetos originais. Não é uma implantação permanente, nem uma conexão automática com ChatGPT. Nenhuma chave de API é incluída.

## 1. Python / Codespaces
Use a branch ai-toolkit-setup, escolha o devcontainer AI Toolkit - Python. O postCreateCommand instala Scrapling (incluindo suporte MCP) e um exemplo da coleção Awesome LLM Apps em ambientes separados. Pode haver consumo de cota ou cobrança do Codespaces. Revise dependências de terceiros antes de autorizar a execução.

No terminal Linux/macOS/WSL:
```sh
bash ai-toolkit/setup-python.sh
cd ai-toolkit
.venvs/llm-demo/bin/streamlit run ../starter_ai_agents/ai_travel_agent/travel_agent.py --server.address 127.0.0.1
```
A demonstração pede chaves OpenAI e SerpAPI na interface. Outros exemplos têm dependências e credenciais próprias; não foram instalados indiscriminadamente.

Para clientes MCP compatíveis, o executável local é ai-toolkit/.venvs/scrapling/bin/scrapling-mcp. Use caminho absoluto no cliente e configure permissões mínimas. A instalação não registra automaticamente o servidor. Use apenas fontes e sites autorizados; não contorne controles de acesso.

## 2. Docker local (Open Design, Langflow, OpenHands)
Requer Docker Engine + Compose v2 ou Docker Desktop, Python 3 e máquina com recursos suficientes. Execute a partir da raiz do repositório:
```sh
cd ai-toolkit
python3 init-secrets.py
docker compose config --quiet
docker compose up -d open-design langflow
docker compose ps
```
- Open Design: http://127.0.0.1:7456 (usuário open-design, senha OD_API_TOKEN no .env).
- Langflow: http://127.0.0.1:7860 (usuário langflow, senha LANGFLOW_SUPERUSER_PASSWORD).
- OpenHands: inicie separadamente com `docker compose --profile agents up -d openhands`; abra http://127.0.0.1:8000/canvas e use LOCAL_BACKEND_API_KEY quando solicitado. O workspace é um volume separado; não se monta o diretório pessoal, nem o socket Docker do host. O agente executa código: use somente um ambiente isolado e dados não sensíveis.

As portas são locais; não publique na internet. Para acesso remoto, configure um canal privado autenticado antes. Para parar: `docker compose --profile agents down`. Os volumes persistem. Não use down -v se desejar conservar os dados.

As imagens Open Design e Langflow seguem os tags oficiais latest; revise e fixe versões/digests após validar em seu ambiente. OpenHands usa o tag documentado 1.50.0. A validação de configuração não equivale a teste de execução.

## 3. Catálogos (não requerem instalação)
- [Public APIs](https://github.com/wrdireito7x/public-apis)
- [Awesome MCP Servers](https://github.com/wrdireito7x/awesome-mcp-servers)
- [Awesome](https://github.com/wrdireito7x/awesome)
- [Free-for-dev](https://github.com/wrdireito7x/free-for-dev)

## 4. Projetos e instruções oficiais
- [Open Design](https://github.com/wrdireito7x/open-design/blob/main/README.md)
- [Langflow](https://github.com/wrdireito7x/langflow/blob/main/README.md)
- [OpenHands](https://github.com/wrdireito7x/OpenHands/blob/main/README.md)
- [Scrapling](https://github.com/wrdireito7x/Scrapling/blob/main/README.md)
- [Awesome LLM Apps](https://github.com/wrdireito7x/awesome-llm-apps/blob/main/README.md)

O ambiente Docker e o ambiente Python são independentes. Não insira chaves em commits, nem utilize dados institucionais ou pessoais sensíveis em agentes externos sem autorização.
