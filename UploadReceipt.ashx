<%@ WebHandler Language="C#" Class="UploadReceipt" %>


using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Net;

public class UploadReceipt : IHttpHandler {
    bool flag = false;
    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "text/plain";
        // Get Image
        //String image = context.Request.Form["result"];
        //image = image.Substring(image.IndexOf(',') + 1);
        byte[] lnBuffer;
        byte[] lnFile;
        String serverPath = "";
        HttpWebRequest lxRequest = (HttpWebRequest)WebRequest.Create("http://econnection.dhbvn.org.in/ApplicationForm/ApplyNew/Photo/34932/anuj.jpg");
        using (HttpWebResponse lxResponse = (HttpWebResponse)lxRequest.GetResponse())
        {
            using (BinaryReader lxBR = new BinaryReader(lxResponse.GetResponseStream()))
            {
                using (MemoryStream lxMS = new MemoryStream())
                {
                    lnBuffer = lxBR.ReadBytes(1024);
                    while (lnBuffer.Length > 0)
                    {
                        lxMS.Write(lnBuffer, 0, lnBuffer.Length);
                        lnBuffer = lxBR.ReadBytes(1024);
                    }
                    lnFile = new byte[(int)lxMS.Length];
                    lxMS.Position = 0;
                    lxMS.Read(lnFile, 0, lnFile.Length);
                }
            }
        }
        serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/Document/"+"34891.jpg");
        using (System.IO.FileStream lxFS = new FileStream(serverPath, FileMode.Create))
        {
            lxFS.Write(lnFile, 0, lnFile.Length);
        }
        
    }

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }

}