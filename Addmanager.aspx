<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Addmanager.aspx.cs" Inherits="Addmanager" %>

<style>
@import url("https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap");

*,
*::after,
*::before {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  display: flex;
  height: 100vh;
  align-items: center;
  justify-content: center;
  font-family: "Roboto", sans-serif;
  background: linear-gradient(45deg, rgba(205, 155, 225), #99fa);
}

.navigation {
  width: auto;
  border-radius: 0.7rem;
  box-shadow: 0px 4px 12px #0003;
}

.nav_list {
  display: flex;
  gap: 2px;
  list-style: none;
}

li {
  box-shadow: 0px 5px 12px -2px rgba(0, 0, 0, 0.45);
  background: linear-gradient(
    180deg,
    #ffffff30,
    5%,
    rgba(255, 255, 255, 0.9) 15%,
    rgba(255, 255, 255, 0.75) 45%,
    70%,
    rgba(124, 124, 124, 0.705) 100%
  );
  transition: all 150ms linear;
}

li:first-child {
  border-radius: 0.7em 0 0 0.7em;
}

li:last-child {
  border-radius: 0 0.7em 0.7em 0;
}

li:hover {
  box-shadow: #ffffff99 0 1px 1px, #0005 0 1px 1px 1px inset;

  background: linear-gradient(
    to bottom,
    #ffffff80 0%,
    rgba(250, 250, 250),
    #0005 100%
  );
}

a {
  display: flex;
  width: 10em;
  gap: 1em;
  height: 3rem;
  justify-content: center;
  align-items: center;
  text-decoration: none;
  color: #3f3c3c;
  font-size: 1.015rem;
  font-weight: 500;
}

.fab {
  display: inline-flex;
  color: rgb(48, 62, 184);
  font-size: 1.5rem;
  width: 24px;
  height: 24px;
  align-items: center;
  justify-content: center;
  transition: transform 190ms linear;
}

li:hover .fab {
  transform: scale(1.5);
}
    .auto-style1 {
        width: 100%;
        height: 278px;
    }
    .auto-style5 {
        width: 25px;
    }
    .auto-style6 {
        width: 99px;
    }
</style>

<form id="form1" runat="server">
    <p>
        &nbsp;</p>
    <p>
        <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Arial Black" Text="ADD MANAGER"></asp:Label>
    </p>
    <p>
        &nbsp;</p>
    <table class="auto-style1">
        <tr>
            <td class="auto-style6">&nbsp;Name</td>
            <td class="auto-style5">
                <asp:TextBox ID="TextBox1" runat="server" Height="35px" Width="207px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Email</td>
            <td class="auto-style5">
                <asp:TextBox ID="TextBox2" runat="server" Height="35px" Width="207px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Mobile</td>
            <td class="auto-style5">
                <asp:TextBox ID="TextBox3" runat="server" Height="35px" Width="207px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">UserName</td>
            <td class="auto-style5">
                <asp:TextBox ID="TextBox4" runat="server" Height="35px" Width="207px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Password</td>
            <td class="auto-style5">
                <asp:TextBox ID="TextBox5" runat="server" Height="35px" Width="207px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Gender</td>
            <td class="auto-style5">
                <asp:RadioButton ID="RadioButton2" runat="server" Text="Male" name="Male" />
                <asp:RadioButton ID="RadioButton3" runat="server" Text="Female" name="Female" />
            </td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style5">
                <asp:Button ID="Button1" runat="server" Text="Add Manager" Width="99px" OnClick="Button1_Click" />
            </td>
        </tr>
    </table>
</form>


