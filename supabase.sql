CREATE TABLE IF NOT EXISTS public.tarefa (
 idTarefa INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
 nomeTarefa VARCHAR(30) NOT NULL,
 descricao VARCHAR(100),
 categoria VARCHAR(30) NOT NULL,
 dataPrazo DATE NOT NULL,
 prioridade VARCHAR(5) NOT NULL CHECK (prioridade IN ('ALTA','MEDIA','BAIXA')),
 status VARCHAR(15) NOT NULL DEFAULT 'Pendente' CHECK (status IN ('Pendente','Concluída','Não realizada'))
);
ALTER TABLE public.tarefa ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.tarefa FROM anon, authenticated;
