USE Biblioteca_US



CREATE PROCEDURE Inserir_Livros(
                  @titulo VARCHAR (100), 
                  @autor VARCHAR (100), 
				  @ano_publicado INT, 
                  @genero VARCHAR (50),
				  @disponivel INT
)

AS
BEGIN
	
	SET NOCOUNT ON;

	       INSERT INTO tb_Livros (titulo, autor, ano_publicado, genero,disponivel)
		   VALUES 
		   ( @titulo , @autor , @ano_publicado, 
            @genero ,@disponivel)


SELECT *FROM tb_livros
END;
GO
 

EXEC Inserir_livros 'O Senhor dos Anéis vol 2', 'J.R.R. Tolkien', 1954, 'Fantasia', 1




----------INSERIR CLIENTE---------

CREATE PROCEDURE Inserir_clientes (
                  @nome VARCHAR (100), 
                  @telefone VARCHAR (20), 
				  @email VARCHAR (20)
)       

AS
BEGIN
	
	SET NOCOUNT ON;

	       INSERT INTO tb_cliente(  nome, telefone, email)
		   VALUES 
		   (@nome,@telefone, @email
)


SELECT *FROM tb_cliente

END;
GO

EXEC Inserir_clientes 'Maria de Rosario','11875985979' ,'Maria9991@gmail.com' 



----------INSERIR EMPRESTIMOS-----


ALTER PROCEDURE Emprestimo_USP
        @nome VARCHAR(100),
		@titulo VARCHAR (100),
		@id_data_emprestimo DATE

AS 
BEGIN TRAN;

DECLARE @id_cliente INT = ( SELECT id_cliente FROM tb_cliente WHERE nome = @nome);
DECLARE @id_livro INT = (SELECT id_livro FROM tb_livros WHERE titulo = @titulo);
DECLARE @EstoqueAtual INT;


SET @EstoqueAtual = (SELECT disponivel FROM tb_livros WHERE Id_livro = @id_livro);


IF @EstoqueAtual > 0
BEGIN

    INSERT INTO tb_emprestimos (id_livro, id_cliente, data_emprestimo)
    VALUES (@id_livro, @id_cliente, @id_data_emprestimo);


    UPDATE tb_livros
    SET disponivel = disponivel- 1
    WHERE id_livro = @id_livro;

    COMMIT;
    PRINT 'Empréstimo realizado com sucesso!';

	SELECT 
     e.id_emprestimo,
     c.nome,
	 l.titulo,
	 e.data_emprestimo,
     e.data_devolucao
FROM tb_emprestimos e
LEFT JOIN tb_cliente c ON e.id_cliente = c.id_cliente
LEFT JOIN tb_Livros l ON e.id_livro = l.id_livro


END
ELSE
BEGIN
    ROLLBACK ;
    PRINT 'Nenhum exemplar disponível. Operação cancelada.';
END;

EXEC  Emprestimo_USP 
      @nome = 'Maria de Rosario',
	  @titulo ='O Senhor dos Anéis vol 2',
	  @id_data_emprestimo = '2025-11-13';

SELECT * FROM tb_emprestimos

------SELECT-----

SELECT * FROM tb_Livros
SELECT *  FROM  tb_cliente
SELECT * FROM tb_emprestimos
SELECT * FROM  tb_devolucao


-----------------DEVOLUCAO---------


CREATE PROCEDURE Devolucao_USP
    @id_emprestimo INT,
	@data_devolucao DATE = NULL

AS
BEGIN
    SET NOCOUNT ON;
    BEGIN; 

   
DECLARE @id_livro INT = (SELECT id_livro FROM tb_emprestimos WHERE id_emprestimo =  @id_emprestimo);
DECLARE @EstoqueRetorno INT
 
    IF @data_devolucao IS NULL SET @data_devolucao = GETDATE();

    IF EXISTS (SELECT * FROM tb_devolucao WHERE id_emprestimo = @id_emprestimo)
    BEGIN
        PRINT ' Devolução já realizada anteriormente!';
        ROLLBACK;
        RETURN;
    END;


    IF @id_livro IS NULL
    BEGIN
        PRINT 'Empréstimo não encontrado!';
        ROLLBACK;
        RETURN;
    END;

 
    SELECT @EstoqueRetorno = disponivel FROM tb_livros WHERE id_livro = @id_livro;

	BEGIN TRAN
		IF @EstoqueRetorno >= 0
	
		BEGIN
			INSERT INTO tb_devolucao (data_devolucao, id_emprestimo)
			VALUES (@data_devolucao, @id_emprestimo);

			UPDATE tb_livros
			SET disponivel = disponivel + 1
			WHERE id_livro = @id_livro;

			UPDATE tb_emprestimos SET data_devolucao =  @data_devolucao
			WHERE id_emprestimo = @id_emprestimo

			COMMIT;
			PRINT 'Devolução realizada com sucesso!';
		END;
		ELSE
		BEGIN
			PRINT 'ERRO';
			ROLLBACK;
		END;
	END;
END;


EXEC Devolucao_USP  6
                  @id_emprestimo = 4,
	              @data_devolucao = NULL


--------------DELETAR-------------

ALTER PROCEDURE DELETAR
(
   @id_livro INT
   )

AS 
BEGIN 
     SET NOCOUNT ON 
     DELETE FROM tb_Livros WHERE id_livro = @id_livro

END

   EXEC DELETAR 1


