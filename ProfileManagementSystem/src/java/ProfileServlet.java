package servlet;

import bean.ProfileBean;
import util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

   
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.getWriter().println("Servlet is running");

        String studentID = request.getParameter("studentID");
        String name = request.getParameter("name");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        ProfileBean profile = new ProfileBean();

        profile.setStudentID(studentID);
        profile.setName(name);
        profile.setProgramme(programme);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setIntroduction(introduction);

        try {

            Connection con = DBConnection.getConnection();
            if(con == null){
                response.getWriter().println("Database connection FAILED");
                return;
            }
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO Profile VALUES(?,?,?,?,?,?)"
            );

            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());

            ps.executeUpdate();

            request.setAttribute("profile", profile);

            request.getRequestDispatcher("profile.jsp")
                    .forward(request, response);

            con.close();

        } catch (Exception e) {
            response.setContentType("text/html");
            response.getWriter().println("<h2>Error:</h2>");
            response.getWriter().println(e.toString());
            e.printStackTrace();
            }   
    }
}