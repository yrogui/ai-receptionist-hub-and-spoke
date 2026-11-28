-- Base vectorielle du Hub IA (Supabase / PostgreSQL + pgvector)
-- Table et fonction attendues par les nœuds « Supabase Vector Store » de n8n.
-- Noms par défaut des nœuds n8n (documents / match_documents). En multi-clients,
-- dupliquer table et fonction avec un suffixe par client pour isoler les corpus.

create extension if not exists vector;

create table if not exists documents (
  id        bigserial primary key,
  content   text,
  metadata  jsonb,
  embedding vector(1536)          -- text-embedding-3-small
);

create index if not exists documents_embedding_idx
  on documents using ivfflat (embedding vector_cosine_ops) with (lists = 100);

create index if not exists documents_metadata_idx
  on documents using gin (metadata);

create or replace function match_documents (
  query_embedding vector(1536),
  match_count     int   default null,
  filter          jsonb default '{}'
) returns table (id bigint, content text, metadata jsonb, similarity float)
language plpgsql as $$
#variable_conflict use_column
begin
  return query
  select id, content, metadata,
         1 - (documents.embedding <=> query_embedding) as similarity
  from documents
  where metadata @> filter
  order by documents.embedding <=> query_embedding
  limit match_count;
end;
$$;
