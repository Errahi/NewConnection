<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Feedback.aspx.cs" Inherits="Feedback" %>

<%@ Register Assembly="AT.Web.UI.Controls" Namespace="AT.Web.UI.Controls" TagPrefix="at" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>Consumer FeedBack - Dakshin Haryana Bijli Vitran Nigam</title>
    <meta name="description" content="This is page-header (.page-header &gt; h1)" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <!--basic styles-->
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="themes/font-awesome/css/font-awesome.min.css" />
    <!--[if IE 7]>
		  <link rel="stylesheet" href="themes/font-awesome/css/font-awesome-ie7.min.css" />
		<![endif]-->
    <!--page specific plugin styles-->
    <link rel="stylesheet" href="themes/css/prettify.css" />
    <!--fonts-->
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />
    
    
    <style type="text/css">
        rect
        {
            width: 120px !important;
            height: 90px !important;
        }
        g
        {
            width: 120px !important;
            height: 90px !important;
        }
        
        input, textarea, .uneditable-input
        {
            width: 415px;
        }
            input[type=radio] { width: 13px;    height: 13px;margin: 0px;
            }
        .radioclass {padding-left: 15px;padding-right: 20px;display: inline-flex;
                                    }                                  .radioclass label {
                                padding-left: 30px;    }
                                                                       
        @media screen and (min-width: 800px) {
            .conmob {
                display: inline-flex;
            }
        }
        @media screen and (max-width: 800px) {
  .conmob {display: block;
        }
}
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand"><a id="lnkHome" href="#" class="white"
                    style="text-decoration: none;">
                    <img src="bootstrap/img/dhbvn_small.png" alt=""/>
                    
                   &nbsp;&nbsp;&nbsp;&nbsp; Dakshin Haryana Bijli Vitran Nigam </a></small>
                
            </div>
            <!--/.container-fluid-->
        </div>
        <!--/.navbar-inner-->
    </div>
    
    <!--/.page-header-->
    <div class="row-fluid">
        <div id="dvWholeDetail" style="padding: 10px 100px 0px 100px">
            <table id="Table1" class="table table-bordered table-condensed">
                <tbody>
                    <tr class="success">
                        <td colspan="5">
                            <h1 style="text-align: center;">
                                CONSUMER FEEDBACK</h1>
                        </td>
                    </tr>
                    <tr>
                        <td style="">
                            <div style="">
                            <center>    
                        <h3 style="">  Reference Application no:- <asp:Label ID="lblApplicationNo" runat="server" Text=""></asp:Label>
                         on Dated:- <asp:Label ID="lblDated" runat="server" Text=""></asp:Label></h3>
                                </center>
                                <p style="font-size:18px;">Your above application for <b><asp:Label ID="lblTitle" runat="server" Text=""></asp:Label></b>  has been  
                                    <b><asp:Label ID="lblRemarks" runat="server" Text=""></asp:Label></b> on dated 
                                    <b><asp:Label ID="lblDeliveredDate" runat="server" Text=""></asp:Label></b>. 
                                    For more details, Please <a onclick="searchapplication();">click here </a> </p>
                                <%--<p><b>Title:-</b> </p>
                                <p><b>Category:-</b> <asp:Label ID="lblCategory" runat="server" Text=""></asp:Label></p>
                                <p><b>Status:-</b> </p>
                                <p>Kindly provide your valuable feedback.</p>--%>

                                </div>
                                
                        </td>
                    </tr>
                    <tr><td><asp:Label ID="Label2" runat="server" Text=""></asp:Label></td></tr>
                    <tr class="success">
                        <td class="bolder"  style="padding: 15px 0 15px 10px;">
                            <span style="font-size: 16px; font-weight: bold; ">How would you rate the service provided to you?
                                    <br/><br/>
                                        आप को दिए गए समर्थन का आप कैसे रेट करेंगे ?</span>
                        </td>
                        </tr>
                    <tr>
                        <td style="padding: 15px 0 15px 10px;"> 
                            <asp:RadioButton ID="RadioButton1" runat="server" CssClass="radioclass" GroupName="Q1" Text="Excellent / उत्कृष्ट" style=""/>
                            <asp:RadioButton ID="RadioButton2" runat="server"  CssClass="radioclass" GroupName="Q1"  Text="Very Good / बहुत अच्छा"  style=""/>
                            <asp:RadioButton ID="RadioButton3" runat="server"  CssClass="radioclass" GroupName="Q1"  Text="Good / अच्छा"  style=""/>
                            <asp:RadioButton ID="RadioButton4" runat="server"  CssClass="radioclass" GroupName="Q1"  Text="Average / औसत"  style=""/>
                            <asp:RadioButton ID="RadioButton5" runat="server"  CssClass="radioclass" GroupName="Q1"  Text="Unsatisfactory / असंतोषजनक"  style=""/>
                        </td>
                    </tr>
                    <tr class="success">
                        <td style="padding: 15px 0 15px 10px;">
                            <label class="" style="font-size: 16px; font-weight: bold; ">
                                        Your Review | सुझाव 
                                    </label>
                            </td>
                        </tr>
                    <tr>
                        <td style="padding: 15px 0 15px 10px;">
                            <asp:TextBox ID="txtReview" runat="server" Rows="5" MaxLength="2000" TextMode="MultiLine" Style="width:98%" placeholder="Enter review discription"></asp:TextBox>
                            </td>
                        </tr>
                    <tr>
                        <td>
                            <center>
                            <asp:Button ID="Button1" runat="server" Text="Submit" class="btn btn-success" OnClick="Button1_click" />
                                </center>
                        </td>

                    </tr>
                    
                </tbody>
            </table>
        </div>
        <br />
        <br />
    </div>
    <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    <link href="Scripts/toastr/toastr.css" rel="stylesheet" type="text/css" />
    <script src="Scripts/toastr/toastr.min.js" type="text/javascript"></script>

    <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
    <script type="text/javascript" src="https://www.google.com/jsapi"></script>
    <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
        <script src="Scripts/aes.js" type="text/javascript"></script>
    <script>
        function searchapplication() {
            var OriginalID = $('#lblApplicationNo').text();
                    var key = CryptoJS.enc.Utf8.parse('8080808080808080');
                    var iv = CryptoJS.enc.Utf8.parse('8080808080808080');
                    var QueryStringAppNo = 'Type=1&ApplicationNo=' + OriginalID + '&t=uh';
                    var encryptedApplicationNumber = CryptoJS.AES.encrypt(CryptoJS.enc.Utf8.parse(QueryStringAppNo), key,
                                {
                                    keySize: 128 / 8,
                                    iv: iv,
                                    mode: CryptoJS.mode.CBC,
                                    padding: CryptoJS.pad.Pkcs7
                                });
                    window.location.href = 'GeneralConsumerTracking.aspx?' + encryptedApplicationNumber;
        }

    </script>
    
    </form>
</body>
</html>
