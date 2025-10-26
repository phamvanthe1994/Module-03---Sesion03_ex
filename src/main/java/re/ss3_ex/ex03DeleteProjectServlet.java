package re.ss3_ex;

import model.Project;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ex03DeleteProjectServlet", value = "/ex03DeleteProjectServlet")
public class ex03DeleteProjectServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        // Lấy danh sách dự án
        List<Project> projectList = ex02AddProjectServlet.projectList;

        // Lấy id từ URL
        int id = Integer.parseInt(request.getParameter("id"));

        // Duyệt và xóa
        projectList.removeIf(p -> p.getId() == id);

        response.sendRedirect("ex01Servlet");

    }


}