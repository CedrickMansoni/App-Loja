CREATE TABLE categoria(
    id SERIAL PRIMARY KEY NOT NULL,
    nome VARCHAR(90) NOT NULL UNIQUE
);

CREATE TABLE produto(
    id SERIAL PRIMARY KEY NOT NULL,
    nome VARCHAR(100) NOT NULL UNIQUE,
    preco DECIMAL NOT NULL,
    id_categoria INTEGER NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id) ON DELETE CASCADE
);


INSERT INTO categoria (nome) VALUES ('Doces');
SELECT * FROM categoria;

INSERT INTO produto (nome, preco, id_categoria) VALUES ('Coca-Cola', 500, 1);
SELECT * FROM produto;