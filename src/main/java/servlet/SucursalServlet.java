package servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import dao.DAOFactory;
import entidades.Sucursal;
import interfaces.SucursalInterface;

/**
 * Servlet implementation class SucursalServlet
 */
@WebServlet("/SucursalServlet")
public class SucursalServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	private List<Sucursal> listaSucursal = new ArrayList<Sucursal>();
	private int contadorId = 1;
	
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SucursalServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		DAOFactory dao = DAOFactory.getDaoFactory(DAOFactory.MYSQL);
		SucursalInterface sucursalinterface = dao.getSucursal();
		
	    request.setAttribute("sucursal", sucursalinterface.listar());

	    request.getRequestDispatcher("/registro.jsp")
	            .forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */

	protected void doPost(HttpServletRequest request,HttpServletResponse response)throws ServletException, IOException {
		String nombre = request.getParameter("nombre");
		String region = request.getParameter("region");
		String provincia = request.getParameter("provincia");
		String distrito = request.getParameter("distrito");
		String direccion = request.getParameter("direccion");
		String gerente = request.getParameter("gerente");
		String dni = request.getParameter("dni");
		String estado = request.getParameter("estado");

		Sucursal sucursal = new Sucursal();

		sucursal.setNombre(nombre);
		sucursal.setRegion(region);
		sucursal.setProvincia(provincia);
		sucursal.setDistrito(distrito);
		sucursal.setDireccion(direccion);
		sucursal.setGerente(gerente);
		sucursal.setDni(dni);
		sucursal.setEstado(estado);

		DAOFactory dao = DAOFactory.getDaoFactory(DAOFactory.MYSQL);
		SucursalInterface sucursalinterface = dao.getSucursal();

		int resultado = sucursalinterface.registrar(sucursal);
		if (resultado > 0) {

			response.sendRedirect(request.getContextPath() + "/SucursalServlet");
		} else {
			request.setAttribute("mensaje","No se pudo registrar la sucursal.");
			request.setAttribute("sucursal", sucursalinterface.listar());
			request.getRequestDispatcher("/registro.jsp") .forward(request, response);
    }
}


}
