<%@ Page Title="" Language="C#" MasterPageFile="~/ReportMaster.master" AutoEventWireup="true"
    CodeFile="ExceptionArea.aspx.cs" Inherits="ExceptionArea" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
    <div>
        <div style="text-align: left; padding-left: 14px; margin-bottom: 20px;" class="alert-block alert-Msg">
            <span id="lblTile">Exception Area</span>
        </div>
        <div style="float: left;">
            <asp:LinkButton ID="lnkHome" runat="server" Visible="false" Style="font-size: 25px;"
                Text="Home" OnClick="lnkHome_Click"></asp:LinkButton>
            <span id="space" runat="server" visible="false">-></span>
            <asp:LinkButton ID="lnkCircle" runat="server" Visible="false" OnClick="lnkCircle_Click"></asp:LinkButton>
        </div>
    </div>
    <div style="clear: both;">
    </div>
    <hr />
    <div>
        <div style="float: left; padding-bottom: 0.5%;">
<a href="ExceptionArea.aspx" class="UPloadButton" id="ExceptionArea" style="margin-left: 5px; color: #fff;">
                Exception Area</a> <a id="ConsumptionDefaulterArea" href="ConsumptionDefaulterArea.aspx" class="UPloadButton" style="margin-left: 5px;
                    color: #fff;">Consumption Area</a> <a id="PerformanceArea" href="PerformanceAreaPage.aspx" class="UPloadButton"
                        style="margin-left: 5px; color: #fff;">Performance Area</a>
                         <a href="PaymentArea.aspx" id="PaymentArea" class="UPloadButton" style="margin-left: 5px; color: #fff;">Payment Area</a>
            <a href="HTConnectionGraph.aspx" id="HTConnecitonGraph" class="UPloadButton" style="margin-left: 5px; width: 144px;  color: #fff;">HTConnection Graph</a> 
            <a href="DefaulterArea.aspx" class="UPloadButton" id="DefaulterArea"  style="margin-left: 5px; color: #fff;">Defaulter Area</a>
        </div>
        <div style="padding-top: 0.5%; padding-bottom: 0.5%;">
            <div style="float: left; width: 100%;">
                <%=ExceptionSummary %>
            </div>
            <div style="clear: both; margin-bottom: 5px;">
            </div>
            <div style="width: 100%; padding-top: 2%;">
                <div style="float: left;">
                    Exception Type:
                    <asp:DropDownList ID="ddlExceptionType" Style="width: 100px;" AutoPostBack="True"
                        OnSelectedIndexChanged="ddlExceptionType_SelectedIndexChanged" runat="server">
                        <asp:ListItem Value="1" Selected="True">NewMeter</asp:ListItem>
                        <asp:ListItem Value="2">PDCO</asp:ListItem>
                        <asp:ListItem Value="3">MCO</asp:ListItem>
                        <asp:ListItem Value="4">DefectMeter</asp:ListItem>
                        <asp:ListItem Value="5">MeterBurnt</asp:ListItem>
                        <asp:ListItem Value="6">GlassBroken</asp:ListItem>
                        <asp:ListItem Value="7">PremissedLock</asp:ListItem>
                        <asp:ListItem Value="8">NillConsumption</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div style="float: left;">
                    Cycle:
                    <asp:DropDownList ID="ddlCycle" Style="width: 130px;" AutoPostBack="True" OnSelectedIndexChanged="ddlCycle_SelectedIndexChanged"
                        runat="server">
                        <asp:ListItem Value="1">Current Cycle</asp:ListItem>
                        <asp:ListItem Value="2">Previous Cycle</asp:ListItem>
                        <asp:ListItem Value="3">Last Previous Cycle</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div style="float: left;">
                    Category:
                     <asp:DropDownList ID="ddlCategory" Width="120px" AutoPostBack="True" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged" runat="server">
                </asp:DropDownList>
                </div>
                 <div style="float: left; margin-left: 10px;">
                <span style="font-size: 16px; color: Green; font-weight: bold;">* C Represent Number
                    of Consumers</span>
            </div>
            </div>
            <div style="clear: both; margin-bottom: 5px;">
            </div>
            <div id='jqxChart' style="width: 100%; height: 500px; float: left;">
            </div>
            <input type="hidden" id="hdnCirclevalue" runat="server" value="0" />
            <asp:DropDownList ID="ddlCircle" runat="server" Style="display: none;">
            </asp:DropDownList>
        </div>
        <script src="Scripts/jquery-1.10.2.min.js" type="text/javascript"></script>
        <script src="Scripts/jqx-all.js" type="text/javascript"></script>
        <script defer="defer" src="texteditor/jquery-te-1.4.0.min.js" type="text/javascript"></script>
        <script defer="defer" src="themes/js/jquery.slimscroll.min.js"></script>
        <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
        <script type="text/javascript">
        $(document).ready(function () {
            $("#ExceptionArea").removeClass("UPloadButton");
        $("#ExceptionArea").addClass("UPloadButtonActive");

          $('#dvDefaulterDetail').slimScroll({
                height: '155px'
            });

                      var sampleData= <%=strExceptionArea %>;            
            var settings = {
                title:  <%= ExceptionType %>,
                description: "(In this Graph Represent All Exception Area Circle,Consumer & Exception wise.)",
                enableAnimations: true,
                showLegend: true,
                padding: { left: 5, top: 5, right: 5, bottom: 5 },
                titlePadding: { left: 90, top: 0, right: 0, bottom: 10 },
                source: sampleData,
                categoryAxis:
                    {
                        dataField: 'City',
                        valuesOnTicks: false,
                         textRotationAngle:60
                    },
                colorScheme: 'scheme05',
                showToolTips: true,
                seriesGroups:
                    [
                        {
                         type: 'column',
                            columnsGapPercent: 50,
                            seriesGapPercent: 0,
                           // type: 'bubble',
                            //type: 'column',
                            valueAxis:
                            {
                                displayValueAxis: true,
                                 unitInterval: <%= unitinterval %>,
                                minValue: 0,
                                maxValue: <%=MaxValue %>,
                                description: 'Total Exception'

                            },

                            click: myEventHandler,
                            series: [
                                    { dataField: 'TotalExpList', radiusDataField: 'AllPer', minRadius: 10, maxRadius: 50, displayText: <%= CircleName %> }
                                ]
                        }
                    ]
            };
      

            function myEventHandler(e) {
                var eventData = '<div><b>Last Event: </b>' + e.event + '<b>, DataField: </b>' + e.serie.dataField + '<b>, Text: </b>' + e.serie.dataField + '<b>, Value: </b>' + e.elementValue + "</div>";
                  if(<%= CircleName %>!="SubDivision")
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
    </div>
</asp:Content>
