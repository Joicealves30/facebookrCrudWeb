<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Formulário de Post</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
</head>
<body class="container mt-4">

    <h1>
        <c:choose>
            <c:when test="${not empty post}">Editar Post</c:when>
            <c:otherwise>Novo Post</c:otherwise>
        </c:choose>
    </h1>

    <form action="${pageContext.request.contextPath}/posts/save" method="post">
        <!-- Campo oculto para ID do post (somente na edição) -->
        <c:if test="${not empty post}">
            <input type="hidden" name="post_id" value="${post.id}" />
        </c:if>

        <!-- Conteúdo -->
        <div class="mb-3">
            <label for="content" class="form-label">Conteúdo</label>
            <textarea class="form-control" id="content" name="content" rows="4" required>
                <c:out value="${post.content}" />
            </textarea>
        </div>

        <!-- Usuário -->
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
        <button type="submit" class="btn btn-success">Salvar</button>
        <a href="${pageContext.request.contextPath}/posts" class="btn btn-secondary">Cancelar</a>
    </form>

</body>
</html>
