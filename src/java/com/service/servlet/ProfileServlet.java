package com.example.servlet;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/submitProfile")
@MultipartConfig(maxFileSize = 2 * 1024 * 1024)
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String STUDENT_ID_REGEX = "^2025\\d{4,6}$";
    private static final int INTRO_WORD_LIMIT = 250;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding(StandardCharsets.UTF_8.name());

        Map<String, String> errors = new HashMap<>();

        String fullName = safeTrim(request.getParameter("fullName"));
        String studentId = safeTrim(request.getParameter("studentId"));
        String program = safeTrim(request.getParameter("program"));
        String email = safeTrim(request.getParameter("email"));
        String hobbies = safeTrim(request.getParameter("hobbies"));
        String selfIntro = safeTrim(request.getParameter("selfIntro"));

        String nickName = safeTrim(request.getParameter("nickName"));
        String age = safeTrim(request.getParameter("age"));

        if (fullName.isEmpty()) {
            errors.put("fullName", "Full name is required.");
        }

        if (studentId.isEmpty()) {
            errors.put("studentId", "Student ID is required.");
        } else if (!studentId.matches(STUDENT_ID_REGEX)) {
            errors.put("studentId", "Student ID must start with 2025 followed by 4–6 digits.");
        }

        if (program.isEmpty()) {
            errors.put("program", "Program is required.");
        }

        if (email.isEmpty()) {
            errors.put("email", "Email is required.");
        } else if (!email.matches("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {
            errors.put("email", "Invalid email format.");
        }

        if (!age.isEmpty()) {
            try {
                int a = Integer.parseInt(age);
                if (a < 1 || a > 99) {
                    errors.put("age", "Age must be between 1–99.");
                }
            } catch (NumberFormatException e) {
                errors.put("age", "Age must be a number.");
            }
        }

        int wordCount = countWords(selfIntro);
        if (wordCount > INTRO_WORD_LIMIT) {
            errors.put("selfIntro", "Self-introduction exceeds " + INTRO_WORD_LIMIT + " words.");
        }

        Part photoPart = null;
        String photoDataUrl = null;

        try {
            photoPart = request.getPart("photo");
        } catch (IllegalStateException ise) {
            errors.put("photo", "Uploaded file is too large.");
        }

        if (photoPart != null && photoPart.getSize() > 0) {
            String contentType = photoPart.getContentType();
            if (contentType == null || !contentType.startsWith("image/")) {
                errors.put("photo", "File must be an image.");
            } else {
                try (InputStream in = photoPart.getInputStream();
                     ByteArrayOutputStream baos = new ByteArrayOutputStream()) {

                    byte[] buffer = new byte[8192];
                    int r;
                    while ((r = in.read(buffer)) != -1) {
                        baos.write(buffer, 0, r);
                    }

                    String base64 = Base64.getEncoder().encodeToString(baos.toByteArray());
                    photoDataUrl = "data:" + contentType + ";base64," + base64;

                } catch (IOException e) {
                    errors.put("photo", "Failed to read uploaded image.");
                }
            }
        }

        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.setAttribute("fullName", fullName);
            request.setAttribute("studentId", studentId);
            request.setAttribute("program", program);
            request.setAttribute("email", email);
            request.setAttribute("hobbies", hobbies);
            request.setAttribute("selfIntro", selfIntro);
            request.setAttribute("nickName", nickName);
            request.setAttribute("age", age);

            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }

        request.setAttribute("fullName", fullName);
        request.setAttribute("studentId", studentId);
        request.setAttribute("program", program);
        request.setAttribute("email", email);
        request.setAttribute("hobbies", hobbies);
        request.setAttribute("selfIntro", selfIntro);
        request.setAttribute("nickName", nickName);
        request.setAttribute("age", age);
        request.setAttribute("photoData", photoDataUrl);

        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }

    private static String safeTrim(String s) {
        return s == null ? "" : s.trim();
    }

    private static int countWords(String t) {
        if (t == null || t.trim().isEmpty()) return 0;
        return t.trim().split("\\s+").length;
    }
}
