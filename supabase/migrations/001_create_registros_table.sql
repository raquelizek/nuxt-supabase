CREATE TABLE IF NOT EXISTS registros (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL,
  telefone VARCHAR(50) NOT NULL,
  descricao TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

ALTER TABLE registros ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Permitir inserção e leitura pública" ON registros
  FOR ALL
  USING (true)
  WITH CHECK (true);

