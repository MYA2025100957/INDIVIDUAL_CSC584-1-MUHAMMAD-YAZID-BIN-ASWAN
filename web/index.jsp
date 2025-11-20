<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.Map" %>

<%
    String nameVal  = (String) request.getAttribute("fullName");
    String matricVal = (String) request.getAttribute("studentId");
    String progVal  = (String) request.getAttribute("program");
    String emailVal = (String) request.getAttribute("email");
    String hobbyVal = (String) request.getAttribute("hobbies");
    String introVal = (String) request.getAttribute("selfIntro");
    String nickVal = (String) request.getAttribute("nickName");
    String ageVal = (String) request.getAttribute("age");

    Map<String, String> formErr = (Map<String,String>) request.getAttribute("errors");

    if (nameVal == null) nameVal = "";
    if (matricVal == null) matricVal = "";
    if (progVal == null) progVal = "";
    if (emailVal == null) emailVal = "";
    if (hobbyVal == null) hobbyVal = "";
    if (introVal == null) introVal = "";
    if (nickVal == null) nickVal = "";
    if (ageVal == null) ageVal = "";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Profile Form</title>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="wrapper">

    <header class="top-header">
        <h1>Student Profile Form</h1>
        <p>Please fill in all required fields below.</p>
    </header>

    <main>
        <form action="${pageContext.request.contextPath}/submitProfile"
              method="post"
              enctype="multipart/form-data"
              id="profileForm"
              novalidate>

            <div class="form-shell">

                <div class="two-col">
                    <div class="field-block">
                        <label for="nameField">Full Name *</label>
                        <input type="text" id="nameField" name="fullName"
                               value="<%= nameVal %>" required maxlength="100">
                    </div>

                    <div class="field-block">
                        <label for="matricField">Student ID *</label>
                        <input type="text" id="matricField" name="studentId"
                               value="<%= matricVal %>" required pattern="^2025[0-9]{4,6}$">
                    </div>
                </div>

                <div class="two-col">
                    <div class="field-block">
                        <label for="nickField">Nick Name</label>
                        <input type="text" id="nickField" name="nickName"
                               value="<%= nickVal %>">
                    </div>

                    <div class="field-block">
                        <label for="ageField">Age</label>
                        <input type="text" id="ageField" name="age"
                               accept=""value="<%= ageVal %>" maxlength="3">
                    </div>
                </div>

                <div class="field-block">
                    <label for="progField">Programme *</label>
                    <input type="text" id="progField" name="program"
                           value="<%= progVal %>" required maxlength="100">
                </div>

                <div class="field-block">
                    <label for="emailField">Email *</label>
                    <input type="email" id="emailField" name="email"
                           value="<%= emailVal %>" required>
                </div>

                <div class="field-block">
                    <label for="hobbyField">Hobbies</label>
                    <input type="text" id="hobbyField" name="hobbies"
                           placeholder="e.g. drawing, hiking"
                           value="<%= hobbyVal %>">
                </div>

                <div class="photo-row">
                    <div class="photo-preview"></div>

                    <div class="field-block">
                        <label for="photoField">Upload Photo</label>
                        <input type="file" id="photoField" name="photo" accept="image/*">
                    </div>
                </div>

                <div class="intro-block">
                    <label for="introField">Self Introduction (max 250 words)</label>
                    <textarea id="introField" name="selfIntro"
                              rows="6" maxlength="4000"><%= introVal %></textarea>
                    <small class="counter">Words: <span id="wc">0</span> / 250</small>
                </div>

            </div>

            <% if (formErr != null && !formErr.isEmpty()) { %>
                <div class="error-box">
                    <% for (Map.Entry<String,String> msg : formErr.entrySet()) { %>
                        <div class="err-msg"><%= msg.getValue() %></div>
                    <% } %>
                </div>
            <% } %>

            <div class="form-actions">
                <button type="submit" class="btn-submit">Send</button>
                <button type="reset" class="btn-reset" id="resetBtn">Clear</button>
            </div>

        </form>
    </main>

    <footer>
        <small>CSC584 – Individual Task</small>
    </footer>
</div>

<script>
    const introBox = document.getElementById("introField");
    const wcLabel = document.getElementById("wc");
    const MAX = 250;

    function countWords(text) {
        return text.trim().split(/\s+/).filter(x => x.length > 0).length;
    }

    function updateCount() {
        const total = countWords(introBox.value);
        wcLabel.textContent = total;
        wcLabel.style.color = total > MAX ? "red" : "";
    }

    introBox.addEventListener("input", updateCount);
    document.addEventListener("DOMContentLoaded", updateCount);

    document.getElementById("profileForm").addEventListener("submit", (e) => {
        if (countWords(introBox.value) > MAX) {
            alert("Your introduction exceeds 250 words.");
            e.preventDefault();
        }
    });

    document.getElementById("resetBtn").addEventListener("click", () =>
        setTimeout(updateCount, 20)
    );
</script>

</body>
</html>
