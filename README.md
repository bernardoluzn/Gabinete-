# e-Jud Sim v0.24

Simulador judicial fictício para uso pessoal. O projeto é estático e pode ser publicado gratuitamente pelo GitHub Pages.

## Publicar no GitHub Pages

1. Crie um repositório no GitHub.
2. Envie **todos os arquivos desta pasta para a raiz do repositório**.
3. No repositório, abra **Settings > Pages**.
4. Em **Build and deployment**, selecione **Deploy from a branch**.
5. Escolha a branch `main` e a pasta `/ (root)` e salve.
6. Após o primeiro deploy, o GitHub exibirá o endereço público do site.

Nas atualizações futuras, substitua os arquivos no mesmo repositório e faça um novo commit/push. O endereço do site permanece o mesmo.

## Salvamento

O jogo salva automaticamente no navegador. Para guardar a carreira também na nuvem e poder continuar em outro computador, configure o Supabase na tela **Configurações > Nuvem / site online**.

### Supabase

1. Crie um projeto gratuito no Supabase.
2. Abra o **SQL Editor** e execute `SUPABASE_SETUP.sql`.
3. Copie a URL do projeto e a chave **publicável/anon**.
4. No jogo, abra **Configurações > Nuvem / site online** e informe esses dados.
5. Crie uma conta ou entre e ative o salvamento automático.

**Não use `service_role` ou secret key no navegador.** O SQL incluído ativa Row Level Security para separar os saves por usuário.

## Uso local

Você pode abrir `index.html` diretamente. Para recursos que funcionam melhor por HTTP local, use `INICIAR_LOCAL.bat` no Windows.

## Arquivos principais

- `index.html` — interface do simulador
- `all-scripts.js` — lógica completa do jogo
- `SUPABASE_SETUP.sql` — tabela e políticas de segurança do save em nuvem
- `.nojekyll` — evita processamento desnecessário do GitHub Pages

Todos os nomes, processos e eventos produzidos pelo simulador são fictícios.
