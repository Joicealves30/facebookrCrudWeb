<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap-icons.css">
    <title>Cadastro de Post</title>
</head>
<body>
<div class="container mt-4">
    <form action="${pageContext.request.contextPath}/posts/save" method="post">
        <h1>
            <c:choose>
                <c:when test="${empty post}">Cadastro de Post</c:when>
                <c:otherwise>Atualização de Post</c:otherwise>
            </c:choose>
        </h1>

        <div class="mb-3">
            <a class="bi bi-card-text" href="${pageContext.request.contextPath}/posts">Posts</a>
        </div>

        <!-- Campo oculto para ID do post (somente na edição) -->
        <c:if test="${not empty post}">
            <input type="hidden" name="post_id" value="${post.id}">
        </c:if>

        <!-- Conteúdo do post -->
        <div class="mb-3">
            <label for="post_content_id" class="form-label">Conteúdo</label>
            <textarea id="post_content_id" name="content" class="form-control" rows="4" placeholder="Escreva seu post aqui...">
                <c:out value="${post.content}" />
            </textarea>
        </div>

        <!-- Seleção de usuário -->
        <div class="mb-3">
            <label for="userId" class="form-label">Usuário</label>
            <select class="form-select" id="userId" name="userId" required>
                <option value="">Selecione um usuário</option>
                <c:forEach var="u" items="${usuarios}">
                    <option value="${u.id}"
                        <c:if test="${not empty post && post.user.id == u.id}">selected</c:if>>
                        ${u.name}
                    </option>
                </c:forEach>
            </select>
        </div>

        <!-- Botões -->
        <button type="submit" class="btn btn-primary">
            <c:choose>
                <c:when test="${empty post}">Cadastrar</c:when>
                <c:otherwise>Atualizar</c:otherwise>
            </c:choose>
        </button>
        <a href="${pageContext.request.contextPath}/posts" class="btn btn-secondary">Cancelar</a>
    </form>
</div>
</body>
</html>
