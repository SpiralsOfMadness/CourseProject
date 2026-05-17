package com.brygada.courseproject.servlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import com.brygada.courseproject.model.LostItem;
import com.brygada.courseproject.repository.ItemRepository;

@WebServlet("/items")
public class ItemServlet extends HttpServlet {
    @Inject
    private ItemRepository repository;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        String query = req.getParameter("query");

        if ("delete".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            repository.delete(id);
            resp.sendRedirect("items");
            return;
        }

        List<LostItem> items;
        if (query != null && !query.isEmpty()) {
            items = repository.searchByKeyword(query);
        } else {
            items = repository.findAll();
        }

        req.setAttribute("items", items);
        req.getRequestDispatcher("/items-list.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        LostItem item = new LostItem();
        item.setTitle(req.getParameter("title"));
        item.setDescription(req.getParameter("description"));
        item.setKeywords(req.getParameter("keywords"));
        item.setContactInfo(req.getParameter("contactInfo"));

        repository.save(item);
        resp.sendRedirect("items");
    }
}
