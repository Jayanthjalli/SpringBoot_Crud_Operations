<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${pageTitle}</title>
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
</style>
</head>
<body>
	<nav class="navbar navbar-dark">
		<div class="container">
			<a class="navbar-brand fw-bold text-decoration-none"
				href="${pageContext.request.contextPath}/doctors">DoctorApp ·
				Management</a>
		</div>
	</nav>
	<main class="container py-5" style="max-width: 760px">
		<a href="${pageContext.request.contextPath}/doctors"
			class="text-decoration-none">← Back to doctors</a>
		<div class="card p-4 p-md-5 mt-3">
			<h2 class="fw-bold mb-1">${pageTitle}</h2>
			<p class="text-secondary mb-4">Enter the doctor details below.</p>
			<form method="post"
				action="${pageContext.request.contextPath}/doctors/${doctor.id == 0 ? 'save' : 'update'}">
				<input type="hidden" name="id" value="${doctor.id}">
				<div class="row g-3">
					<div class="col-md-6">
						<label class="form-label">Doctor Name</label><input
							class="form-control" name="name" value="${doctor.name}" required
							maxlength="100">
					</div>
					<div class="col-md-6">
						<label class="form-label">Specialist</label><input
							class="form-control" name="specialist"
							value="${doctor.specialist}" required maxlength="100">
					</div>
					<div class="col-md-12">
						<label class="form-label">Email</label><input class="form-control"
							type="email" name="email" value="${doctor.email}" required
							maxlength="150">
					</div>
					<div class="col-md-6">
						<label class="form-label">City</label><input class="form-control"
							name="city" value="${doctor.city}" required maxlength="100">
					</div>
					<div class="col-md-6">
						<label class="form-label">Country</label><input
							class="form-control" name="country" value="${doctor.country}"
							required maxlength="100">
					</div>
				</div>
				<div class="d-flex gap-2 mt-4">
					<button class="btn btn-primary px-4" type="submit">Save</button>
					<a class="btn btn-light"
						href="${pageContext.request.contextPath}/doctors">Cancel</a>
				</div>
			</form>
		</div>
	</main>
</body>
</html>
