<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp" />

<div class="container">
    <h1>Compartilhe uma publicação</h1>

    <p>
        Compartilhe informações, ideias e conhecimentos com
        os visitantes do portal. Escreva um título, desenvolva
        seu conteúdo e, se desejar, adicione uma imagem.
    </p>

    <form action="novaPostagem" method="post" enctype="multipart/form-data">

        <div class="mb-3">
            <label class="form-label" for="titulo">Título da publicação</label>
            <input class="form-control" type="text"
                   id="titulo" name="titulo" maxlength="180" required>
        </div>

        <div class="mb-3">
            <label class="form-label" for="conteudo">Conteúdo</label>
            <textarea class="form-control" id="conteudo"
                      name="conteudo" rows="8" required></textarea>
        </div>

        <div class="mb-3">
            <label class="form-label" for="imagem">Adicionar imagem (opcional)</label>
            <input class="form-control" type="file"
                   id="imagem" name="imagem"
                   accept=".jpg,.jpeg,.png,.gif">
        </div>

        <button class="btn btn-primary" type="submit">
            Publicar conteúdo
        </button>

        <a class="btn btn-secondary" href="minhasPostagens">
            Cancelar
        </a>

    </form>
</div>

<jsp:include page="footer.jsp" />