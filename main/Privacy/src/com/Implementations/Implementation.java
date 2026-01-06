package com.Implementations;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import com.Bean.DataOwnerBean;
import com.Bean.DeleteBean;
import com.Bean.Filebean;
import com.Bean.KeyBean;
import com.Bean.UserBean;
import com.Bean.attackbean;
import com.Connections.Connections;
import com.Interfaces.UserInterface;

public class Implementation implements UserInterface {
	PreparedStatement ps=null;
	PreparedStatement ps1=null;
	ResultSet rs=null;
	Connection con=null;

	 
	public int register(UserBean bean) {
		int status=0;
		try {
			con=Connections.con();
			String query="insert into user values(?,?,?,?,?,?,?,?,?,?,?,?)";
			
			ps=con.prepareStatement(query);			
			
			ps.setString(1, bean.getId());
			ps.setString(2, bean.getName());
			ps.setString(3, bean.getPassword());
			ps.setString(4, bean.getDob());
			ps.setString(5, bean.getMobile());
			ps.setString(6, bean.getGender());
			ps.setString(7, bean.getMail());
			ps.setString(8, bean.getAddress());
			ps.setString(9, bean.getInpassword());
			ps.setString(10, "activate");
			ps.setString(11, bean.getServer());
			ps.setInt(12, bean.getUserkey());

			status=ps.executeUpdate();
			
			
		
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		
		return status;
	
	}

	 
	public String login(UserBean bean) {
		String result=null;
		try {
			System.out.println("Impl");
			
				con=Connections.con();
			
		
			String query1="select name from user where id='"+bean.getId()+"' and password='"+bean.getPassword()+"' and server='"+bean.getServer()+"' and activate='yes'";
		
			System.out.println(query1);
			Statement st1=con.createStatement();
			ResultSet rs1=st1.executeQuery(query1);
	      
			if(rs1.next())
			{
				result=rs1.getString(1);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return result;
	}

	 
	public ArrayList upload(Filebean bean) {
		// TODO Auto-generated method stub
		ArrayList al=new ArrayList();
		return al;
	}

	 
	public int fileupload(Filebean upload) {
		int status=0;
		try{
			con=Connections.con();
			System.out.println("database"+upload.getUsername());
			System.out.println("database"+upload.getFilename());
			System.out.println("database"+upload.getType());
			System.out.println("database"+upload.getSize());
			System.out.println("database"+upload.getPath());
			System.out.println("database"+upload.getKey());

			
			//String	query="insert into metadata values(?,?,?,?,?,?,?)";
			String	query="insert into files values('"+upload.getUsername()+"','"+upload.getFilename()+"','"+upload.getType()+"','"+upload.getSize()+"','"+upload.getPath()+"','"+upload.getKey()+"','"+upload.getUploadcontent()+"')";

			ps=con.prepareStatement(query);
			
			System.out.println(query);
			System.out.println(upload.getUploadcontent()+"fileeeeee");
		/*statement.setString(1, upload.getUsername());
		statement.setString(2, upload.getFilename());
		statement.setString(3, upload.getType());
		statement.setString(4,upload.getSize());
		statement.setString(5, upload.getPath());
		statement.setString(6,upload.getKey());
		*///statement.setBinaryStream(7, upload.getUploadcontent());
		
	/*InputStream i=upload.getUploadcontent();
		//InputStream i=new FileInputStream(new File(upload.getUploadcontent()));
	statement.setBinaryStream(7, i,i.available());*/
		status=ps.executeUpdate();
		
		
		System.out.println(query);
		}
		catch(Exception e)
		{
			e.printStackTrace();
			status=0;
		}
		
		return status;
	}
	
	 
	public int fileupload2(Filebean upload) {
		int status=0;
		try{
			con=Connections.con();
			System.out.println("database"+upload.getUsername());
			System.out.println("database"+upload.getFilename());
			System.out.println("database"+upload.getType());
			System.out.println("database"+upload.getSize());
			System.out.println("database"+upload.getPath());
			System.out.println("database"+upload.getKey());

		
			String	query="insert into files values('"+upload.getUsername()+"','"+upload.getFilename()+"','"+upload.getType()+"','"+upload.getSize()+"','"+upload.getPath()+"','"+upload.getKey()+"','"+upload.getUploadcontent()+"')";

			ps=con.prepareStatement(query);
			
			System.out.println(query);
			System.out.println(upload.getUploadcontent()+"fileeeeee");
		
		status=ps.executeUpdate();
		
		
		System.out.println(query);
		}
		catch(Exception e)
		{
			e.printStackTrace();
			status=0;
		}
		
		return status;
	}

	
	 
	public int fileupload3(Filebean upload) {
		int status=0;
		try{
			con=Connections.con();
			System.out.println("database"+upload.getUsername());
			System.out.println("database"+upload.getFilename());
			System.out.println("database"+upload.getType());
			System.out.println("database"+upload.getSize());
			System.out.println("database"+upload.getPath());
			System.out.println("database"+upload.getKey());

			
			
			String	query="insert into files values('"+upload.getUsername()+"','"+upload.getFilename()+"','"+upload.getType()+"','"+upload.getSize()+"','"+upload.getPath()+"','"+upload.getKey()+"','"+upload.getUploadcontent()+"')";

			ps=con.prepareStatement(query);
			
			System.out.println(query);
			System.out.println(upload.getUploadcontent()+"fileeeeee");
		
		status=ps.executeUpdate();
		
		
		System.out.println(query);
		}
		catch(Exception e)
		{
			e.printStackTrace();
			status=0;
		}
		
		return status;
	}


	 
	public int sendkey(Filebean fb) {
		int status=0;
		try {
			con=Connections.con();
			String servername=null;
			String query1="select seckey,searchkey from files where filename='"+fb.getFilename()+"'";


			
			System.out.println(query1);
			Statement st1=con.createStatement();
			ResultSet rs1=st1.executeQuery(query1);
			rs1.absolute(1);
			String key=rs1.getString(1);
			String searchkey=rs1.getString(2);
			
			
			PreparedStatement ps1=con.prepareStatement("select server from USER where name='"+fb.getUsername()+"'");
			ResultSet rs2=ps1.executeQuery();
			while(rs2.next()){
				servername=rs2.getString(1);
				System.out.println("servername:"+servername);
				
			}
			
			
			String query="insert into inbox values(?,?,?,?,?,?)";
			
			ps=con.prepareStatement(query);
			
			ps.setString(1, fb.getFilename());
			
			ps.setString(2, key);
			
			ps.setString(3, fb.getUsername());
			
			ps.setString(4, servername);
			
			ps.setString(5, searchkey);
			
			ps.setString(6, "OK");
		
			System.out.println(fb.getFilename());
			System.out.println(key);
			System.out.println(fb.getUsername());
			System.out.println("Dataowners servername:"+servername);
			System.out.println("Dataowners Searchkey:"+searchkey);
			status=ps.executeUpdate();
			System.out.println(status);
			
		
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		
		return status;
	
	}

	 
	public int logout(UserBean bean) {
		int status=0;
		try {
			con=Connections.con();
			String query="delete from inbox where uid=?";
			
			ps=con.prepareStatement(query);
			
			
			ps.setString(1, bean.getId());
		

			status=ps.executeUpdate();
			
			
		
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		
		return status;
	}

	 
	public int delete(DeleteBean db) {
		int status=0;
		try {
			con=Connections.con();
			String query="delete from files where searchkey=? and filename=? and size=?";
			
			ps=con.prepareStatement(query);
			
			
			ps.setString(1, db.getSearchkey());
			ps.setString(2, db.getFilename());
			ps.setString(3, db.getSize());

			status=ps.executeUpdate();
			
			
		
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		
		return status;
	}
	
	
	 
	public int dataownerregister1(DataOwnerBean bean1) {
		int status=0;
		try {
			con=Connections.con();
			String query="insert into dataowner values(?,?,?,?,?,?,?,?,?)";
			
			ps=con.prepareStatement(query);
			
			
			ps.setString(1, bean1.getId());
			ps.setString(2, bean1.getName());
			ps.setString(3, bean1.getPassword());
			ps.setString(4, bean1.getDob());
			ps.setString(5, bean1.getMobile());
			ps.setString(6, bean1.getGender());
			ps.setString(7, bean1.getMail());
			ps.setString(8, bean1.getAddress());
			ps.setString(9, bean1.getInpassword());

			status=ps.executeUpdate();
			
			
		
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		
		return status;
	
	}

	 
	public String dataownerlogin1(DataOwnerBean bean1) {
		String result=null;
		try {
			System.out.println("Impl");
			
				con=Connections.con();
			
			String query1="select name from dataowner where id='"+bean1.getId()+"' and password='"+bean1.getPassword()+"' and server='"+bean1.getServer()+"'";
			System.out.println(query1);
			Statement st1=con.createStatement();
			ResultSet rs1=st1.executeQuery(query1);
	      
			if(rs1.next())
			{
				result=rs1.getString(1);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return result;
	}


	public int areq(attackbean bean) {
		int status=0;
		try {
			con=Connections.con();
			String query="insert into areq values(?,?,?,?,?)";
			
			ps=con.prepareStatement(query);			
			
			ps.setString(1, bean.getFilename());
			ps.setString(2, bean.getUserid());
			
			ps.setString(3, "Respond");
			ps.setString(4, "Ignore");
			ps.setString(5, "Send Key");
			
			
			status=ps.executeUpdate();
			if(status==1)
			{
				
			
		String q="UPDATE areq SET respond ='Request Sent' WHERE UserId ='"+bean.getUserid()+"'";
		Statement st1=con.createStatement();
		st1.executeUpdate(q);
			}
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		
		return status;
	
	}


	public int skey(KeyBean kb)
	{
		int status=0;
		try {
			con=Connections.con();
			String query="insert into traitor values(?,?,?)";
			
			ps=con.prepareStatement(query);			
			
			ps.setString(2, kb.getFname());
			ps.setString(1, kb.getUid());
			ps.setString(3, kb.getKey());
			status=ps.executeUpdate();
			if(status==1)
			{
				String q="UPDATE areq SET send ='key sent' WHERE UserId ='"+kb.getUid()+"' and fname ='"+kb.getFname()+"'";
				Statement st1=con.createStatement();
				st1.executeUpdate(q);
			}
		
			}
		catch (Exception e) {
			// TODO: handle exception
		}
		return status;
	}


	public String traitor(KeyBean kb) {
	
		String result=null;
		try {
						
			con=Connections.con();
			String query1="SELECT seckey FROM inbox WHERE filename='"+kb.getFname()+"' AND uid='"+kb.getUid()+"'; ";
			System.out.println(query1);
			Statement st1=con.createStatement();
			ResultSet rs1=st1.executeQuery(query1);
	      
			if(rs1.next())
			{
				result=rs1.getString(1);
				System.out.println("aaaaaaaaaaaaaaaaaaaaaaaa "+result);
			}
		}
		catch (Exception e) 
		{
			// TODO: handle exception
		}
		return result;
	}


	public int del(KeyBean kb) {
		// TODO Auto-generated method stub
		int status=0;
		try {
			con=Connections.con();
			String query="DELETE FROM areq WHERE fname='"+kb.getFname()+"' AND UserId='"+kb.getUid()+"';";
			System.out.println(query);
			Statement st1=con.createStatement();			
			status=st1.executeUpdate(query);
			
	}
		catch (Exception e) {
			// TODO: handle exception
		}
		return status;
	
	}


	public int revoke(attackbean ab) {
		// TODO Auto-generated method stub
		int status=0;
		try {
			con=Connections.con();
			String query="DELETE FROM USER WHERE id='"+ab.getTraitor()+"';";
			System.out.println(query);
			Statement st1=con.createStatement();			
			status=st1.executeUpdate(query);
			
			if(status==1)
			{
				String q="DELETE FROM traitor WHERE UserId='"+ab.getTraitor()+"';";
				Statement st11=con.createStatement();
				st1.executeUpdate(q);
			}
		
			
	}
		catch (Exception e) {
			// TODO: handle exception
		}
		return status;
		
	}
}
