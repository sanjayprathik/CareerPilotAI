
package servlet;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.List;
import java.util.UUID;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import dao.UserDAO;
import model.User;

@MultipartConfig(
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 6 * 1024 * 1024
)
public class UploadResumeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                session.getAttribute("loggedInUser") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        Part filePart = request.getPart("resume");

        if (filePart == null || filePart.getSize() == 0) {
            request.setAttribute("error", "Please select a PDF file.");
            request.getRequestDispatcher("resume.jsp")
                    .forward(request, response);
            return;
        }

        String originalName = filePart.getSubmittedFileName();

        if (originalName == null ||
                !originalName.toLowerCase().endsWith(".pdf")) {

            request.setAttribute("error", "Only PDF files are allowed.");
            request.getRequestDispatcher("resume.jsp")
                    .forward(request, response);
            return;
        }

        
        byte[] header = new byte[5];

        try (InputStream input = filePart.getInputStream()) {

            int bytesRead = input.read(header);

            if (bytesRead != 5 ||
                    !new String(header, "US-ASCII").equals("%PDF-")) {

                request.setAttribute("error", "Invalid PDF file.");
                request.getRequestDispatcher("resume.jsp")
                        .forward(request, response);
                return;
            }
        }

        
        String resumeName = UUID.randomUUID().toString() + ".pdf";

        String uploadPath = getServletContext().getRealPath("/uploads");

        File uploadDir = new File(uploadPath);

        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String filepath = uploadPath + File.separator + resumeName;

        filePart.write(filepath);

        try {

            
            String resumeText =
                    util.ResumeTextExtractor.extractText(filepath);

            
            List<String> extractedSkills =
                    util.SkillExtractor.extractSkills(resumeText);

            String skills = String.join(", ", extractedSkills);

            UserDAO dao = new UserDAO();

            boolean skillStatus =
                    dao.updateSkills(user.getId(), skills);

            boolean resumeStatus =
                    dao.UpdateResume(user.getId(), resumeName);

            System.out.println("EXTRACTED SKILLS: " + skills);
            System.out.println("SKILLS UPDATED: " + skillStatus);

            if (skillStatus && resumeStatus) {

                user.setResume(resumeName);
                user.setSkills(skills);

                request.setAttribute(
                        "message", "Resume Uploaded Successfully!");

            } else {

                new File(filepath).delete();

                request.setAttribute(
                        "error", "Resume upload failed. Please try again.");
            }

        } catch (Exception e) {

            e.printStackTrace();

            new File(filepath).delete();

            request.setAttribute(
                    "error", "Unable to process this PDF file.");
        }

        request.getRequestDispatcher("resume.jsp")
                .forward(request, response);
    }
}
