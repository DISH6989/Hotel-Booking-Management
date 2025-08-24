using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace hotel_10
{
    public partial class hotal : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void b_submit_Click(object sender, EventArgs e)
        {
            if (tb_userid.Text != null)
            {
                SqlDataSource1.Insert();
                Response.Write("your booking is conform");
            }
        }

        protected void SqlDataSource1_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {

        }
    }
}