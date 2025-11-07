using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
public partial class Adddealer : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        String cs = ConfigurationManager.ConnectionStrings["cms"].ConnectionString;
        SqlConnection con = new SqlConnection(cs);
        String qry = "select count(pid) from dealer";
        SqlCommand cmd = new SqlCommand(qry, con);
        con.Open();
        using (SqlDataReader rd = cmd.ExecuteReader())
        {
            if (rd.Read())
            {
                String value = rd[0].ToString();
                int pidd = int.Parse(value);
                pidd = pidd + 1;
                TextBox7.Text = pidd.ToString();
            }
        }

        String pid = DropDownList2.Text;
        String sql1 = "select * from supplier where sid='" + pid + "'";
        SqlCommand cmd1 = new SqlCommand(sql1, con);
        SqlDataReader rd1 = cmd1.ExecuteReader(); // 
        if (rd1.Read())
        {
            //string getid = rd.GetString(1);
            // Console.WriteLine(getid);
            string getid = rd1[2].ToString();
            TextBox8.Text = getid;
        }

        con.Close();
    }
    protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
    {
         

        String pid = DropDownList1.Text;
        string cs3 = ConfigurationManager.ConnectionStrings["cms"].ConnectionString;
        SqlConnection con3 = new SqlConnection(cs3);
        con3.Open();
        String sql = "select * from product where pid='" + pid + "'";
        SqlCommand cmd = new SqlCommand(sql, con3);
        SqlDataReader rd = cmd.ExecuteReader(); // 
        if (rd.Read())
        {
            //string getid = rd.GetString(1);
            // Console.WriteLine(getid);
            string getid = rd[1].ToString();
            TextBox6.Text = getid;
        }
    
}
    protected void Button1_Click(object sender, EventArgs e)
    {
    }

    protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
    {
    

        String pid = DropDownList2.Text;
        string cs3 = ConfigurationManager.ConnectionStrings["cms"].ConnectionString;
        SqlConnection con3 = new SqlConnection(cs3);
        con3.Open();
        String sql = "select * from supplier where pid='" + pid + "'";
        SqlCommand cmd = new SqlCommand(sql, con3);
        SqlDataReader rd = cmd.ExecuteReader(); // 
        if (rd.Read())
        {
            //string getid = rd.GetString(1);
            // Console.WriteLine(getid);
            string getid = rd[1].ToString();
            TextBox6.Text = getid;
        }
    }
    
}