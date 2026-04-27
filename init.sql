    CREATE SEQUENCE TB_AGL_CARRINHO_ID_CARRINHO
        START WITH 1
        NOCACHE 
        ORDER
    ;
    
    CREATE SEQUENCE TB_AGL_CLIENTE_id_cliente_SEQ
        START WITH 1
        NOCACHE 
        ORDER
    ;
    
    CREATE SEQUENCE TB_AGL_PRODUTO_id_produto_SEQ
        START WITH 1
        NOCACHE 
        ORDER
    ;
    
    CREATE TABLE TB_AGL_CARRINHO
    (
        ID_CARRINHO INTEGER  NOT NULL ,
        id_cliente  INTEGER  NOT NULL
    )
        LOGGING
    ;
    
    ALTER TABLE TB_AGL_CARRINHO
        ADD CONSTRAINT TB_AGL_CARRINHO_PK PRIMARY KEY ( ID_CARRINHO ) ;
    
    CREATE TABLE TB_AGL_CLIENTE
    (
        id_cliente       INTEGER  NOT NULL ,
        nome_cliente     VARCHAR2 (50) ,
        estado_cliente   VARCHAR2 (2) ,
        telefone_cliente VARCHAR2 (15) ,
        email_cliente    VARCHAR2 (50) ,
        cliente_ativo    NUMBER (1)
    )
        LOGGING
    ;
    
    ALTER TABLE TB_AGL_CLIENTE
        ADD CONSTRAINT TB_AGL_CLIENTE_PK PRIMARY KEY ( id_cliente ) ;
    
    CREATE TABLE TB_AGL_PRODUTO
    (
        id_produto         INTEGER  NOT NULL ,
        nome_produto       VARCHAR2 (50) ,
        preco_produto      NUMBER (8,2) ,
        quantidade_estoque INTEGER ,
        produto_disponivel NUMBER (1)
    )
        LOGGING
    ;
    
    ALTER TABLE TB_AGL_PRODUTO
        ADD CONSTRAINT TB_AGL_PRODUTO_PK PRIMARY KEY ( id_produto ) ;
    
    CREATE TABLE TB_AGL_PRODUTOS_CARRINHO
    (
        id_produto  INTEGER  NOT NULL ,
        id_carrinho INTEGER  NOT NULL
    )
        LOGGING
    ;
    
    ALTER TABLE TB_AGL_PRODUTOS_CARRINHO
        ADD CONSTRAINT CARRINHO_FK FOREIGN KEY
            (
             id_produto
                )
            REFERENCES TB_AGL_PRODUTO
                (
                 id_produto
                    )
            NOT DEFERRABLE
    ;
    
    ALTER TABLE TB_AGL_PRODUTOS_CARRINHO
        ADD CONSTRAINT PRODUTOS_FK FOREIGN KEY
            (
             id_carrinho
                )
            REFERENCES TB_AGL_CARRINHO
                (
                 ID_CARRINHO
                    )
            NOT DEFERRABLE
    ;
    
    ALTER TABLE TB_AGL_CARRINHO
        ADD CONSTRAINT TB_AGL_CARRINHO_CLIENTE_FK FOREIGN KEY
            (
             id_cliente
                )
            REFERENCES TB_AGL_CLIENTE
                (
                 id_cliente
                    )
            NOT DEFERRABLE
    ;
    
    CREATE OR REPLACE TRIGGER TB_AGL_CARRINHO_ID_CARRINHO 
    BEFORE INSERT ON TB_AGL_CARRINHO 
    FOR EACH ROW 
    WHEN (NEW.ID_CARRINHO IS NULL)
    BEGIN 
        :NEW.ID_CARRINHO := TB_AGL_CARRINHO_ID_CARRINHO.NEXTVAL;
    END;
    /
    
    CREATE OR REPLACE TRIGGER TB_AGL_CLIENTE_id_cliente_TRG 
    BEFORE INSERT ON TB_AGL_CLIENTE 
    FOR EACH ROW 
    WHEN (NEW.id_cliente IS NULL)
    BEGIN 
        :NEW.id_cliente := TB_AGL_CLIENTE_id_cliente_SEQ.NEXTVAL;
    END;
    /
    
    CREATE OR REPLACE TRIGGER TB_AGL_PRODUTO_id_produto_TRG 
    BEFORE INSERT ON TB_AGL_PRODUTO 
    FOR EACH ROW 
    WHEN (NEW.id_produto IS NULL)
    BEGIN 
        :NEW.id_produto := TB_AGL_PRODUTO_id_produto_SEQ.NEXTVAL;
    END;
    /