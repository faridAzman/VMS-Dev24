<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site1.Master" CodeBehind="Default.aspx.vb" Inherits="vms._Default" %>

<%@ MasterType VirtualPath="~/Site1.Master" %>
<%@ Register Assembly="DevExpress.Web.v24.1, Version=24.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a"
    Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">
        div.container1 {
            max-width: 500px;
            margin: 0 auto;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        td {
            padding-bottom: 2px;
            padding-top: 2px;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="padding: 5px;">

        <div class="container1">
            <dx:ASPxFormLayout ID="ASPxFormLayout1" runat="server" ColumnCount="1" Theme="iOS" Font-Size="12pt">
                <Items>
                    <dx:LayoutGroup Caption="" ColSpan="1" GroupBoxDecoration="Box">
                        <Items>
                            <dx:LayoutItem ColSpan="1" ShowCaption="False" HorizontalAlign="Center">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer runat="server">
                                        <dx:ASPxImage ID="ASPxImage1" runat="server" ShowLoadingImage="true" ImageUrl="~/Images/logo/wag_logo.png" AlternateText="Company Logo" Height="108px" Width="83px">
                                        </dx:ASPxImage>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ColSpan="1" ShowCaption="False" HorizontalAlign="Center">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer runat="server">
                                        <dx:ASPxLabel ID="ASPxLabel2" runat="server" Text="Visitor Management System" Font-Bold="true" Theme="MetropolisBlue" Font-Size="18px">
                                        </dx:ASPxLabel>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutGroup Caption="" ColSpan="1" GroupBoxDecoration="Box" GroupBoxStyle-Border-BorderColor="BlueViolet" GroupBoxStyle-BackColor="AliceBlue">
                                <Items>
                                    <dx:LayoutItem ColSpan="1" ShowCaption="False" HorizontalAlign="Center">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel ID="ASPxLabel11" runat="server" Text=""></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColSpan="1" ShowCaption="False" HorizontalAlign="Center">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <dx:ASPxLabel ID="ASPxLabel12" runat="server" Text=""></dx:ASPxLabel>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColSpan="1" ShowCaption="False" HorizontalAlign="Center">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <%--<dx:ASPxTextBox ID="txtEmpID" runat="server" Theme="MetropolisBlue" EnableTheming="True" Font-Size="12" Width="200px">
                                            <HelpTextSettings DisplayMode="Inline" Position="Bottom"></HelpTextSettings>
                                            <HelpTextStyle Font-Size="Small"></HelpTextStyle>
                                        </dx:ASPxTextBox>--%>
                                                <%--<ClearButton DisplayMode="OnHover"></ClearButton>--%>
                                                <dx:ASPxButtonEdit ID="txtEmpID" runat="server" Theme="MetropolisBlue" NullText="User ID" Width="100%" Font-Size="12">
                                                </dx:ASPxButtonEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                        <CaptionStyle Font-Bold="True"></CaptionStyle>
                                    </dx:LayoutItem>
                                    <dx:LayoutItem ColSpan="1" ShowCaption="False" HorizontalAlign="Center">
                                        <LayoutItemNestedControlCollection>
                                            <dx:LayoutItemNestedControlContainer runat="server">
                                                <%--<dx:ASPxTextBox ID="txtPassword1" runat="server" Password="true" Theme="MetropolisBlue" Font-Size="12" Width="200px">
                                        </dx:ASPxTextBox>--%>
                                                <%--<ClearButton DisplayMode="OnHover"></ClearButton>--%>
                                                <dx:ASPxButtonEdit ID="txtPassword1" runat="server" Theme="MetropolisBlue" NullText="Password" Password="true" Width="100%" Font-Size="12">
                                                </dx:ASPxButtonEdit>
                                            </dx:LayoutItemNestedControlContainer>
                                        </LayoutItemNestedControlCollection>
                                        <CaptionStyle Font-Bold="True"></CaptionStyle>
                                    </dx:LayoutItem>
                                </Items>
                            </dx:LayoutGroup>
                            <dx:LayoutItem ColSpan="1" ShowCaption="False" HorizontalAlign="Center">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer runat="server">
                                        <dx:ASPxButton ID="btnLogin" runat="server" Text="Log in" Theme="MetropolisBlue" Width="40px" Font-Size="12" Font-Bold="true">
                                        </dx:ASPxButton>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ColSpan="1" ShowCaption="False" HorizontalAlign="center">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer runat="server">
                                        <dx:ASPxButton ID="btnResetPasswd" runat="server" Text="First time login / Reset password" Theme="MetropolisBlue" RenderMode="Link"
                                            OnClick="btnResetPasswd_Click">
                                        </dx:ASPxButton>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                            <dx:LayoutItem ColSpan="1" ShowCaption="False" HorizontalAlign="Center">
                                <LayoutItemNestedControlCollection>
                                    <dx:LayoutItemNestedControlContainer runat="server">
                                        <dx:ASPxLabel ID="ASPxLabel13" runat="server" Text=""></dx:ASPxLabel>
                                    </dx:LayoutItemNestedControlContainer>
                                </LayoutItemNestedControlCollection>
                            </dx:LayoutItem>
                        </Items>
                    </dx:LayoutGroup>
                </Items>
            </dx:ASPxFormLayout>
        </div>

        <div>
            <dx:ASPxLabel ID="lblErrMsg" runat="server" Text="" ForeColor="Red">
            </dx:ASPxLabel>
        </div>

        <div class="container1">
        </div>

        <div class="container1">
            <dx:ASPxLabel ID="ASPxLabel10" runat="server" Text="" Font-Bold="true" Theme="MetropolisBlue" Font-Size="18px">
            </dx:ASPxLabel>
        </div>

        <div class="container1">
            <table>
                <tr>
                    <td></td>
                </tr>
            </table>
        </div>

        <div>
            <dx:ASPxPopupControl ID="ASPxPopupControl1" runat="server" Theme="MetropolisBlue"
                Modal="true" PopupHorizontalAlign="WindowCenter" PopupVerticalAlign="WindowCenter"
                HeaderText="Password" AllowDragging="true" AllowResize="true" MinWidth="600" MinHeight="400">
                <ContentCollection>
                    <dx:PopupControlContentControl>

                        <div>
                            <table>
                                <tr>
                                    <td>
                                        <dx:ASPxLabel ID="ASPxLabel5" runat="server" Theme="MetropolisBlue" Text="User ID:"></dx:ASPxLabel>
                                        &nbsp;&nbsp;
                                    </td>
                                    <td>
                                        <dx:ASPxTextBox ID="txtEmpID_popup" runat="server" Width="170px" ReadOnly="true" Theme="MetropolisBlue" BackColor="Control"></dx:ASPxTextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <dx:ASPxLabel ID="ASPxLabel6" runat="server" Theme="MetropolisBlue" Text="User Name:"></dx:ASPxLabel>
                                        &nbsp;&nbsp;
                                    </td>
                                    <td>
                                        <dx:ASPxTextBox ID="txtEmpName_popup" runat="server" Width="300px" ReadOnly="true" Theme="MetropolisBlue" BackColor="Control"></dx:ASPxTextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <dx:ASPxLabel ID="ASPxLabel4" runat="server" Theme="MetropolisBlue" Text="Your Email Address:"></dx:ASPxLabel>
                                        &nbsp;&nbsp;
                                    </td>
                                    <td>
                                        <dx:ASPxTextBox ID="txtEmailAddress_popup" runat="server" Width="300px" ReadOnly="true" Theme="MetropolisBlue" BackColor="Control"></dx:ASPxTextBox>
                                    </td>
                                </tr>
                            </table>
                        </div>

                        <div>&nbsp;</div>

                        <div>
                            <dx:ASPxPageControl ID="ASPxPageControl1" runat="server" Theme="MetropolisBlue">
                                <TabPages>

                                    <dx:TabPage Text="First time login / Get random password">
                                        <ContentCollection>
                                            <dx:ContentControl ID="ContentControl1" runat="server">

                                                <div>&nbsp;</div>
                                                <div>
                                                    <dx:ASPxLabel ID="ASPxLabel3" runat="server" Theme="MetropolisBlue"
                                                        Text="This will automatically create a password and send to the above email address.">
                                                    </dx:ASPxLabel>
                                                </div>
                                                <div>
                                                    <dx:ASPxLabel ID="ASPxLabel1" runat="server" Theme="MetropolisBlue" ForeColor="Red"
                                                        Text="* Please make sure the stated email address is the correct email address.">
                                                    </dx:ASPxLabel>
                                                </div>
                                                <div>&nbsp;</div>
                                                <div>
                                                    <dx:ASPxButton ID="btnSendRandom" runat="server" Text="Send" Theme="MetropolisBlue" OnClick="btnSendRandom_Click"></dx:ASPxButton>
                                                </div>
                                                <div>&nbsp;</div>
                                                <div>
                                                    <dx:ASPxLabel ID="lblSendRandom" runat="server" Theme="MetropolisBlue" Text=""></dx:ASPxLabel>
                                                </div>

                                            </dx:ContentControl>
                                        </ContentCollection>

                                    </dx:TabPage>

                                    <dx:TabPage Text="Set your own password">
                                        <ContentCollection>
                                            <dx:ContentControl ID="ContentControl2" runat="server">

                                                <div>&nbsp;</div>
                                                <div>
                                                    <table>
                                                        <tr>
                                                            <td>
                                                                <dx:ASPxLabel ID="ASPxLabel7" runat="server" Theme="MetropolisBlue" Text="Current Password"></dx:ASPxLabel>
                                                                &nbsp;&nbsp;
                                                            </td>
                                                            <td>
                                                                <dx:ASPxTextBox ID="txtPasswd_Current" runat="server" Width="170px" Theme="MetropolisBlue" Password="true"></dx:ASPxTextBox>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <dx:ASPxLabel ID="ASPxLabel8" runat="server" Theme="MetropolisBlue" Text="New Password"></dx:ASPxLabel>
                                                                &nbsp;&nbsp;
                                                            </td>
                                                            <td>
                                                                <dx:ASPxTextBox ID="txtPasswd_New" runat="server" Width="170px" Theme="MetropolisBlue" Password="true"></dx:ASPxTextBox>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>
                                                                <dx:ASPxLabel ID="ASPxLabel9" runat="server" Theme="MetropolisBlue" Text="Re-enter New Password"></dx:ASPxLabel>
                                                                &nbsp;&nbsp;
                                                            </td>
                                                            <td>
                                                                <dx:ASPxTextBox ID="txtPasswd_Reenter" runat="server" Width="170px" Theme="MetropolisBlue" Password="true"></dx:ASPxTextBox>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </div>
                                                <div>&nbsp;</div>
                                                <div>
                                                    <dx:ASPxButton ID="btnSendSetOwnPass" runat="server" Text="Send" Theme="MetropolisBlue" OnClick="btnSendSetOwnPass_Click"></dx:ASPxButton>
                                                </div>
                                                <div>&nbsp;</div>
                                                <div>
                                                    <dx:ASPxLabel ID="lblSendSetOwnPass" runat="server" Theme="MetropolisBlue" Text=""></dx:ASPxLabel>
                                                </div>


                                            </dx:ContentControl>
                                        </ContentCollection>
                                    </dx:TabPage>

                                </TabPages>
                            </dx:ASPxPageControl>
                        </div>

                    </dx:PopupControlContentControl>
                </ContentCollection>
            </dx:ASPxPopupControl>
        </div>

    </div>
</asp:Content>
