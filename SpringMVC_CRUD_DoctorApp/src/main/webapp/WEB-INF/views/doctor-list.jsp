<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Doctor Management</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background: #f4f7fb;
	color: #17243a
}

.navbar {
	background: #142b4a
}

.card {
	border: 0;
	border-radius: 16px;
	box-shadow: 0 8px 28px #17243a12
}

.table thead th {
	background: #edf2f8;
	color: #34445c;
	white-space: nowrap
}

.table td {
	vertical-align: middle
}
</style>
</head>
<body>
	<nav class="navbar navbar-dark">
		<div class="container">
			<span class="navbar-brand fw-bold">DoctorApp · Management</span>
		</div>
	</nav>
	<main class="container py-5">
		<div
			class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
			<div>
				<h2 class="fw-bold mb-1">Doctors</h2>
				<p class="text-secondary mb-0">Create, view, update and delete
					doctor records.</p>
			</div>
			<a class="btn btn-primary px-4"
				href="${pageContext.request.contextPath}/doctors/new">+ Add
				Doctor</a>
		</div>
		<c:if test="${not empty message}">
			<div class="alert alert-success">${message}</div>
		</c:if>
		<c:if test="${not empty error}">
			<div class="alert alert-danger">${error}</div>
		</c:if>
		<div class="card p-3 p-md-4">
			<div class="table-responsive">
				<table class="table table-hover align-middle mb-0">
					<thead>
						<tr>
							<th>ID</th>
							<th>Name</th>
							<th>Specialist</th>
							<th>Email</th>
							<th>City</th>
							<th>Country</th>
							<th>Actions</th>
						</tr>
					</thead>
					<tbody>
						<c:forEach var="d" items="${doctors}">
							<tr>
								<td>${d.id}</td>
								<td class="fw-semibold">${d.name}</td>
								<td>${d.specialist}</td>
								<td>${d.email}</td>
								<td>${d.city}</td>
								<td>${d.country}</td>
								<td class="text-nowrap"><a
									class="btn btn-sm btn-outline-primary"
									href="${pageContext.request.contextPath}/doctors/edit/${d.id}">Edit</a>
									<form class="d-inline" method="post"
										action="${pageContext.request.contextPath}/doctors/delete/${d.id}"
										onsubmit="return confirm('Delete this doctor?');">
										<button class="btn btn-sm btn-outline-danger" type="submit">Delete</button>
									</form></td>
							</tr>
						</c:forEach>
						<c:if test="${empty doctors}">
							<tr>
								<td colspan="7" class="text-center text-secondary py-4">No
									doctor records found. Add your first doctor.</td>
							</tr>
						</c:if>
					</tbody>
				</table>
			</div>
		</div>
	</main>
</body>
</html>
