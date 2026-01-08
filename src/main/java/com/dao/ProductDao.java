package com.dao;
import org.hibernate.Query;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import com.bean.Product;
import com.util.DBConnection;

public class ProductDao 
{

	public int addProduct(Product p) {
        int status = 0;
        SessionFactory sf = DBConnection.getSessionFactory();
        Session s = sf.openSession();
        Transaction t = s.beginTransaction();

        try {
            s.save(p);
            t.commit();
            status = 1;
        } catch (Exception e) {
            t.rollback();
            e.printStackTrace();
        } finally {
            s.close();
        }

        return status;
    }
	
	
	public int DeleteProduct(int pid)
	{
		SessionFactory sf = DBConnection.getSessionFactory();
        Session s = sf.openSession();
        Transaction t = s.beginTransaction();
        int status=0;
		try
		
		{
		
	        String hql="DELETE FROM Product WHERE pid = :pid";
	        int result=s.createQuery(hql).setParameter("pid", pid).executeUpdate();
	        

            if (result > 0) 
            {
                status = 1;
            }
	        
            t.commit();
		}

	        
		
	 
	catch (Exception e) {
         if (t != null)
             t.rollback();
         e.printStackTrace();
     } finally {
         s.close();
     }

        return status;

 }
	
	

	public Product SearchProduct(int pid) {
	    SessionFactory sf = DBConnection.getSessionFactory();
	    Session s = sf.openSession();
	    Transaction t = s.beginTransaction();
	    Product product = null;

	    try {
	        String hql = "FROM Product WHERE pid = :pid";
	        product = (Product) s.createQuery(hql)
	                             .setParameter("pid", pid)
	                             .uniqueResult();  

	        t.commit();
	    } catch (Exception e) {
	        if (t != null)
	            t.rollback();
	        e.printStackTrace();
	    } finally {
	        s.close();
	    }

	    return product;
	}
}
		

	
	
	
	
