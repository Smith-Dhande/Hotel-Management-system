package com.mycompany.hotel;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AddRoomServlet")
public class AddRoomServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int roomNo = Integer.parseInt(request.getParameter("room_no"));
            String roomType = request.getParameter("room_type");
            double price = Double.parseDouble(request.getParameter("price"));
            String status = request.getParameter("status");

            Room room = new Room();
            room.setRoomNumber(roomNo);
            room.setRoomType(roomType);
            room.setPrice(price);
            room.setStatus(status);

            RoomDAO dao = new RoomDAO();
            dao.addRoom(room);

            response.sendRedirect("manageRooms.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
