<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeFile="BillingInstruction.aspx.cs"
    Inherits="BillingInstruction" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>Search Consumer Detail - Uttar Haryana Bijli Vitran Nigam</title>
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
    <link href="jqchart/css/jquery.jqChart.css" rel="stylesheet" type="text/css" />
    <link href="jqchart/css/jquery.jqRangeSlider.css" rel="stylesheet" type="text/css" />
    <link href="jqchart/themes/smoothness/jquery-ui-1.8.21.css" rel="stylesheet" type="text/css" />
    <style>
        .btnlogin
        {
            width: 150px;
            cursor: pointer;
            background: rgb(61, 157, 179);
            padding: 8px 5px;
            font-family: 'BebasNeueRegular' , 'Arial Narrow' ,Arial,sans-serif;
            color: #fff;
            font-size: 24px;
            border: 1px solid rgb(28, 108, 122);
            margin-bottom: 10px;
            text-shadow: 0 1px 1px rgba(0, 0, 0, 0.5);
            -webkit-border-radius: 3px;
            -moz-border-radius: 3px;
            border-radius: 3px;
            -webkit-box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            -moz-box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            -webkit-transition: all 0.2s linear;
            -moz-transition: all 0.2s linear;
            -o-transition: all 0.2s linear;
            transition: all 0.2s linear;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" style="margin-left: 10px; margin-right: 10px;">
    <div class="row-fluid">
        <!--PAGE CONTENT BEGINS HERE-->
        <div style="text-align: center; padding-bottom: 30px; padding-top: 2px;" class="alert-block alert-Msg">
            <span style="margin-left: 4px;" id="lblTile">Billing Instruction</span>
        </div>
        <div id="dvDetail" style="height: 52px; margin-top: 2px;" class="alert-success">
            <%--<div style="float: left; width: 157px; vertical-align: top;">
                <a href="javascript:void(0);" id="help">
                    <img style="width: 50px;" src="DownloadFile/question1.png" class='click' alt="Help"
                        title="Help" />Help</a>
                      
            </div>--%>
            <div style="float: left; width: 204px; vertical-align: top;">
                <a href="DownloadFile/SampleFile.rar">
                    <img style="width: 50px;" src="DownloadFile/text_x_generic.png" alt="Download Sample Text File"
                        title="Download Sample Text File" />Download Sample File</a>
            </div>
            <div style="float: left; width: 204px; vertical-align: top;">
                <a href="DownloadFile/HBVNSampledatastructure.xlsx">
                    <img style="width: 50px;" src="DownloadFile/excel.png" alt="Download Data Structure in Excel"
                        title="Download Data Structure in Excel" />Download Data Structue</a>
            </div>
        </div>
        <div style="margin-top: 20px;">
            <p>
                <strong style="font-size: 16px; font-family: Verdana,Sans-Serif;">Category:</strong><span
                    style="margin-left: 10px; font-size: 15px; font-family: Verdana,Sans-Serif; font-variant: normal;">Category
                    is the type of file in which you upload the file. There are many types of Category.
                    If you choose any category and this category not found in text file then error Occur.
                    So Please Select any category carefully according to your file.</span></p>
            <p>
                <strong style="font-size: 16px; font-family: Verdana,Sans-Serif;">Session:</strong>
                <span style="margin-left: 10px; font-size: 15px; font-family: Verdana,Sans-Serif;
                    font-variant: normal;">Session is the period in which you upload the file. It indicate
                    that which file belongs to which session and it help us to manage file. Session
                    start April to March exp(April-2013 to March-2014) thats why Choose Session Carefully.</span></p>
            <p>
                <strong style="font-size: 16px; font-family: Verdana,Sans-Serif;">Group :</strong><span
                    style="margin-left: 10px; font-size: 15px; font-family: Verdana,Sans-Serif; font-variant: normal;">
                    Group is the sub area type.We create a big area in small-small sub areas thats called
                    Group.It help us to filter the record sub area wise. If your group is not match
                    with file group then you will found some error. So Please choose group carefully.</span></p>
            <p>
                <strong style="font-size: 16px; font-family: Verdana,Sans-Serif;">Cycle :</strong><span
                    style="margin-left: 10px; font-size: 15px; font-family: Verdana,Sans-Serif; font-variant: normal;">
                    Cycle is used for period in which we receive bill there are some places we calculate
                    bill two month wise and in some places we calculate the bill monthly wise.<br />
                    Cycles will be change according to category for DS/NDS cycle will be 1-6 and for
                    other category cycle will be 1-12.So please choose Cycle according to category.
                </span>
            </p>
            <p>
                <strong style="font-size: 16px; font-family: Verdana,Sans-Serif;">What is your current
                    Cycle:</strong><span style="margin-left: 10px; font-size: 15px; font-family: Verdana,Sans-Serif;
                        font-variant: normal;"> Cycle start from April to March.For DS/NDS Apr/May cycle
                        will be 1, June/July cycle will be 2, and so on till 6. For other category for Apr
                        will be cycle 1,May will be cycle 2 and son on till 12.</span></p>
        </div>
        <p style="margin-top: 25px;">
            <a style="text-decoration: none;" href="Login.aspx" class="btnlogin">Back to Login</a>
        </p>
    </div>
    </form>
</body>
</html>
