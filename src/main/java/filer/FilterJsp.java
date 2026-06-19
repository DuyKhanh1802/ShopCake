/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Filter.java to edit this template
 */
package filer;

import java.io.IOException;
import java.io.PrintStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.net.http.HttpRequest;
import org.springframework.stereotype.Component;

/**
 *
 * @author admin
 */
//@Component
//public class FilterJsp implements Filter {
//
//    public void doFilter(ServletRequest request, ServletResponse response,
//            FilterChain chain)
//            throws IOException, ServletException {
//
//        HttpServletRequest req = (HttpServletRequest) request;
//        HttpServletResponse res = (HttpServletResponse) response;
//
//        String uri = req.getRequestURI();
//        HttpSession session = req.getSession(false);
//
//        if (uri.startsWith("/login")
//                || uri.startsWith("/product")
//                || uri.startsWith("/about")
//                || uri.startsWith("/contact")) {
//            chain.doFilter(request, response);
//            return;
//        }
//
//        if (session != null && session.getAttribute("user") != null) {
//            chain.doFilter(request, response);
//            return;
//        }
//        res.sendRedirect("/login");
//
//    }

//}
