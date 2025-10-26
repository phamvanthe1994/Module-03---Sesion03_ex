package re.ss3_ex;

import model.Project;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ex01Servlet", value = "/ex01Servlet")
public class ex01Servlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        List<Project> projectList = ex02AddProjectServlet.projectList;
        if (projectList.isEmpty()) {
            projectList.add(new Project(1, "Xây cầu Nhật Tân", "Hoành Tráng", "img01"));
            projectList.add(new Project(2, "Tàu đường sắt Bắc Nam", "Đẹp nhất thế giới", "img02"));
            projectList.add(new Project(3, "VinHome OceanPark", "thành phố biển", "img03"));
        }
        request.setAttribute("projectList", projectList);
        request.getRequestDispatcher("ex01_View.jsp").forward(request, response);
    }
}