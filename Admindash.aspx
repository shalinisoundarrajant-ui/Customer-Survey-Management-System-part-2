<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Admindash.aspx.cs" Inherits="Admindash" %>
<html>
    <head>
<style>
    ul
    {
list-style-type:none;
margin:100px;
padding:0;
overflow: hidden;
background-color: black;
border-radius: 50px;
    }
    li{
        float:left;
    }
    li a{
        margin-left:50px;
        display: block;
        color:white;
        text-align: center;
        padding: 14px 16px;
        text-decoration: none;
    }
    li a:hover
{
    background-color: yellow;
    color: black;
}
 .fahad
 {
     margin-left: 200px;
 }   


 /* Navbar container */
.navbar {
  overflow: hidden;
  background-color: #333;
  font-family: Arial;
}

/* Links inside the navbar */
.navbar a {
  float: left;
  font-size: 16px;
  color: white;
  text-align: center;
  padding: 14px 16px;
  text-decoration: none;
}

/* The dropdown container */
.dropdown {
  float: left;
  overflow: hidden;
}

/* Dropdown button */
.dropdown .dropbtn {
  font-size: 16px;
  border: none;
  outline: none;
  color: white;
  padding: 14px 16px;
  background-color: inherit;
  font-family: inherit; /* Important for vertical align on mobile phones */
  margin: 0; /* Important for vertical align on mobile phones */
}

/* Add a red background color to navbar links on hover */
.navbar a:hover, .dropdown:hover .dropbtn {
  background-color: red;
}

/* Dropdown content (hidden by default) */
.dropdown-content {
  display: none;
  position: absolute;
  background-color: #f9f9f9;
  min-width: 160px;
  box-shadow: 0px 8px 16px 0px rgba(0,0,0,0.2);
  z-index: 1;
}

/* Links inside the dropdown */
.dropdown-content a {
  float: none;
  color: black;
  padding: 12px 16px;
  text-decoration: none;
  display: block;
  text-align: left;
}

/* Add a grey background color to dropdown links on hover */
.dropdown-content a:hover {
  background-color: #ddd;
}

/* Show the dropdown menu on hover */
.dropdown:hover .dropdown-content {
  display: block;
}

</style>
    </head>
    <ul>
        <li><a href="Admindash.aspx">Home</a></li>
        
        <div class="dropdown">
    <button class="dropbtn">ProductInfo
      <i class="fa fa-caret-down"></i>
    </button>
    <div class="dropdown-content">
      <a href="Addproduct.aspx">Add Product</a>
      <a href="Addsupplier.aspx">Add Supplier</a>
      <a href="Adddealer.aspx">Add Dealer</a>
      <a href="Addshop.aspx">Add Shop</a>
    </div>
  </div>s
        <li><a href="Addmanager.aspx">Add Manager</a></li>
        <li><a href="Addtechperson.aspx">Add TechPerson</a></li>
        <li><a href="Allreports.aspx">All Reports</a></li>
        <li><a class="fahad" href="signout.html">SignOut</a></li>
    </ul>


            <div style="margin-top:-100px;margin-left:117px">
            <img src="images/cus.jpg" width="1100px" height:"500px"/>
            </div>
    </html>
