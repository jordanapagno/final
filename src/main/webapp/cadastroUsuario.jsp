<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<div class="container">
    <h1>Crie sua conta</h1>

    <p>
        Cadastre-se para participar do portal, compartilhar
        suas publicações e apresentar seus projetos.
        Preencha os campos abaixo para começar.
    </p>

    <c:if test="${not empty erro}">
        <div class="alert alert-danger">
            <c:out value="${erro}" />
        </div>
    </c:if>

    <form action="cadastroUsuario" method="post">

        <div class="mb-3">
            <label class="form-label" for="nome">Nome completo</label>
            <input class="form-control"
                   type="text"
                   id="nome"
                   name="nome"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label" for="email">E-mail</label>
            <input class="form-control"
                   type="email"
                   id="email"
                   name="email"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label" for="senha">Crie uma senha</label>
            <input class="form-control"
                   type="password"
                   id="senha"
                   name="senha"
                   minlength="6"
                   required>
        </div>

        <button class="btn btn-primary" type="submit">
            Finalizar cadastro
        </button>

        <a class="btn btn-secondary" href="login">
            Já tenho uma conta
        </a>

    </form>
</div>

<jsp:include page="footer.jsp" />