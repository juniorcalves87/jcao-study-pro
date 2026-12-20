# JCAO STUDY PRO 2.0

Aplicação React + Vite com Supabase Auth, duas formações, disciplinas, unidades de estudo e questões de fixação.

## Executar localmente
```bash
npm install
cp .env.example .env
npm run dev
```
Configure `VITE_SUPABASE_URL` e `VITE_SUPABASE_PUBLISHABLE_KEY`. Nunca coloque `SUPABASE_SECRET_KEY` em variável `VITE_*`.

## Supabase
1. Habilite Email em Authentication > Providers.
2. Configure Site URL e Redirect URLs para produção e `http://localhost:5173/`.
3. Execute `supabase/migrations/202612190001_initial_schema.sql` no SQL Editor.
4. Convide o administrador em Authentication > Users e atribua role `admin` pelo comando comentado na migration.

## Vercel
Build: `npm run build`; Output: `dist`. Configure as duas variáveis `VITE_SUPABASE_*` em Production, Preview e Development.

O progresso das unidades desta versão fica salvo no navegador; a tabela de sincronização na nuvem foi preparada para a próxima evolução. Conteúdo introdutório: valide com a matriz oficial da instituição.
