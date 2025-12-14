# n8n UX Chat Agent (OpenAI + Supabase)

Single-workflow **n8n Cloud** project: a chat-based UX agent powered by **OpenAI** that:
- queries a **Supabase Postgres** database of historical UX issues (tool)
- runs a rule-based **heuristic scoring** tool
- responds in chat with structured UX recommendations + A/B tests

## What you submit
- `workflows/ux_chat_agent_single_workflow.json` (import to n8n)
- `supabase/schema.sql` + `supabase/seed.sql` (DB setup)

---

## 1) Supabase setup (free)

1. Create a Supabase project (Free).
2. In **SQL Editor**, run:
   - `supabase/schema.sql`
   - `supabase/seed.sql`

You now have a table `ux_issues` with demo data.

---

## 2) n8n Cloud setup

### 2.1 Create Postgres credentials
In n8n: **Credentials → New → Postgres**

Use the values from: Supabase → **Project Settings → Database**
- Host: `db.<project-ref>.supabase.co`
- Database: `postgres`
- User: `postgres`
- Password: your DB password
- Port: `5432`
- SSL: enabled

### 2.2 Create OpenAI credentials
In n8n: **Credentials → New → OpenAI**
- paste your API key

---

## 3) Import the workflow

In n8n: **Workflows → Import from File**
- import `workflows/ux_chat_agent_single_workflow.json`

After import:
- open **OpenAI Chat Model** node and select your OpenAI credentials
- open **Postgres (AI Tool)** node and select your Postgres credentials
- Save

---

## 4) Test (chat)

Open the workflow and start the **Chat**.
Example prompt:

> Users drop off in checkout at delivery step. They don’t see shipping price and nothing happens after clicking continue. What should we change and how do we A/B test it?

Expected output:
- diagnosis + prioritized fixes
- heuristic scoring summary
- similar issues from database
- A/B test plan with metrics
