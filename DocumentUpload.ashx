<%@ WebHandler Language="C#" Class="DocumentUpload" %>


using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Net;

public class DocumentUpload : IHttpHandler
{
    bool flag = false;
    string values="";
    public void ProcessRequest(HttpContext context)
    {
        using (var reader = new StreamReader(context.Request.InputStream))
        {
            // This will equal to "charset = UTF-8 & param1 = val1 & param2 = val2 & param3 = val3 & param4 = val4"
            values = reader.ReadToEnd();
        }

        string[] val = values.Split(',');
        string[] val1 = values.Split(',');
        
        var value1 = context.Request.Form.AllKeys[0];
        var value2 = context.Request.Form["doc_id"];
        var value3 = context.Request.Form["doc_url"];

       // var value1 = context.Request.QueryString["user_ref"];
        
        
        
        //context.Response.ContentType = "text/plain";
        //// Get Image
        ////String image = context.Request.Form["result"];
        ////image = image.Substring(image.IndexOf(',') + 1);
        //byte[] lnBuffer;
        //byte[] lnFile;
        //String serverPath = "";
        //HttpWebRequest lxRequest = (HttpWebRequest)WebRequest.Create("http://112.196.3.254/ApplicationForm/Apply/Photo/34932/anuj.jpg");
        //using (HttpWebResponse lxResponse = (HttpWebResponse)lxRequest.GetResponse())
        //{
        //    using (BinaryReader lxBR = new BinaryReader(lxResponse.GetResponseStream()))
        //    {
        //        using (MemoryStream lxMS = new MemoryStream())
        //        {
        //            lnBuffer = lxBR.ReadBytes(1024);
        //            while (lnBuffer.Length > 0)
        //            {
        //                lxMS.Write(lnBuffer, 0, lnBuffer.Length);
        //                lnBuffer = lxBR.ReadBytes(1024);
        //            }
        //            lnFile = new byte[(int)lxMS.Length];
        //            lxMS.Position = 0;
        //            lxMS.Read(lnFile, 0, lnFile.Length);
        //        }
        //    }
        //}
        //serverPath = HttpContext.Current.Server.MapPath("~/Apply/Document/"+"34891.jpg");
        //using (System.IO.FileStream lxFS = new FileStream(serverPath, FileMode.Create))
        //{
        //    lxFS.Write(lnFile, 0, lnFile.Length);
        //}
        
    }

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }


  public string ConvertStringArrayToString(string[] array)
    {
        //
        // Concatenate all the elements into a StringBuilder.
        //
        System.Text.StringBuilder strinbuilder = new System.Text.StringBuilder();
        foreach (string value in array)
        {
            strinbuilder.Append(value);
            strinbuilder.Append(' ');
        }
        return strinbuilder.ToString();
    }


}