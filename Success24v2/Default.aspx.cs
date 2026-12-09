using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Success24v2
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                if (!IsPostBack)
                {
                   
                    if (Session["City"] == null)
                        Session["City"] = Convert.ToString(System.Configuration.ConfigurationManager.AppSettings["DefaultCity"]);
                    if (String.IsNullOrEmpty(Convert.ToString(this.Page.RouteData.Values["WidgetType"])) || Convert.ToString(this.Page.RouteData.Values["WidgetType"]).ToLower().Equals("data-science-training-institue-in-" + Convert.ToString(Session["City"]).ToLower()))
                    {

                        Utility._GetMainContentText("1", _LiteralContent, null, null);
                    }
                    else
                    {

                        String _Val = Utility._SetPageContents(_LiteralContent, null, null);
                    }

                }

            }
        }
    }
}