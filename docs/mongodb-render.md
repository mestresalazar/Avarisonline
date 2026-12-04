# Preparação para MongoDB Atlas e Render

## O que foi preparado

- `services/mongodb-api/`: serviço Node.js independente que conecta ao MongoDB Atlas e expõe `GET /health` (processo ativo) e `GET /ready` (conexão com o banco testada com `ping`).
- `render.yaml`: Blueprint para criar esse serviço web no Render. O Blueprint pede `MONGODB_URI` como variável privada e define o banco `sourceofmana`.
- `services/mongodb-api/.env.example`: exemplo sem credenciais para execução local.

Esse scaffold permite testar a conexão e a configuração de implantação. **Ele ainda não grava contas, personagens ou progresso do jogo.** Não há endpoints de dados expostos.

## Importante: banco atual do jogo

O servidor Godot continua usando SQLite por meio de `Launcher.SQL` e do addon SQLite. A implementação contém consultas SQL, migrações e rotinas de contas, autenticação, personagens, itens, estatísticas e progresso. O serviço novo não substitui essa camada e o jogo não o chama ainda. Portanto, implantar o Blueprint, por si só, não migra nem persiste dados do jogo no MongoDB.

A migração funcional precisa substituir/adaptar a camada `sources/sql/SQL.gd`, revisar o esquema e as migrações, manter a validação de senhas/tokens e persistir dados ao criar, atualizar e desconectar personagens. Também será necessário testar concorrência, recuperação de falhas e compatibilidade dos clientes. Não remova o SQLite nem suas cópias de segurança antes de concluir e validar essa migração.

## Configuração do MongoDB Atlas

1. Crie um cluster e um usuário de banco no Atlas.
2. Configure a lista de acesso de rede para permitir conexões do Render. Para produção, prefira uma regra restrita/Private Link se disponível para sua conta/região; não mantenha `0.0.0.0/0` como solução permanente.
3. Copie a connection string SRV do Atlas. Substitua os marcadores e faça URL-encode de caracteres especiais na senha.
4. Nunca coloque a string real em arquivos versionados, no código, em issues ou em logs.

## Publicar no GitHub e criar o serviço no Render

1. Envie o repositório ao GitHub. O arquivo `.env` está ignorado; confirme também que nenhum segredo foi incluído no histórico.
2. No Render, escolha **New + → Blueprint** e conecte o repositório. Revise o serviço `sourceofmana-mongodb-api` definido em `render.yaml`.
3. Quando solicitado, informe `MONGODB_URI` como variável secreta/privada. `MONGODB_DB` já vem como `sourceofmana`.
4. Após o deploy, acesse `https://<servico>.onrender.com/health` e `/ready`. `health` confirma o processo; `ready` também confirma o `ping` no Atlas. O serviço retorna apenas status e não oferece rotas para ler ou alterar dados.
5. A instância gratuita do Render pode entrar em suspensão após inatividade. Isso não apaga os dados do Atlas, mas pode causar demora na primeira requisição.

## Execução local do serviço

Na pasta `services/mongodb-api`, instale as dependências com `npm install`, copie `.env.example` para `.env`, preencha os valores locais e execute `npm start`. O endpoint `/ready` deve responder com `200` e `{"status":"ready",...}`. Não compartilhe nem versione o `.env`.

## Observação sobre o servidor multiplayer

O projeto Godot oferece transporte ENet e WebSocket. O Blueprint acima hospeda somente o bootstrap HTTP descrito neste documento; não publica o servidor de jogo Godot nem configura os clientes para usarem esse endereço. Planeje a hospedagem do servidor multiplayer separadamente, considerando os protocolos/portas de que ele precisa. A implantação do site HTTP no Render não equivale à implantação do servidor do MMORPG.
