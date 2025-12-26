<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Details</title>
    <link rel="stylesheet" type="text/css" href="resources/css/style.css">

</head>
<body class="bg">


<div class="card-profile">
    <h1 class="title-main">Profile Details</h1>

    <div class="profile-frame">

        <p><strong>Name:</strong> ${name}</p>
        <p><strong>Student ID:</strong> ${studentId}</p>
        <p><strong>Program:</strong> ${program}</p>
        <p><strong>Email:</strong> ${email}</p>
        <p><strong>Hobbies:</strong> ${hobbies}</p>
        <p><strong>Self Introduction:</strong></p>
        <div class="info-text">${selfIntro}</div>

        <a href="index.html" class="btn-main">← Back to Home</a>

    </div>
</div>

</body>
</html>
