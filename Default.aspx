<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<%@ Register Assembly="Infragistics45.Web.v16.2, Version=16.2.20162.2056, Culture=neutral, PublicKeyToken=7dd5c3163f2cd0cb" Namespace="Infragistics.Web.UI.EditorControls" TagPrefix="ig" %>

<%@ Register Assembly="Infragistics45.Web.v16.2, Version=16.2.20162.2056, Culture=neutral, PublicKeyToken=7dd5c3163f2cd0cb" Namespace="Infragistics.Web.UI.GridControls" TagPrefix="ig" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <script>
        function getTemplate() {
            var grid = $find("WebDataGrid1");
            var cell = grid.get_rows().get_row(2).get_cellByColumnKey('Template1');
            var cellEl = cell.get_element();
            var numericEditor = cellEl.children[1];
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
    
        <ig:WebDataGrid ID="WebDataGrid1" runat="server" Height="350px" Width="700px"
            AutoGenerateColumns="False" DataKeyFields="ID">
            <Columns>
                <ig:BoundDataField Key="ID" DataFieldName="ID" Width="100px">
                    <Header Text="ID" />
                </ig:BoundDataField>
                <ig:BoundDataField Key="Name" DataFieldName="Name" Width="100px">
                    <Header Text="Name" />
                </ig:BoundDataField>
                <ig:BoundDataField Key="Age" DataFieldName="Age" Width="100px">
                    <Header Text="Age" />
                </ig:BoundDataField>
                <ig:BoundDataField Key="HomeTown" DataFieldName="HomeTown" Width="100px">
                    <Header Text="HomeTown" />
                </ig:BoundDataField>
                <ig:TemplateDataField Key="Template1"  Width="200px">
                    <Header Text="Template1" />
                    <ItemTemplate>
                        <ig:WebNumericEditor ID="WebNumericEditor1" runat="server" Width="180px"
                            Value='<%# DataBinder.Eval(((Infragistics.Web.UI.TemplateContainer)Container).DataItem, "Value") %>'
                            ></ig:WebNumericEditor>
                    </ItemTemplate>
                </ig:TemplateDataField>
            </Columns>
            <Behaviors>
                <ig:Activation>
                </ig:Activation>
                <ig:Selection>
                </ig:Selection>
            </Behaviors>
        </ig:WebDataGrid>
    </div>
    </form>
    <p>
        <input id="Button1" type="button" value="button" onclick="getTemplate()" /></p>
</body>
</html>
