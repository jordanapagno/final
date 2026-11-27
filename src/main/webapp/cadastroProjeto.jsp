<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp" />

<div class="container">
    <h1>Apresente seu projeto</h1>

    <p>
        Compartilhe sua iniciativa com a comunidade.
        Preencha as informações abaixo para registrar
        seu projeto no portal.
    </p>

    <% if (session.getAttribute("successMessage") != null) { %>
        <div class="alert alert-success">
            <%= session.getAttribute("successMessage") %>
            <% session.removeAttribute("successMessage"); %>
        </div>
    <% } %>

    <% if (session.getAttribute("errorMessage") != null) { %>
        <div class="alert alert-danger">
            <%= session.getAttribute("errorMessage") %>
            <% session.removeAttribute("errorMessage"); %>
        </div>
    <% } %>

    <form action="cadastroProjeto" method="post">

        <div class="mb-3">
            <label class="form-label" for="titulo">Nome do projeto</label>
            <input type="text" class="form-control" id="titulo" name="titulo">
        </div>

        <div class="mb-3">
            <label class="form-label" for="descricao">Descrição do projeto</label>
            <textarea class="form-control" id="descricao" name="descricao" rows="3"></textarea>
        </div>

        <div class="mb-3">
            <label class="form-label" for="link">Link do projeto</label>
            <input class="form-control" id="link" name="link">
        </div>

        <div class="mb-3">
            <label class="form-label" for="tecnologias">Tecnologias utilizadas</label>
            <input class="form-control" id="tecnologias" name="tecnologias">
        </div>

        <div class="mb-3">
            <label class="form-label" for="data">Data de criação</label>
            <input class="form-control" id="data" name="data">
        </div>

        <button type="submit" class="btn btn-primary">
            Cadastrar projeto
        </button>

    </form>
</div>

<jsp:include page="footer.jsp" />