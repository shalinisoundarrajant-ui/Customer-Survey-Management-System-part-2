<%@ Page Language="C#" AutoEventWireup="true" CodeFile="viewproduct.aspx.cs" Inherits="viewproduct" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" Height="268px" Width="376px">
            <Columns>
                <asp:BoundField DataField="pname" HeaderText="pname" SortExpression="pname" />
                <asp:BoundField DataField="pamount" HeaderText="pamount" SortExpression="pamount" />
                <asp:ImageField DataImageUrlField="productimage" HeaderText="productimage">
                </asp:ImageField>
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:projectnewConnectionString %>" SelectCommand="SELECT [pname], [pamount], [productimage] FROM [product]"></asp:SqlDataSource>
    
    </div>
    </form>
</body>
</html>
