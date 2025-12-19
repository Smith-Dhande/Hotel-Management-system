package com.mycompany.hotel;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateRoomServlet")
public class UpdateRoomServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        try {
            Room room = new Room();
            room.setRoomId(Integer.parseInt(request.getParameter("id")));
            room.setRoomNumber(Integer.parseInt(request.getParameter("roomNumber"))); // ✅ INT
            room.setRoomType(request.getParameter("roomType"));
            room.setPrice(Double.parseDouble(request.getParameter("price")));
            room.setStatus(request.getParameter("status"));

            RoomDAO dao = new RoomDAO();
            dao.updateRoom(room);

            response.sendRedirect("manageRooms.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
