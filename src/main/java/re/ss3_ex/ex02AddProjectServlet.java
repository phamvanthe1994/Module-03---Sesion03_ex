package re.ss3_ex;

import model.Project;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "ex02AddProjectServlet", value = "/ex02AddProjectServlet")
public class ex02AddProjectServlet extends HttpServlet {
    public static List<Project> projectList = new ArrayList<>();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String image = request.getParameter("image");

        int newId = projectList.size() + 1;
        Project project = new Project(newId, name, description, image);
        projectList.add(project);

        response.sendRedirect("ex01Servlet");

    }
}