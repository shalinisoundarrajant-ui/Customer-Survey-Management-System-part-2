using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.IO;
using System.Net;
using System.Net.Mail;
public partial class Customer : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

   

    protected void SignUp(object sender, EventArgs e)
    {
        try
        {
            String Username = TextBox1.Text;
            String password = TextBox2.Text;
            String mob = TextBox3.Text;
            String em = TextBox4.Text;
            SqlConnection con = new SqlConnection(@"Data Source=DESKTOP-VRAF8AB;Initial Catalog=projectnew;User Id=sa;Password=villain;");
            String sql = "insert into customer(username,password,mobile,email)values('" + Username + "','" + password + "','" + mob + "','" + em + "')";
            SqlCommand cmd = new SqlCommand(sql, con);
            con.Open();
            cmd.ExecuteNonQuery();
            string to = em; //To address    
            string from = "shivame2011@gmail.com"; //From address    
            MailMessage message = new MailMessage(from, to);

            string mailbody = "Hello !! Customer You Have Successfully Registered";
            message.Subject = "Confirmation mail";
            message.Body = mailbody;
            //message.BodyEncoding = Encoding.UTF8;
            message.IsBodyHtml = true;
            SmtpClient client = new SmtpClient("smtp.gmail.com", 587); //Gmail smtp  587  // simple mail transfer protocol API ( Application programming interface ) 
            System.Net.NetworkCredential basicCredential1 = new
            System.Net.NetworkCredential("shivame2011@gmail.com", "Ihavenorules");
            client.EnableSsl = true;            // SSL ( secure socket Layer )  TSL ( Transport Layer Security )
            client.UseDefaultCredentials = false;
            client.Credentials = basicCredential1;
            try
            {
                client.Send(message);
            }

            catch (Exception ex)
            {
                throw ex;
            }

        }
        catch (Exception ee)
        {
            ee.ToString();
        }
      

    }

    protected void SignIn(object sender, EventArgs e)
    {
        try
        {
            String Username = TextBox5.Text;
            String password = TextBox6.Text;
            SqlConnection con = new SqlConnection(@"Data Source=DESKTOP-OEJG3PD\SQLEXPRESS;Initial Catalog=projectnew;User Id=sa;Password=villain;");
            String sql = "select * from customer where username='"+Username+"' and password='"+password+"'";
            SqlCommand cmd = new SqlCommand(sql, con);
            con.Open();
            SqlDataReader rd = cmd.ExecuteReader();
            if(rd.Read())
            {
                Response.Redirect("CustomerDashboard.aspx");
            }
            else
            {
                Response.Redirect("Customer.aspx");
            }


        }
        catch(Exception ee)
        {
            ee.ToString();
        }
    }
}