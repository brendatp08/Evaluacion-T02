package entidades;

public class Sucursal {
	
	private String id;
	private String nombre;
	private String region;
	private String provincia;
	private String distrito;
	private String direccion;
	private String fecha;
	private String gerente;
	private String dni;
	private String estado;
	
	
	
	public Sucursal() {
		super();
	}


	public Sucursal(String id, String nombre, String region, String provincia, String distrito, String direccion,
			String fecha, String gerente, String dni, String estado) {
		super();
		this.id = id;
		this.nombre = nombre;
		this.region = region;
		this.provincia = provincia;
		this.distrito = distrito;
		this.direccion = direccion;
		this.fecha = fecha;
		this.gerente = gerente;
		this.dni = dni;
		this.estado = estado;
	}


	public String getId() {
		return id;
	}


	public void setId(String id) {
		this.id = id;
	}


	public String getNombre() {
		return nombre;
	}


	public void setNombre(String nombre) {
		this.nombre = nombre;
	}


	public String getRegion() {
		return region;
	}


	public void setRegion(String region) {
		this.region = region;
	}


	public String getProvincia() {
		return provincia;
	}


	public void setProvincia(String provincia) {
		this.provincia = provincia;
	}


	public String getDistrito() {
		return distrito;
	}


	public void setDistrito(String distrito) {
		this.distrito = distrito;
	}


	public String getDireccion() {
		return direccion;
	}


	public void setDireccion(String direccion) {
		this.direccion = direccion;
	}


	public String getFecha() {
		return fecha;
	}


	public void setFecha(String fecha) {
		this.fecha = fecha;
	}


	public String getGerente() {
		return gerente;
	}


	public void setGerente(String gerente) {
		this.gerente = gerente;
	}


	public String getDni() {
		return dni;
	}


	public void setDni(String dni) {
		this.dni = dni;
	}


	public String getEstado() {
		return estado;
	}


	public void setEstado(String estado) {
		this.estado = estado;
	}
	
	
	
}
