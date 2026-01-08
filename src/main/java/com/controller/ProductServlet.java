package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.bean.Product;
import com.dao.ProductDao;

@WebServlet("/ProductServlet")  
public class ProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        String action=request.getParameter("action");
        ProductDao dao = new ProductDao();

        try {
        	
            out.println("<!DOCTYPE html>");
            out.println("<html><head>");
            out.println("<meta charset='ISO-8859-1'>");
            out.println("<title>Product Operation</title>");
            out.println("<style>");
            out.println("body {font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #89f7fe, #66a6ff); color: #333; text-align: center; padding: 50px;}");
            out.println(".card {background: #fff; display: inline-block; padding: 30px; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.2); width: 350px;}");
            out.println("h3 {color: #0077cc;}");
            out.println("p {font-size: 16px; color: #444;}");
            out.println(".btn {display: inline-block; margin-top: 20px; background-color: #2196F3; color: white; padding: 10px 20px; text-decoration: none; border-radius: 8px; transition: 0.3s;}");
            out.println(".btn:hover {background-color: #0b7dda; transform: scale(1.05);}");
            out.println("</style></head><body>");
            out.println("<div class='card'>");

        	if(action.equals("add"))
        	{
                Product p = new Product();
                p.setPid( Integer.parseInt(request.getParameter("pid")));
                p.setPname(request.getParameter("pname"));
                p.setPrice(Double.parseDouble(request.getParameter("pprice")));
                
                int result=dao.addProduct(p);
                if(result > 0)
                    out.println("<h3> Product Added Successfully!</h3>");
                else
                    out.println("<h3> Product Not Added Successfully!</h3>");
            }
        	
        	else if(action.equals("delete")) {
        		  int pid = Integer.parseInt(request.getParameter("pid"));
                  int result = dao.DeleteProduct(pid);
                  if(result > 0)
                      out.println("<h3> Product Deleted Successfully!</h3>");
                  else
                      out.println("<h3> Product Not Deleted!</h3>");
        	}
        	
        	else if(action.equals("search")) {
        		int pid=Integer.parseInt(request.getParameter("pid"));
                Product p = dao.SearchProduct(pid);

                if (p != null) {
                    out.println("<h3> Product Found!</h3>");
                    out.println("<p><b>ID:</b> " + p.getPid() + "</p>");
                    out.println("<p><b>Name:</b> " + p.getPname() + "</p>");
                    out.println("<p><b>Price:</b> " + p.getPrice() + "</p>");
                } else {
                    out.println("<h3> Product Not Found!</h3>");
                }
        	}

            out.println("<a href='index.jsp' class='btn'>⬅️ Back to Main Page</a>");
            out.println("</div></body></html>");
            
        } catch (Exception e) {
            e.printStackTrace(out);
        }
    }
}
