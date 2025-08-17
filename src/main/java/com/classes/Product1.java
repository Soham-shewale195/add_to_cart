package com.classes;
public class Product1 {
	
	String pname;
	private int id;
	float price;
	String company;
	
	public Product1()
	{
		
	}
	public Product1(String pname ,int id, float price,String company)
	{
		this.pname=pname;
		this.id=id;
		this.price=price;
		this.company=company;
	}

	public String getName() {
		return pname;
	}
	public void setName(String name) {
		this. pname = name;
	}
	public void setId(int id) // it dosen't have return type
	{
		this.id=id;
	}
	public int getId()  // it always havere turn type
	{
		return id;
	}
	public float getPrice() {
		return price;
	}
	public void setPrice(float price) {
		this.price = price;
	}
	public String getCompany() {
		return company;
	}
	public void setCompany(String company) {
		this. company = company;
	}
	@Override
	public String toString() {
		return "Product [ Name=" + pname +",id=" + id + ", price=" + price + ",company="+company+"]";
	}
}
