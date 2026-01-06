package com.Interfaces;

import java.util.ArrayList;

import com.Bean.DataOwnerBean;
import com.Bean.DeleteBean;
import com.Bean.Filebean;
import com.Bean.KeyBean;
import com.Bean.UserBean;
import com.Bean.attackbean;

public interface UserInterface {

	public int register(UserBean bean);
	public String login(UserBean bean);
	public ArrayList upload(Filebean bean);
	public int fileupload(Filebean upload);
	public int fileupload2(Filebean upload);
	public int fileupload3(Filebean upload);
	public int sendkey(Filebean fb);
	public int logout(UserBean bean);
	public int delete(DeleteBean db);
	public int dataownerregister1(DataOwnerBean bean1);
	public String dataownerlogin1(DataOwnerBean bean1);
	public int areq(attackbean bean);
	public int skey(KeyBean kb);
	public String traitor(KeyBean kb);
	public int del(KeyBean kb);
	public int revoke(attackbean ab);
	
	
}
