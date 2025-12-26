<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Profile</title>
    <link rel="stylesheet" href="resources/css/style.css">
</head>
<body class="bg">

<div class="card-profile">
    <h1 class="title-form">Your Profile</h1>

    <div class="profile-frame">
        <p><strong>Name:</strong> ${name}</p>
        <p><strong>Student ID:</strong> ${studentId}</p>
        <p><strong>Program:</strong> ${program}</p>
        <p><strong>Email:</strong> ${email}</p>
        <p><strong>Hobbies:</strong> ${hobbies}</p>
        <p><strong>About Me:</strong></p>

        <div class="about-box">
            <pre>${selfIntro}</pre>
        </div>
    </div>

    <div class="btn-row">
        <a href="index.html" class="btn-third">Back to Home</a>
        <a href="form.html" class="btn-main">Edit Profile</a>
    </div>
</div>

<footer>© 2025 UiTM Student Profile</footer>

</body>
</html>
