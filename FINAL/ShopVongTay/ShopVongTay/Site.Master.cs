using ShopVongTay.Models;
using System.Collections.Generic;
using System.Linq;

namespace ShopVongTay
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected int DemGioHang()
        {
            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
            if (gioHang == null) return 0;
            return gioHang.Sum(x => x.SoLuong);
        }
    }
}
