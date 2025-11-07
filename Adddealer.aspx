<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Adddealer.aspx.cs" Inherits="Adddealer" %>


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

    .auto-style1 {
        width: 51%;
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

    <div>
        <form id="form1" runat="server">
            <br />
            <table class="auto-style1">
                <tr>
                    <td>Product Id</td>
                    <td>
                        <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource1" DataTextField="pid" DataValueField="pid" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged" AutoPostBack="True">
                        </asp:DropDownList>
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:projectnewConnectionString2 %>" SelectCommand="SELECT [pid] FROM [product]"></asp:SqlDataSource>
                    </td>
                </tr>
                <tr>
                    <td>Product Name</td>
                    <td>
                        <asp:TextBox ID="TextBox6" runat="server" Enabled="False"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Supplier Id</td>
                    <td>
                        <asp:DropDownList ID="DropDownList2" runat="server" DataSourceID="SqlDataSource2" DataTextField="sid" DataValueField="sid" OnSelectedIndexChanged="DropDownList2_SelectedIndexChanged" AutoPostBack="True">
                        </asp:DropDownList>
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:cms %>" SelectCommand="SELECT [sid] FROM [supplier]"></asp:SqlDataSource>
                    </td>
                </tr>
                <tr>
                    <td>Supplier Name</td>
                    <td>
                        <asp:TextBox ID="TextBox8" runat="server" Enabled="False"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Dealer Id</td>
                    <td>
                        <asp:TextBox ID="TextBox7" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Dealer Name</td>
                    <td>
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Dealer Date</td>
                    <td>
                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Dealer Location</td>
                    <td>
                        <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Dealer Amount</td>
                    <td>
                        <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>
                        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Add Dealer" Width="124px" />
                    </td>
                </tr>
            </table>
            <br />
            <br />
        </form>
    </div>

           
    </html>
