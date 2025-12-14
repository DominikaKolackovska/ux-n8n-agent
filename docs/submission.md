# Submission

## Platform
n8n Cloud

## LLM
OpenAI (gpt-4o-mini)

## Database
Supabase (Postgres) – free tier

## Deliverables
- workflows/ux_chat_agent_workflow.json
- supabase/schema.sql
- supabase/seed.sql

## How it works
Chat Trigger → Tools Agent (OpenAI) → Tools:
1) Postgres DB search (historical UX issues)
2) Code tool (heuristic scoring)
→ Respond to Chat (structured UX answer + A/B tests)
