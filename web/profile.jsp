<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<%
    String fullName = (String) request.getAttribute("fullName");
    String studentId = (String) request.getAttribute("studentId");
    String program = (String) request.getAttribute("program");
    String email = (String) request.getAttribute("email");
    String hobbies = (String) request.getAttribute("hobbies");
    String selfIntro = (String) request.getAttribute("selfIntro");
    String nickName = (String) request.getAttribute("nickName");
    String age = (String) request.getAttribute("age");
    String photoData = (String) request.getAttribute("photoData");

    if (fullName == null || fullName.trim().isEmpty()) fullName = "—";
    if (studentId == null || studentId.trim().isEmpty()) studentId = "—";
    if (program == null || program.trim().isEmpty()) program = "—";
    if (email == null || email.trim().isEmpty()) email = "—";
    if (hobbies == null || hobbies.trim().isEmpty()) hobbies = "—";
    if (selfIntro == null || selfIntro.trim().isEmpty()) selfIntro = "No self-introduction provided.";
    if (nickName == null || nickName.trim().isEmpty()) nickName = "—";
    if (age == null || age.trim().isEmpty()) age = "—";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Profile Preview</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="profile-wrapper">

    <h1>Profile Preview</h1>

    <div class="profile-box">

        <!-- Left: Photo -->
        <div class="profile-photo">
            <% if (photoData != null) { %>
                <img src="<%= photoData %>" alt="Profile Photo">
            <% } else { %>
                <div class="placeholder"></div>
            <% } %>
        </div>

        <!-- Right: Info -->
        <div class="profile-details">
            <p><strong>Student ID:</strong> <%= studentId %></p>
            <p><strong>Full Name:</strong> <%= fullName %></p>
            <p><strong>Nick Name:</strong> <%= nickName %></p>
            <p><strong>Age:</strong> <%= age %></p>
            <p><strong>Programme:</strong> <%= program %></p>
            <p><strong>Email:</strong> <%= email %></p>
            <p><strong>Hobbies:</strong> <%= hobbies %></p>

            <p><strong>ABOUT:</strong><br>
                <span class="about-text"><%= selfIntro %></span>
            </p>
        </div>

    </div>

    <!-- Buttons -->
    <div class="profile-buttons">
        <a href="index.jsp" class="btn-edit">EDIT FORM</a>
        <button onclick="window.print()" class="btn-print">PRINT</button>
    </div>

</div>

</body>
</html>
