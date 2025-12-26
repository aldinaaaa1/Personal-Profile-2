import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/profileServlet")
public class profileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String studentId = request.getParameter("studentId");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String selfIntro = request.getParameter("selfIntro");

        ProfileBean profile = new ProfileBean();
        profile.setName(name);
        profile.setStudentId(studentId);
        profile.setProgram(program);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setSelfIntro(selfIntro);

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
Connection conn = DriverManager.getConnection(
    "jdbc:derby://localhost:1527/student_profiles",
    "app",
    "app"
);


            String sql = "INSERT INTO profile (name, student_id, program, email, hobbies, self_intro) "
                       + "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, profile.getName());
            ps.setString(2, profile.getStudentId());
            ps.setString(3, profile.getProgram());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getSelfIntro());

            ps.executeUpdate();

            request.setAttribute("name", profile.getName());
            request.setAttribute("studentId", profile.getStudentId());
            request.setAttribute("program", profile.getProgram());
            request.setAttribute("email", profile.getEmail());
            request.setAttribute("hobbies", profile.getHobbies());
            request.setAttribute("selfIntro", profile.getSelfIntro());

            request.getRequestDispatcher("profile.jsp").forward(request, response);

            ps.close();
            conn.close();

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
