package re.ss3_ex;

import model.Project;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ex04EditProjectServlet", value = "/ex04EditProjectServlet")
public class ex04EditProjectServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String image = request.getParameter("image");
        List<Project> projectList = ex02AddProjectServlet.projectList;

        for (Project p : projectList) {
            if (p.getId() == id) {
                p.setName(name);
                p.setDescription(description);
                p.setImage(image);
                break;
            }
        }
        response.sendRedirect("ex01Servlet");

    }


}