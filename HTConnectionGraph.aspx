<%@ Page Title="" Language="C#" AutoEventWireup="true"
    CodeFile="HTConnectionGraph.aspx.cs" Inherits="HTConnectionGraph" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>New-Connection -
        <%=ApplicationName %>
        Haryana Bijli Vitran Nigam</title>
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
        <script src="Scripts/jquery-1.10.2.min.js" type="text/javascript"></script>
    <script src="Scripts/jqx-all.js" type="text/javascript"></script>
    <script defer="defer" src="themes/js/jquery.slimscroll.min.js"></script>
   

     <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
    
    <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
    
    <script src="bootstrap/js/bootstrap-tooltip.js" type="text/javascript"></script>
    <script type="text/javascript">
        (function (i, s, o, g, r, a, m) {
            i['GoogleAnalyticsObject'] = r; i[r] = i[r] || function () {
                (i[r].q = i[r].q || []).push(arguments)
            }, i[r].l = 1 * new Date(); a = s.createElement(o),
 m = s.getElementsByTagName(o)[0]; a.async = 1; a.src = g; m.parentNode.insertBefore(a, m)
        })(window, document, 'script', '//www.google-analytics.com/analytics.js', 'ga');

        ga('create', 'UA-5596104-18', '112.196.3.243');
        ga('send', 'pageview');

    </script>
    <style type="text/css">
        rect
        {
            /*width: 120px !important;
            height: 90px !important;*/
        }
        g
        {
            width: 120px !important;
            height: 90px !important;
        }
    </style>
     <link href="css/jqx.base.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .UPloadButton
        {
            /*background: linear-gradient(to bottom, #599BB3 5%, #408C99 100%) repeat scroll 0 0 #599BB3;*/
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-radius: 5px 5px 5px 5px;
            color: #FFFFFF;
            display: inline-block;
            font-family: Times New Roman,Sans-Serif,Verdana;
            font-size: 15px;
            font-weight: bold;
            padding: 10px 15px;
            text-decoration: none;
            text-shadow: 0 1px 0 #3D768A;
            width: 124px;
        }
         .UPloadButtonActive
        {
            /*background: linear-gradient(to bottom, #599BB3 5%, #408C99 100%) repeat scroll 0 0 #599BB3;*/
            background-image: linear-gradient(#87B87F, #87B87F) !important;
            background-repeat: repeat-x;
            border-radius: 5px 5px 5px 5px;
            color: #FFFFFF;
            display: inline-block;
            font-family: Times New Roman,Sans-Serif,Verdana;
            font-size: 15px;
            font-weight: bold;
            padding: 10px 15px;
            text-decoration: none;
            text-shadow: 0 1px 0 #3D768A;
            width: 124px;
            background-color:#87B87F;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>

   
     <div id="dvloading" style="display: none; height: 100%; position: fixed; width: 100%;
        z-index: 1000;">
        <div style="margin: 175px 0 0 705px;">
            <img src="bootstrap/img/processing.gif" />
            <strong>loading....</strong></div>
    </div>
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand"><a id="A1" href="ConnectionDashboard.aspx" class="white" style="text-decoration: none;">
                    <%=Logo%>
                    <%=ApplicationName%>
                    Haryana Bijli Vitran Nigam </a></small>
                <!--/.brand-->
                <ul class="nav ace-nav pull-right">
                    
                   <li><a href="ConnectionDashboard.aspx" class="success" id="A2">Back To New Connection</a> </li>
                    <li><a id="lnkUserLastLogin" href="javascript:void(0);" style="color: #FFF; font-size: 16px;
                        text-align: right;">Last Login : <span id="spnLastLogin" runat="server"></span></a>
                    </li>
                    <li class="light-blue user-profile"><a data-toggle="dropdown" href="javascript:void(0);"
                        class="user-menu dropdown-toggle">
                        <img class="nav-user-photo" src="themes/images/user.png" alt="Jason's Photo" />
                        <span id="user_info"><small>Welcome,</small>
                            <%=UserName%>
                        </span><i class="icon-caret-down"></i></a>
                        <ul class="pull-right dropdown-menu dropdown-yellow dropdown-caret dropdown-closer"
                            id="user_menu">
                        </ul>
                    </li>
                </ul>
                <!--/.w8-nav-->
            </div>
            <!--/.container-fluid-->
        </div>
        <!--/.navbar-inner-->
    </div>
    <div id="dvHiddenValues">
        <!-- Hidden Area -->
        <asp:HiddenField ID="hdnType" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnCircleCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnDivisionCode" ClientIDMode="Static" runat="server" />
        <asp:HiddenField ID="hdnSubDivisionCode" ClientIDMode="Static" runat="server" />
        <!-- End Hidden Area -->
    </div>

    <div>
        <div style="text-align: center; padding-left: 14px; margin: 20px 20px 10px;" class="alert-block alert-Msg">
            <span id="lblTile">New Connection Area</span>
        </div>
        <div style="float: left;">
            <asp:LinkButton ID="lnkHome" runat="server" Visible="false" Style="font-size: 25px;"
                Text="Home" OnClick="lnkHome_Click"></asp:LinkButton>
            <span id="space" runat="server" visible="false">-></span>
            <asp:LinkButton ID="lnkCircle" runat="server" Visible="false"></asp:LinkButton>
        </div>
    </div>
    <div style="clear: both;">
    </div>
    <hr />    
    <div>
        <div style="float: left; width: 95%;margin-left:20px;margin-right:20px;">
            <%=ConsumptionDefaulterSummary%>
        </div>
        <div style="clear: both; margin-bottom: 20px;">
        </div>
        <div id='jqxChart' style="width: 100%; height: 500px; float: left;margin-left:20px;margin-right:20px;">
        </div>
        <input type="hidden" runat="server" id="hdnSubdivision" value="0" />
        <input type="hidden" runat="server" id="hdnNext" value="0" />
        <asp:DropDownList ID="ddlCircle" runat="server" Style="display: none;">
        </asp:DropDownList>
    </div>
    </form>
 


    <script type="text/javascript">
        $(document).ready(function () {
           $("#slimScrollDiv").removeAttr('height');
           var lihtml = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlMD = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlDivision = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            var lihtmlSubDivision = '<li><a href="login.aspx"><i class="icon-off"></i>Logout </a></li>';
            // Remove Welcome Links Based on Roles
            if ($('#hdnType').val() == "3") {
                $('ul#user_menu').html(lihtmlSubDivision);
              //  $('#lnkHome').prop('href', 'ConnectionDashBoard.aspx');
              //  $('#btnBackMIS').prop('href', 'ConnectionDashBoard.aspx');
                
            }
            else if ($('#hdnType').val() == "2" || $('#hdnType').val() == "15") {
                $('ul#user_menu').html(lihtmlMD);
            }
            else if ($('#hdnType').val() == "4") {
                $('ul#user_menu').html(lihtml);
            }
            else if (($('#hdnType').val() == "4" || $('#hdnType').val() == "5")) {
                $('ul#user_menu').html(lihtmlDivision);
            }

               $("#HTConnecitonGraph").removeClass("UPloadButton");
                $("#HTConnecitonGraph").addClass("UPloadButtonActive");

//                $('#dvDefaulterDetail').slimScroll({
//                height: '500px'
//            });
                      var sampleData= <%=HtConnection %>;
           
            var settings = {
                title: "New Connection",
                description: "(In this Graph Represent All Apply,Approved and Rejected Connection for New Connection.)",
                enableAnimations: true,
                showLegend: true,
                padding: { left: 5, top: 5, right: 5, bottom: 5 },
                titlePadding: { left: 90, top: 0, right: 0, bottom: 10 },
                source: sampleData,
                categoryAxis:
                    {
                        dataField: 'City',
                        valuesOnTicks: false,
                        textRotationAngle:45
                    },
                colorScheme: 'scheme02',
                showToolTips: true,
                seriesGroups:
                    [
                        {
                            type: 'column',
                            columnsGapPercent: 50,
                            seriesGapPercent: 0,
                            valueAxis:
                            {
                                displayValueAxis: true,
                             unitInterval: 100,
                                minValue: 0,
                                maxValue: <%=MaximumConnection %>,
                                axisSize: 'auto',
                                tickMarksColor: '#888888',
                                description: 'New Connection'
                            },

                            click: myEventHandler,
                            series: [
                                    { dataField: 'ToatlCon', displayText: 'Applied Connection' },
                                    //{ dataField: 'NewConnection', displayText: 'Document Uploded' },
                                    { dataField: 'ApproveCon', displayText: 'Released Connection' },
                                    { dataField: 'RejectCon', displayText: 'Rejected Connection' }

                                ]
                        }
                    ]
            };
      

            function myEventHandler(e) {
                var eventData = '<div><b>Last Event: </b>' + e.event + '<b>, DataField: </b>' + e.serie.dataField + '<b>, Text: </b>' + e.serie.dataField + '<b>, Value: </b>' + e.elementValue + "</div>";
             
                if(<%= CircleName %>!="SubDivision" && <%= CircleName %>!="Category")
                {
                __doPostBack('Click', '' + e.elementIndex + '');
                }              
            };

            $('#jqxChart').jqxChart(settings);

        });

        // Toggle Function
        function  ToggleSlow(){
            
        }
    </script>


    </body>


    </html>
   

