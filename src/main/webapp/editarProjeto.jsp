<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp" />

<div class="container">
    <h1>Editar projeto</h1>

    <p>
        Atualize os dados do projeto cadastrado.
        Mantenha as informações claras e completas para
        que outras pessoas possam conhecer sua iniciativa.
    </p>

    <form action="editarProjeto" method="post">

        <input type="hidden" id="id" name="id"
               value="<%= request.getAttribute("id") %>">

        <div class="mb-3">
            <label class="form-label" for="titulo">Nome do projeto</label>
            <input type="text" class="form-control"
                   id="titulo" name="titulo"
                   value="<% out.print(request.getAttribute("titulo")); %>">
        </div>

        <div class="mb-3">
            <label class="form-label" for="descricao">Descrição do projeto</label>
            <textarea class="form-control" id="descricao"
                      name="descricao" rows="3"><% out.print(request.getAttribute("descricao")); %></textarea>
        </div>

        <div class="mb-3">
            <label class="form-label" for="link">Link do projeto</label>
            <input class="form-control" id="link" name="link"
                   value="<% out.print(request.getAttribute("link")); %>">
        </div>

        <div class="mb-3">
            <label class="form-label" for="tecnologias">Tecnologias utilizadas</label>
            <input class="form-control" id="tecnologias" name="tecnologias"
                   value="<% out.print(request.getAttribute("tecnologias")); %>">
        </div>

        <div class="mb-3">
            <label class="form-label" for="data">Data de criação</label>
            <input class="form-control" id="data" name="data"
                   value="<% out.print(request.getAttribute("data_criacao")); %>">
        </div>

        <button type="submit" class="btn btn-primary">
            Salvar alterações
        </button>

    </form>
</div>

<jsp:include page="footer.jsp" />