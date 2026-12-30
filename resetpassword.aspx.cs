using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net.NetworkInformation;
using System.Net;
using System.IO;
using Microsoft.ApplicationBlocks.Data;
using System.Collections.Specialized;
using System.Web.Services;

public partial class resetpassword : System.Web.UI.Page
{

    string ConnStr = ConfigurationManager.ConnectionStrings["cnnew"].ToString();
    SqlConnection Con;
    string response = string.Empty;  
    static String message = "";
    static string MobileNo = "";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {

            MobilePanel.Visible = true;
            OTPPanel.Visible = false;
            ResetPasswordPanel.Visible = false;
            FinalPanel.Visible = false;

        }

        //lblOTP.Text = string.Empty;
        lblResetPass.Text = string.Empty;        

    }

    public static string GenerateOTP()
    {
        string OTP = string.Empty;
        Random r = new Random();
        int k = r.Next(1001, 999999);
        OTP = k.ToString();
        return OTP;
        
    }

    protected void CheckUser_click(object sender, EventArgs e)
    {
        string status = UserVerify(txtMobile.Text.Trim());
        string NewGeneratedOTP = GenerateOTP();
        Con = new SqlConnection(ConnStr);
        try
        {
            if (status == "1")
            {
                    string mobileno = txtMobile.Text.Trim();
                    SqlParameter[] Params = {

                                          new SqlParameter("@UserName",mobileno),
                                          new SqlParameter("@OTP",NewGeneratedOTP)
                                         };

                    if (Con.State == ConnectionState.Broken || Con.State == ConnectionState.Closed)
                    Con.Open();

                    DataSet ds = SqlHelper.ExecuteDataset(Con, CommandType.StoredProcedure, "resetpassUpdateOTP", Params);
                    Con.Close();

                    if (ds.Tables[0].Rows[0]["t"].ToString() =="1")
                    {
                        string ResultAuthTicket12 = "";
                        message = "OTP for resetting the password of Online Portal is " + NewGeneratedOTP + ". DHBVN";

                        using (WebClient client = new WebClient())
                        {

                            var StringURL = "https://japi.instaalerts.zone/httpapi/QueryStringReceiver";
                            NameValueCollection vals2 = new NameValueCollection();
                            vals2.Add("ver", "1.0");
                            vals2.Add("key", "4CrcciBBuvfcNOCp8xXlMQ==");
                            vals2.Add("encrpt", "0");
                            vals2.Add("dest", "91" + txtMobile.Text);
                            vals2.Add("send", "DHBVNL");
                            vals2.Add("dlt_entity_id", "1101645150000023259");
                            vals2.Add("text", message);

                            byte[] response12 = client.UploadValues(StringURL, "POST", vals2);
                            ResultAuthTicket12 = System.Text.Encoding.UTF8.GetString(response12);
                        }
                        string[] multiArray = ResultAuthTicket12.Split(new Char[] { '&', '=' });
                        string statuscode = multiArray[3].ToString().Trim();

                    if (statuscode == "200")
                        {
                            MobilePanel.Visible = false;
                            OTPPanel.Visible = true;
                            ResetPasswordPanel.Visible = false;
                            FinalPanel.Visible = false;
                            lblOTP.Text = "Please enter OTP send on your registered mobile no ****"+ mobileno.Substring(mobileno.Length-4);
                            lblOTP.ForeColor = System.Drawing.Color.BlueViolet;
                        }

                    }
            }
            else
            {
                txtMobile.Focus();
                lblUserName.Text = "Mobile number is not registered ";
                lblUserName.ForeColor = System.Drawing.Color.Red;

            }
        }

        catch (Exception ex)
        {
            if (Con.State == ConnectionState.Open)
            {
                Con.Close();
            }
            ex.ToString();
        }

        finally
        {
            if (Con.State == ConnectionState.Open)
            {
                Con.Close();
            }
        }


    }

    protected void VerifyOTP_click(object sender, EventArgs e)
    {
        Con = new SqlConnection(ConnStr);
      
        try
        {
            if (txtOTP.Text.Trim() != "" || txtOTP.Text != System.String.Empty)
            {
                DataSet ds = new DataSet();
                string Resultdata = string.Empty;

                if (Con.State == ConnectionState.Broken || Con.State == ConnectionState.Closed)
                    Con.Open();

                SqlParameter[] Params =
                                          {
                                              new SqlParameter("@UserName",txtMobile.Text),
                                              new SqlParameter("@OTP",txtOTP.Text)
                                    };

              ds = Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteDataset(Con, CommandType.StoredProcedure, "VerifyOTPresetpass", Params);
              if (Con.State == ConnectionState.Open)
              {
                  Con.Close();
              }
               
                    if (ds.Tables[0].Rows[0]["t"].ToString() =="1")
                    {
                        MobilePanel.Visible = false;
                        OTPPanel.Visible = false;
                        ResetPasswordPanel.Visible = true;
                        FinalPanel.Visible = false;
                    }

                    else
                    {
                        lblOTP.Text = "Please enter OTP received on registered mobile no  ****" + MobileNo.Substring(MobileNo.Length - 4);
                        lblOTP.ForeColor = System.Drawing.Color.Red;
                    }
                
              
            }

            else
            {

                lblOTP.Text = lblOTP.Text = "Please enter OTP received on registered mobile no  ****" + MobileNo.Substring(MobileNo.Length - 4);
                lblOTP.ForeColor = System.Drawing.Color.Red;
            }

        }

        catch (Exception ex)
        {
            if (Con.State == ConnectionState.Open)
            {
                Con.Close();
            }
            ex.ToString();

        }

        finally
        {
            if (Con.State == ConnectionState.Open)
            {
                Con.Close();
            }
        }
    }


    protected void passwordReset_click(object sender, EventArgs e)
    {
        Con = new SqlConnection(ConnStr);

        try
        {
            if (txtNewPass.Text == txtConfirmPass.Text)
            {
                DataSet ds = new DataSet();
                string Resultdata = string.Empty;

                
                if (Con.State == ConnectionState.Broken || Con.State == ConnectionState.Closed)
                    Con.Open();


                SqlParameter[] Params =
                                          {
                                              new SqlParameter("@UserName",txtMobile.Text),
                                              new SqlParameter("@Password",txtNewPass.Text)
                                    };

                ds = SqlHelper.ExecuteDataset(Con, CommandType.StoredProcedure, "SP_ResetPass", Params);
                if (Con.State == ConnectionState.Open)
                {
                    Con.Close();
                }
                if (ds.Tables[0].Rows.Count > 0)
                {
                    if (ds.Tables[0].Rows[0]["ret"].ToString() == "1")
                    {
                        MobilePanel.Visible = false;
                        OTPPanel.Visible = false;
                        ResetPasswordPanel.Visible = false;
                        FinalPanel.Visible = true;
                        lblSuccess.Text = "Password updated successfully";
                        lblSuccess.ForeColor = System.Drawing.Color.Green;
                     
                    }

                    else
                    {

                        lblResetPass.Text = "Password not updated";
                        lblResetPass.ForeColor = System.Drawing.Color.Red;
                    }
                }
            }

            else
            {
                lblResetPass.Text = "New password and Confirm password should be same";
                lblResetPass.ForeColor = System.Drawing.Color.Red;
            }
        }

        catch (Exception ex)
        {
            if (Con.State == ConnectionState.Open)
            {
                Con.Close();
            }
            ex.ToString();
        }
        finally
        {
            if (Con.State == ConnectionState.Open)
            {
                Con.Close();
            }
        }

    }

    public string UserVerify(string username)

    {
        string status = "0";
        Con = new SqlConnection(ConnStr);
        try
        {
            
            if (username != null || username != System.String.Empty)
            {
                                
                if (Con.State == ConnectionState.Broken || Con.State == ConnectionState.Closed)
                Con.Open();

                SqlParameter[] Param =
                     {

                         new SqlParameter("@UserName",username)
                     };

             DataSet ds = SqlHelper.ExecuteDataset(Con, CommandType.StoredProcedure, "resetPassMobilecheck", Param);
             Con.Close();

                if (ds.Tables[0].Rows[0]["t"].ToString()=="1")

                {
                        status = "1";
                    
                }

               else
                {
                    txtMobile.Focus();
                    lblUserName.Text = "Mobile number is not registered ";
                    lblUserName.ForeColor = System.Drawing.Color.Red;
                }
               
            }     
        }

        catch (Exception ex)
        {
            if (Con.State == ConnectionState.Open)
            {
                Con.Close();
            }
            ex.ToString();
        }

        finally
        {
            if (Con.State == ConnectionState.Open)
            {
                Con.Close();
            }
        }

        //return MobileNo;
        return status;
    }
    [WebMethod]
    public static string DecryptHashPassword(string Password)
    {
        Base obj = new Base();
        string epassword = string.Empty;
        epassword = obj.Encrypt(Password);
        return epassword;
    }

}