package murach.controllers;

import java.io.IOException;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletContext;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import murach.business.Product; 

@WebServlet(name = "ProductServlet", urlPatterns = {"/loadProducts"})
public class ProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        ServletContext sc = getServletContext();
        
        // Lấy danh sách sản phẩm mẫu từ lớp Product
        // (Nếu bạn có ProductIO, hãy dùng ProductIO.getProducts(path) thay thế)
        ArrayList<Product> products = Product.getSampleProducts();
        
        // ĐẶT DANH SÁCH VÀO APPLICATION SCOPE (hoặc Session Scope)
        sc.setAttribute("products", products);
        
        // Chuyển hướng đến trang hiển thị (index.jsp)
        String url = "/index.jsp";
        getServletContext().getRequestDispatcher(url).forward(request, response);
    }
}