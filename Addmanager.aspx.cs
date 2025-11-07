using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
public partial class Addmanager : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        String mname = TextBox1.Text;
        String memail = TextBox2.Text;
        String mmobile = TextBox3.Text;
        String muser = TextBox4.Text;
        String mpass = TextBox5.Text;
        String mgender = "";
        if(RadioButton2.Enabled)
        {
            mgender = "Male";
        }
        else
        {
            mgender = "Female";
        }
        try
        {
            SqlConnection con = new SqlConnection("Data Source=shiva;Initial Catalog=projectnew;User Id=sa;Password=villain");
            con.Open();
            string query = "insert into manager (mname,memail,mmobile,musername,mpassword,mgender) values('"+ mname + "','"+ memail + "','"+ mmobile + "','"+ muser + "','"+ mpass + "','"+ mgender + "')";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.ExecuteNonQuery();
        }
        catch(Exception ee)
        {
            ee.ToString();
        }
    }
}