<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="hotal.aspx.cs" Inherits="hotel_10.hotal" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <h1> Hotel Bookin System</h1>
    <form id="form1" runat="server">
    <div>
        <asp:Label ID="Label1" runat="server" Text="Userid"></asp:Label>
        <asp:TextBox ID="tb_userid" runat="server" TextMode="Number" Height="30px" Width="224px"></asp:TextBox>
        <br />
        <br />
        <asp:Label ID="Label2" runat="server" Text="email"></asp:Label>
        <asp:TextBox ID="tb_email" runat="server" TextMode="Email" Height="21px" Width="237px"></asp:TextBox>
        <br />
        <br />
        <asp:Label ID="Label3" runat="server" Text="Number"></asp:Label>
        <asp:TextBox ID="tb_number" runat="server" TextMode="Number" Height="19px" Width="224px"></asp:TextBox>
        <br />
        <br />
        <asp:Label ID="Label4" runat="server" Text="Date"></asp:Label>
        <asp:TextBox ID="tb_date" runat="server" TextMode="Date" Width="221px"></asp:TextBox>
        <br />
        <br />
        <asp:Label ID="Label5" runat="server" Text="Total_day"></asp:Label>
        <asp:TextBox ID="tb_totalday" runat="server" TextMode="Number"></asp:TextBox>
        <br />
        <br />
         <asp:Label ID="Label7" runat="server" Text="Roomtype"></asp:Label>
        &nbsp;
        <asp:RadioButtonList ID="rb_roomtype" runat="server" Height="69px" style="margin-left: 3px" Width="225px">
            <asp:ListItem>ac room</asp:ListItem>
            <asp:ListItem>non ac room</asp:ListItem>
            <asp:ListItem>deluxe room</asp:ListItem>
        </asp:RadioButtonList>


        <br />
        <asp:Label ID="Label8" runat="server" Text="Number_of_person"></asp:Label>
        <asp:TextBox ID="tb_numberofperson" runat="server" TextMode="Number"></asp:TextBox>
        <br />
        <br />

        <asp:Button ID="b_submit" runat="server" Text="Submit" OnClick="b_submit_Click" />


        <br />


        <br />
        


        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM [hotel] WHERE [userId] = @userId" InsertCommand="INSERT INTO [hotel] ([userId], [email], [number], [date], [totalday], [roomtype], [numberofperson]) VALUES (@userId, @email, @number, @date, @totalday, @roomtype, @numberofperson)" SelectCommand="SELECT * FROM [hotel]" UpdateCommand="UPDATE [hotel] SET [email] = @email, [number] = @number, [date] = @date, [totalday] = @totalday, [roomtype] = @roomtype, [numberofperson] = @numberofperson WHERE [userId] = @userId">
            <DeleteParameters>
                <asp:Parameter Name="userId" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:controlParameter Name="userId" Type="Int32" ControlID="tb_userid" />
                <asp:controlParameter Name="email" Type="String"  ControlID="tb_email"/>
                <asp:controlParameter Name="number" Type="Int64" ControlID="tb_number" />
                <asp:controlParameter DbType="Date" Name="date" ControlID="tb_date" />
                <asp:controlParameter Name="totalday" Type="Int32" ControlID="tb_totalday" />
                <asp:controlParameter Name="roomtype" Type="String"  ControlID="rb_roomtype"/>
                <asp:controlParameter Name="numberofperson" Type="Int32" ControlID="tb_numberofperson" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="email" Type="String" />
                <asp:Parameter Name="number" Type="Int64" />
                <asp:Parameter DbType="Date" Name="date" />
                <asp:Parameter Name="totalday" Type="Int32" />
                <asp:Parameter Name="roomtype" Type="String" />
                <asp:Parameter Name="numberofperson" Type="Int32" />
                <asp:Parameter Name="userId" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
        


    </div>
    </form>
</body>
</html>
