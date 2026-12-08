import java.io.IOException;
import java.util.List;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.CategoriaMovimiento;
import modelo.CategoriaMovimientoDAO;

@WebServlet("/CategoriaMovimientoServlet")
public class CategoriaMovimientoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        CategoriaMovimientoDAO dao = new CategoriaMovimientoDAO();
        List<CategoriaMovimiento> lista = dao.listarCategorias();
        request.setAttribute("listaCategorias", lista);

        RequestDispatcher dispatcher = request.getRequestDispatcher("listarCategorias.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String nombre = request.getParameter("nombre");
        String tipo = request.getParameter("tipo");
        String descripcion = request.getParameter("descripcion");
        String estado = request.getParameter("estado");

        CategoriaMovimiento categoria = new CategoriaMovimiento();
        categoria.setNombre(nombre);
        categoria.setTipo(tipo);
        categoria.setDescripcion(descripcion);
        categoria.setEstado(estado);

        CategoriaMovimientoDAO dao = new CategoriaMovimientoDAO();
        dao.insertarCategoria(categoria);

        response.sendRedirect("CategoriaMovimientoServlet");
    }
}