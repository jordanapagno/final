<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>

<jsp:include page="header.jsp" />

<div class="container">
    <h1>Publicações</h1>

    <p>
        Confira os conteúdos compartilhados pelos usuários.
        Aqui você encontra notícias, artigos, informações e
        diferentes assuntos que contribuem para a troca
        de conhecimentos.
    </p>

    <% List<Postagem> postagens = (List<Postagem>) request.getAttribute("postagens"); %>

    <% if (postagens == null || postagens.isEmpty()) { %>

        <div class="alert alert-info">
            Ainda não há publicações disponíveis.
            Volte em breve para conferir as novidades!
        </div>

    <% } %>

    <% if (postagens != null) { for (Postagem postagem : postagens) { %>

        <article class="border rounded p-3 mb-4">

            <h2><%= postagem.getTitulo() %></h2>

            <% if (postagem.getImagem() != null) { %>
                <img class="img-fluid mb-3"
                     src="<%= postagem.getImagem() %>"
                     alt="Imagem da publicação">
            <% } %>

            <p><%= postagem.getConteudo() %></p>

            <small>
                Publicado por
                <strong><%= postagem.getAutorNome() %></strong>
                em
                <%= new SimpleDateFormat("dd/MM/yyyy HH:mm").format(postagem.getDataPublicacao()) %>
            </small>

        </article>

    <% } } %>
</div>

<jsp:include page="footer.jsp" />