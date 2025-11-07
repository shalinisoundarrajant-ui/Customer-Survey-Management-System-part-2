using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
public partial class Addproduct : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        String cs = ConfigurationManager.ConnectionStrings["cms"].ConnectionString;
        SqlConnection con = new SqlConnection(cs);
        String qry = "select count(pid) from product";
        SqlCommand cmd = new SqlCommand(qry,con);
        con.Open();
        using (SqlDataReader rd= cmd.ExecuteReader())
        {
            if(rd.Read())
            {
                String value = rd[0].ToString();
                int pid = int.Parse(value);
                pid = pid + 1;
                TextBox1.Text = pid.ToString();
            }
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        string cs1 = ConfigurationManager.ConnectionStrings["cms"].ConnectionString;
        SqlConnection con1 = new SqlConnection(cs1);
        con1.Open();
        string pname = TextBox2.Text;
        string pmanu = TextBox3.Text;
        string mdate = TextBox8.Text;
        string location = TextBox5.Text;
        string pamount = TextBox6.Text;
        if (FileUpload1.HasFile)
        {
            string path = "~/Gallery/" + FileUpload1.FileName;
            string qry1 = "insert into product(pname,pmanu,mdate,location,pamount,productimage)values('" + pname + "','" + pmanu + "','" + mdate + "','" + location + "','" + pamount + "','" + path + "')";
            SqlCommand cmd1 = new SqlCommand(qry1, con1);
            cmd1.ExecuteNonQuery();
        }
    }
}