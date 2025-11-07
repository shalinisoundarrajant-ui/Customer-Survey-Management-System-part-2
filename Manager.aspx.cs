using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
public partial class Manager : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click(object sender, EventArgs e)
    {

        try
        {
            string username = TextBox1.Text;
            string password = TextBox2.Text;
            SqlConnection con = new SqlConnection(@"Data Source=shiva;Initial Catalog=projectnew;User Id=sa;Password=villain;");
            String sql = "select * from manager where musername='" + username + "' and mpassword='" + password + "'";
            SqlCommand cmd = new SqlCommand(sql, con);
            con.Open();
            SqlDataReader rd = cmd.ExecuteReader(); // 
            if (rd.Read())
            {
                Response.Redirect("Managerdash.aspx");
            }
            else
            {
                Response.Redirect("Manager.aspx");
            }
        }
        catch (Exception ee)
        {
            ee.ToString();
        }
    }
}