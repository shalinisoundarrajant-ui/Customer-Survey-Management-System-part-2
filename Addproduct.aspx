<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Addproduct.aspx.cs" Inherits="Addproduct" %>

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
</style>
    </head>
    <ul>
        <li><a href="Admindash.aspx">Home</a></li>
        <li><a href="Addproduct.aspx">Add Product</a></li>
        <li><a href="Addmanager.aspx">Add Manager</a></li>
        <li><a href="Addtechperson.aspx">Add TechPerson</a></li>
        <li><a href="Allreports.aspx">All Reports</a></li>
        <li><a class="fahad" href="signout.html">SignOut</a></li>
    </ul>
    
    

<form id="form1" runat="server">
<div>
<table class="auto-style1">
    <tr>
        <div>
            <td>Product ID</td>
            <td class="auto-style5">
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
        </td>
        </tr>
        <tr>
            <td>Product Name</td>
            <td class="auto-style5">
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Product Manufacture</td>
            <td class="auto-style5">
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Manufacture Date</td>
            <td class="auto-style5">
                <asp:TextBox ID="TextBox8" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Location</td>
            <td class="auto-style5">
                <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Product Amount</td>
            <td class="auto-style5">
                <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Product Image</td>
            <td class="auto-style5">
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style5">
                <asp:Button ID="Button1" runat="server" Text="Add Product" Width="102px" OnClick="Button1_Click" />
            </td>
        </div>
    </tr>


</form>



    
    


