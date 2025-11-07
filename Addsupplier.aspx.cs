using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
public partial class Addsupplier : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        String cs = ConfigurationManager.ConnectionStrings["cms"].ConnectionString;
        SqlConnection con = new SqlConnection(cs);
        String qry = "select count(pid) from supplier";
        SqlCommand cmd = new SqlCommand(qry, con);
        con.Open();
        using (SqlDataReader rd = cmd.ExecuteReader())
        {
            if (rd.Read())
            {
                String value = rd[0].ToString();
                int pid = int.Parse(value);
                pid = pid + 1;
                TextBox1.Text = pid.ToString();
            }
        }
        con.Close();
        /*
        
        try
        {
            String pid = DropDownList1.ToString();
            SqlConnection con1 = new SqlConnection(@"Data Source=shiva;Initial Catalog=projectnew;User Id=sa;Password=villain;");
            String sql = "select * from product where pid ='" + pid + "'";
            SqlCommand cmd1 = new SqlCommand(sql, con1);
            con.Open();
            SqlDataReader rd = cmd1.ExecuteReader(); // 

            if (rd.Read())
            {
                
                TextBox6.Text = rd["pname"].ToString();
            }


        }
        catch (Exception ee)
        {
            ee.ToString();
        }
        */
    }

    protected void Button1_Click(object sender, EventArgs e)
    {

        string cs2 = ConfigurationManager.ConnectionStrings["cms"].ConnectionString;
        SqlConnection con2 = new SqlConnection(cs2);
        con2.Open();
        String pid = DropDownList1.Text;
        String sid = TextBox1.Text;
        string sname = TextBox2.Text;
       
        string sdate = TextBox3.Text;
        string slocation = TextBox4.Text;
        string samount = TextBox5.Text;

        //con2.Open();
        SqlCommand cmd = new SqlCommand("INSERT INTO [supplier] (pid,sid,sname,sdate,slocation,samount) values(@first,@last,@email,@pass,@type,@type1)", con2);
        cmd.Parameters.AddWithValue("@first", pid);
        cmd.Parameters.AddWithValue("@last", sid);
        cmd.Parameters.AddWithValue("@email", sname);
        cmd.Parameters.AddWithValue("@pass", sdate);
        cmd.Parameters.AddWithValue("@type", slocation);
        cmd.Parameters.AddWithValue("@type1", samount);
        cmd.ExecuteNonQuery();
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
}