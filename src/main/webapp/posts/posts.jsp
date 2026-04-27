<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Lista de Posts</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
</head>
<body class="container mt-4">

    <h1>Posts</h1>

    <a href="${pageContext.request.contextPath}/posts/form_posts" class="btn btn-primary mb-3">
        Novo Post
    </a>

    <table class="table table-striped">
        <thead>
            <tr>
                <th>ID</th>
                <th>Conteúdo</th>
                <th>Data</th>
                <th>Usuário</th>
                <th>Ações</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="post" items="${posts}">
                <tr>
                    <td>${post.id}</td>
                    <td>${post.content}</td>
                    <td>${post.postDate}</td>
                    <td>${post.user.name}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/posts/update?postId=${post.id}" class="btn btn-sm btn-warning">Editar</a>
                        <a href="${pageContext.request.contextPath}/posts/delete?postId=${post.id}" class="btn btn-sm btn-danger">Excluir</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

</body>
</html>
