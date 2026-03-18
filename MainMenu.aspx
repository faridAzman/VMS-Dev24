<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Visitor.Master" CodeBehind="MainMenu.aspx.vb" Inherits="vms.MainMenu" %>

<%@ Register Assembly="DevExpress.Web.v24.1, Version=24.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" type="text/css" href="../Styles/vms_Style.css" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div style="padding:10px;">
        
        <div>
            <dx:ASPxLabel ID="lblUserID" runat="server" Text="lblUserID" Visible="false">
            </dx:ASPxLabel>
            <dx:ASPxLabel ID="lblErrMsg" runat="server" Text="lblErrMsg" Visible="false">
            </dx:ASPxLabel>
            <dx:ASPxLabel ID="lblScreenNbr" runat="server" Text="" Visible="false">
            </dx:ASPxLabel>
            <dx:ASPxLabel ID="lblIP" runat="server" Text="lblIP" Visible="false">
            </dx:ASPxLabel>
        </div>

        <div style="margin-left:auto;margin-right:auto;text-align:center;">
            <dx:ASPxLabel ID="ASPxLabel1" runat="server" Text="MAIN MENU" Font-Bold="true">
            </dx:ASPxLabel>
        </div>
        <div>&nbsp;</div>

        <div style="width:100%;margin:auto;">
            <table style="margin:auto;">
                <tr>
                    <td>
                        <dx:ASPxButton ID="btnAdmin" runat="server" Text="ADMIN" 
                            Theme="MetropolisBlue" Width="150px" Height="40px" Visible="false">
                        </dx:ASPxButton>
                    </td>
                    <td>&nbsp;</td>
                    <td>
                        <dx:ASPxButton ID="btnVisitor" runat="server" Text="Visitor" Theme="MetropolisBlue" 
                            Width="150px" Height="40px">
                        </dx:ASPxButton>
                    </td>
                </tr>
                
                

                <tr>
                    <td>
                        <dx:ASPxButton ID="btnProduction" runat="server" Text="PRODUCTION" Theme="MetropolisBlue" 
                            Width="150px" Height="40px" Visible="false">
                        </dx:ASPxButton>
                    </td>
                    <td>&nbsp;</td>
                    <td>
                        <dx:ASPxButton ID="btnInquiry" runat="server" Text="INQUIRY" Theme="MetropolisBlue" 
                            Width="150px" Height="40px" Visible="false">
                        </dx:ASPxButton>
                    </td>
                </tr>

                <tr>
                    <td>
                        <dx:ASPxButton ID="btnQC" runat="server" Text="QC" Theme="MetropolisBlue" 
                            Width="150px" Height="40px" Visible="false">
                        </dx:ASPxButton>
                    </td>
                    <td>&nbsp;</td>
                    <td>
                        <dx:ASPxButton ID="btnLab" runat="server" Text="LAB" Theme="MetropolisBlue" 
                            Width="150px" Height="40px" Visible="false">
                        </dx:ASPxButton>
                    </td>
                </tr>

                <%--<tr>
                    <td>
                        <dx:ASPxButton ID="btnOther" runat="server" Text="OTHER" Theme="MetropolisBlue" 
                            Width="150px" Height="40px">
                        </dx:ASPxButton>
                    </td>
                    <td>&nbsp;</td>
                    <td>
                        
                    </td>
                </tr>--%>

                
                
            </table>
        </div>

    </div>

</asp:Content>
