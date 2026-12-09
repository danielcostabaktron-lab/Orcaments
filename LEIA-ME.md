# Orçamentos Técnicos no Vercel com Supabase

O app é uma página estática (`index.html`). Os dados ficam no Supabase, e só quem tem login entra.

Arquivos desta pasta:
- `index.html` — o app inteiro
- `config.js` — onde você cola o endereço e a chave do Supabase
- `supabase.sql` — script que cria a tabela e as regras de acesso
- `LEIA-ME.md` — este guia

## 1. Criar o banco (Supabase)
1. Crie uma conta em supabase.com e um projeto novo (o plano gratuito serve).
2. No menu **SQL Editor**, cole o conteúdo de `supabase.sql` e clique em **Run**.
3. Em **Authentication > Sign In / Providers**, desligue **Allow new users to sign up**. Assim ninguém cria conta sozinho.
4. Em **Authentication > Users > Add user**, crie o usuário de cada pessoa (e-mail e senha) e marque como confirmado.
5. Pegue o endereço e a chave: o caminho mais rápido é o botão **Connect**, no topo do painel do projeto. Também dá para abrir **Settings > API Keys**, onde ficam todas as chaves. Você precisa de dois valores:
   - **Project URL** — algo como `https://abcdefgh.supabase.co`
   - a chave pública — nos projetos novos chama **publishable key** e começa com `sb_publishable_`; nos projetos antigos chama **anon public** e é um texto longo começando com `eyJ`. Qualquer uma das duas funciona.

> Não use a chave **secret** / **service_role** aqui. Ela ignora as regras de acesso.

## 2. Configurar o app
Abra `config.js` num editor de texto e preencha:

```js
window.APP_CONFIG = { supabaseUrl: "https://SEU-PROJETO.supabase.co", supabaseKey: "SUA-CHAVE-PUBLICA" };
```

Essa chave pode ficar no código: quem protege os dados são as regras do `supabase.sql`, que só liberam quem está logado.

## 3. Publicar no Vercel
**Jeito rápido (sem Git):** acesse `vercel.com/drop` e arraste esta pasta (ou o .zip) para a página. Escolha o nome do projeto e clique em Deploy. Não precisa de comando de build.
Atenção: cada arrastada cria um projeto novo. Serve bem para o primeiro teste.

**Jeito para manter atualizado:** suba esta pasta para um repositório no GitHub e, em vercel.com, use **Add New > Project > Import**. Em "Framework Preset" deixe **Other**. Depois, cada vez que você atualizar o arquivo no GitHub, o site se atualiza sozinho e o endereço continua o mesmo.

## 4. Levar os dados que já estão no claude.ai
1. Na versão do claude.ai, role até o rodapé e clique em **Copiar backup (JSON)**. Cole num arquivo de texto.
2. Na versão do Vercel, entre com seu login, clique em **Importar backup** no rodapé e cole o texto.

## Observações
- Sem preencher o `config.js`, o app usa o armazenamento do próprio navegador (cada pessoa vê só o que digitou no próprio aparelho).
- O app atualiza a lista a cada 20 segundos. Se duas pessoas editarem o mesmo orçamento ao mesmo tempo, vale o último salvamento.
- Para dar acesso a mais alguém, basta criar o usuário em **Authentication > Users**. Não precisa mexer no app.
