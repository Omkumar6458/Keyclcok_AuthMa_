package com.magicalid.abis.filters;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest  httpReq  = (HttpServletRequest)  request;
        HttpServletResponse httpResp = (HttpServletResponse) response;
        HttpSession         session  = httpReq.getSession(false);

        boolean loggedIn = (session != null
                         && session.getAttribute("operator") != null);

        if (loggedIn) {
            httpResp.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            httpResp.setHeader("Pragma", "no-cache");
            httpResp.setDateHeader("Expires", 0);
            chain.doFilter(request, response);
        } else {
            // Not logged in → send to KC login flow
            httpResp.sendRedirect(httpReq.getContextPath() + "/login");
        }
    }

    @Override
    public void destroy() {}
}