using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security.Cryptography;
using System.Text;

public partial class OnlineApplyNewCon : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        Response.Cache.SetExpires(DateTime.UtcNow.AddMinutes(-1));
        Response.Cache.SetCacheability(HttpCacheability.NoCache);
        Response.Cache.SetNoStore();


        if (Request.QueryString["ApnaCSC"] != null)
        {
            string url = Decrypt3DES(Convert.ToString(Request.QueryString["ApnaCSC"]), "UhDh@cSc");
            string[] nexllevel = url.Split('&');
            string[] nexllevel1 = nexllevel[0].Split('=');
            Session["vid"] = nexllevel1[1];
            hdVid.Value = Convert.ToString(Session["vid"]);
        }
        if (Request.Form["Name"] == null)
        {


        }
        else
        {
            string Name = Request.Form["Name"].ToString();
            
          //  string type = Request.Form["type"].ToString();
           
            inpApplicantName.Value = Name;

          
           
        }
        if (Request.Form["email_address"] == null)
        {


        }
        else
        {
            string EmailId = Request.Form["email_address"].ToString();
            inpEmailID.Value = EmailId;
        }
        if (Request.Form["mobile_no"] == null)
        {


        }
        else
        {
            string MobileNumber = Request.Form["mobile_no"].ToString();
            txtTelephonePermanent.Value = MobileNumber;
        }


        if (Request.QueryString["UserType"] != null)
        {
            hdnUserType.Value = Convert.ToString(Request.QueryString["UserType"].ToString());
        }
        else
        {
            hdnUserType.Value = "0";
        }
        
    }
    public string Decrypt3DES(string autoLoginParameterValue, string PrivateKey)
    {
        DESCryptoServiceProvider DES = new DESCryptoServiceProvider();
        DES.Key = Encoding.UTF8.GetBytes(PrivateKey); DES.Mode = CipherMode.ECB;
        DES.Padding = PaddingMode.Zeros; ICryptoTransform DESDecrypt = DES.CreateDecryptor();
        byte[] Buffer = Convert.FromBase64String(autoLoginParameterValue);
        return UTF8Encoding.UTF8.GetString(DESDecrypt.TransformFinalBlock(Buffer, 0, Buffer.Length));
    }  
}