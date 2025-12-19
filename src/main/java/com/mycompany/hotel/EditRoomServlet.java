package com.mycompany.hotel;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/EditRoomServlet")
public class EditRoomServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("roomId"));
            int roomNumber = Integer.parseInt(request.getParameter("roomNumber")); // INT now
            String roomType = request.getParameter("roomType");
            double price = Double.parseDouble(request.getParameter("price"));
            String status = request.getParameter("status");

            Room room = new Room();
            room.setRoomId(id);
            room.setRoomNumber(roomNumber);
            room.setRoomType(roomType);
            room.setPrice(price);
            room.setStatus(status);

            RoomDAO dao = new RoomDAO();
            dao.updateRoom(room);

            response.sendRedirect("manageRooms.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
