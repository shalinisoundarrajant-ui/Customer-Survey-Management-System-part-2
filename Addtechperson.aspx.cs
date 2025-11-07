using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
public partial class Addtechperson : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        string name = TextBox1.Text;
        string email = TextBox2.Text;
        string mobile = TextBox3.Text;
        string username = TextBox4.Text;
        string password = TextBox5.Text;
        string gender = "";
        if(RadioButton1.Enabled)
        {
            gender = "Male";
        }
        else if(RadioButton2.Enabled)
        {
            gender = "Female";
        }
        try
        {
            SqlConnection con = new SqlConnection(@"Data Source=shiva;Initial Catalog=projectnew;User Id=sa;Password=villain;");
            string query = "insert into techperson(tname,temail,tmobile,tusername,tpassword,tgender)values('"+name+"','"+email+"','"+mobile+"','"+username+"','"+password+"','"+gender+"')";
            con.Open();
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.ExecuteNonQuery();
            Response.Write("<script>alert('Tech Person Added successfully')</script>");
        }
        catch(Exception ee)
        {
            ee.ToString();
        }
    }
}