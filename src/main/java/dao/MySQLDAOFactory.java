package dao;

import interfaces.SucursalInterface;
import modelos.SucursalModel;

public class MySQLDAOFactory extends DAOFactory{
	
	@Override
	public SucursalInterface getSucursal() {
		// TODO Auto-generated method stub
		return new SucursalModel();
	}

}
