package re.ss3_ex;

import model.Project;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ex04ShowProjectServlet", value = "/ex04ShowProjectServlet")
public class ex04ShowProjectServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        List<Project> projectList = ex02AddProjectServlet.projectList;

        Project project = null;
        for (Project p : projectList) {
            if (p.getId() == id) {
                project = p;
                break;
            }
        }
        request.setAttribute("project", project);
        request.getRequestDispatcher("ex04_editProject.jsp").forward(request, response);
    }


}