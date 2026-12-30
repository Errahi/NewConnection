
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {


        if (!this.IsPostBack)
        {
            string constr = ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString;
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT fsUserName,fsPassword FROM tblLogin"))
                {
                    cmd.Connection = con;
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        SqlCommand cmd1  = new SqlCommand();
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        if (dt.Rows.Count > 0)
                        {
                            for (int i = 0; i < dt.Rows.Count; i++)
                            {
                                if (con.State == ConnectionState.Closed) {
                                    con.Open();
                                }
                                
                                string UserName = dt.Rows[i]["fsUserName"].ToString();
                                string EncryptedPassword = DecryptHashPassword(dt.Rows[i]["fsPassword"].ToString());
                                string Password = EncryptedPassword;
                                string insertQuery = @"INSERT INTO tblEncryptedPassword (fsUserName,fsPassword) VALUES " +
                                   "(@Username,@Password)";
                                cmd1 = new SqlCommand(insertQuery, con);
                                cmd1.Parameters.Add(new SqlParameter("@Username", UserName));
                                cmd1.Parameters.Add(new SqlParameter("@Password", Password));

                                cmd1.CommandType = CommandType.Text;
                                cmd1.ExecuteNonQuery();

                            }

                            con.Close();
                        }
                    }
                }
            }
        }


    }

    public string DecryptHashPassword(string Password)
    {
        Base obj = new Base();
        string epassword = string.Empty;
        epassword = obj.Encrypt(Password);
        return epassword;
    }
}



