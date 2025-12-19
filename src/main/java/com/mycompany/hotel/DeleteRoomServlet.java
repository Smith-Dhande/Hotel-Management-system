package com.mycompany.hotel;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteRoomServlet")
public class DeleteRoomServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        try {
            RoomDAO dao = new RoomDAO();
            dao.deleteRoom(id);
            response.sendRedirect("manageRooms.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
