using System;
using System.Web.UI;

namespace ShopVongTay.Controls
{
    public partial class AdminNav : UserControl
    {
        public string ActiveTab { get; set; }

        public string LayClass(string tab)
        {
            if (string.Equals(ActiveTab, tab, StringComparison.OrdinalIgnoreCase))
                return "nutden py-1 px-3";
            return "nutvien py-1 px-3";
        }
    }
}
