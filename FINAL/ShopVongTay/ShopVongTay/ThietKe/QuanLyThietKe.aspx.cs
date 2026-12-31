using ShopVongTay.Models;
using System;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Web.UI.WebControls;

namespace ShopVongTay
{
    public partial class QuanLyThietKe : System.Web.UI.Page
    {
        private ShopVongTayModel csdl = new ShopVongTayModel();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Quyen"] == null || Session["Quyen"].ToString() != "Admin")
            {
                Response.Redirect("~/TaiKhoan/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LamMoiForm();
                HienThiTab("NguyenLieu");
                LoadNguyenLieu();
                LoadMauKhach();
                CapNhatTieuDeTab();
            }
        }

        private void CapNhatTieuDeTab()
        {
            int soNL = csdl.NguyenLieuThietKes.Count();
            int soMau = csdl.SanPhams.Count(x => x.MoTa != null && x.MoTa.StartsWith("[Thiết kế riêng]"));
            btnTabNguyenLieu.Text = "Nguyên liệu thiết kế (" + soNL + ")";
            btnTabMauKhach.Text = "Mẫu khách đã thiết kế (" + soMau + ")";
        }

        private void HienThiTab(string tab)
        {
            bool laNL = (tab != "MauKhach");
            PanelNguyenLieu.Visible = laNL;
            PanelMauKhach.Visible = !laNL;
            btnTabNguyenLieu.CssClass = laNL ? "tab-admin tab-admin-active" : "tab-admin";
            btnTabMauKhach.CssClass = !laNL ? "tab-admin tab-admin-active" : "tab-admin";
        }

        private void LamMoiForm()
        {
            lblTieuDeForm.Text = "Thêm nguyên liệu mới";
            txtMaNL.Text = "";
            ddlNhom.SelectedValue = "Charm";
            txtTenNL.Text = "";
            txtChuDe.Text = "";
            txtGia.Text = "";
            chkMoBan.Checked = true;
            imgNL.ImageUrl = "";
            imgNL.Style["display"] = "none";
            BtnInsert.Enabled = true;
            btnUpdate.Enabled = false;
        }

        private void LoadNguyenLieu()
        {
            string nhom = ddlLocNhom.SelectedValue;
            string tuKhoa = txtTimNL.Text.Trim();

            var query = csdl.NguyenLieuThietKes.AsQueryable();
            if (nhom != "")
                query = query.Where(x => x.Nhom == nhom);
            if (tuKhoa != "")
                query = query.Where(x => x.TenNL.Contains(tuKhoa)
                    || x.MaCode.Contains(tuKhoa)
                    || (x.ChuDe != null && x.ChuDe.Contains(tuKhoa)));

            var ds = query
                .OrderBy(x => x.Nhom == "DayDeo" ? 1 : (x.Nhom == "Charm" ? 2 : 3))
                .ThenBy(x => x.MaNL)
                .ToList();

            RepeaterNL.DataSource = ds;
            RepeaterNL.DataBind();
        }

        private void LoadMauKhach()
        {
            var ds = csdl.SanPhams
                .Where(x => x.MoTa != null && x.MoTa.StartsWith("[Thiết kế riêng]"))
                .OrderByDescending(x => x.MaSP)
                .Select(x => new
                {
                    x.MaSP,
                    x.TenSP,
                    x.MoTa,
                    x.Gia,
                    x.HinhAnh,
                    SoDon = x.ChiTietDonHangs.Count
                })
                .ToList();

            PanelKhongCoMau.Visible = ds.Count == 0;
            PanelBangMau.Visible = ds.Count > 0;
            btnDonMauRac.Visible = ds.Any(x => x.SoDon == 0);
            RepeaterMauKhach.DataSource = ds;
            RepeaterMauKhach.DataBind();
        }

        public string LayTenNhom(object nhomObj)
        {
            string n = Convert.ToString(nhomObj);
            if (n == "DayDeo") return "Dây đeo";
            if (n == "Charm") return "Mặt charm";
            return "Vòng chặn";
        }

        public string LayClassNhom(object nhomObj)
        {
            string n = Convert.ToString(nhomObj);
            if (n == "Charm") return "badge-nhom badge-nhom-charm";
            if (n == "VongChan") return "badge-nhom badge-nhom-vc";
            return "badge-nhom";
        }

        public string BoTienTo(object moTaObj)
        {
            return Convert.ToString(moTaObj).Replace("[Thiết kế riêng]", "").Trim();
        }

        protected void btnTabNguyenLieu_Click(object sender, EventArgs e)
        {
            HienThiTab("NguyenLieu");
            LoadNguyenLieu();
            CapNhatTieuDeTab();
        }

        protected void btnTabMauKhach_Click(object sender, EventArgs e)
        {
            HienThiTab("MauKhach");
            LoadMauKhach();
            CapNhatTieuDeTab();
        }

        protected void BoLocNL_Changed(object sender, EventArgs e)
        {
            LoadNguyenLieu();
        }

        private string LuuAnhUpload(FileUpload fu, string tienTo)
        {
            string tenGoc = Path.GetFileName(fu.FileName).Replace(" ", "_");
            string tenFile = tienTo + "_" + DateTime.Now.ToString("HHmmss") + "_" + tenGoc;
            fu.SaveAs(Path.Combine(Server.MapPath("~/hinh_anh/studio/"), tenFile));
            return tenFile;
        }

        protected void BtnInsert_Click(object sender, EventArgs e)
        {
            if (!fuHinhAnh.HasFile)
            {
                lblKQ.Text = "Vui lòng chọn file ảnh PNG chính khi thêm nguyên liệu mới!";
                lblKQ.ForeColor = Color.Red;
                return;
            }

            string nhom = ddlNhom.SelectedValue;
            string tienTo = nhom == "DayDeo" ? "day" : (nhom == "VongChan" ? "vc" : "charm");

            NguyenLieuThietKe nl = new NguyenLieuThietKe();
            nl.MaCode = tienTo + "-" + DateTime.Now.ToString("yyyyMMddHHmmssfff");
            nl.TenNL = txtTenNL.Text.Trim();
            nl.Nhom = nhom;
            nl.ChuDe = string.IsNullOrWhiteSpace(txtChuDe.Text) ? LayTenNhom(nhom) : txtChuDe.Text.Trim();
            nl.Gia = decimal.Parse(txtGia.Text.Trim());
            nl.HinhAnh = LuuAnhUpload(fuHinhAnh, tienTo);

            if (fuHinhTrenVong.HasFile)
                nl.HinhTrenVong = LuuAnhUpload(fuHinhTrenVong, tienTo + "_tv");

            nl.DangMoBan = chkMoBan.Checked;

            csdl.NguyenLieuThietKes.Add(nl);
            csdl.SaveChanges();

            LamMoiForm();
            LoadNguyenLieu();
            CapNhatTieuDeTab();
            lblKQ.Text = "Thêm nguyên liệu mới thành công!";
            lblKQ.ForeColor = Color.Green;
        }

        protected void RepeaterNL_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int maNL = int.Parse(e.CommandArgument.ToString());
            var nl = csdl.NguyenLieuThietKes.FirstOrDefault(x => x.MaNL == maNL);
            if (nl == null) return;

            if (e.CommandName == "Chon")
            {
                lblTieuDeForm.Text = "Chỉnh sửa nguyên liệu #" + nl.MaNL;
                txtMaNL.Text = nl.MaNL.ToString();
                ddlNhom.SelectedValue = nl.Nhom;
                txtTenNL.Text = nl.TenNL;
                txtChuDe.Text = nl.ChuDe;
                txtGia.Text = nl.Gia.ToString("0");
                chkMoBan.Checked = nl.DangMoBan;

                imgNL.ImageUrl = "~/hinh_anh/studio/" + nl.HinhAnh;
                imgNL.Style["display"] = "block";

                BtnInsert.Enabled = false;
                btnUpdate.Enabled = true;
                lblKQ.Text = "";
            }
            else if (e.CommandName == "DoiTrangThai")
            {
                if (nl.DangMoBan && nl.Nhom == "DayDeo")
                {
                    int soDayMo = csdl.NguyenLieuThietKes.Count(x => x.Nhom == "DayDeo" && x.DangMoBan);
                    if (soDayMo <= 1)
                    {
                        lblKQ.Text = "Phải giữ lại ít nhất 1 mẫu dây đeo đang mở bán!";
                        lblKQ.ForeColor = Color.Red;
                        return;
                    }
                }

                nl.DangMoBan = !nl.DangMoBan;
                csdl.SaveChanges();
                LoadNguyenLieu();
                lblKQ.Text = nl.DangMoBan ? "Đã mở bán lại \"" + nl.TenNL + "\"." : "Đã tạm ẩn \"" + nl.TenNL + "\".";
                lblKQ.ForeColor = Color.Green;
            }
            else if (e.CommandName == "Xoa")
            {
                if (nl.Nhom == "DayDeo")
                {
                    int soDay = csdl.NguyenLieuThietKes.Count(x => x.Nhom == "DayDeo");
                    if (soDay <= 1)
                    {
                        lblKQ.Text = "Phải giữ lại ít nhất 1 mẫu dây đeo trong xưởng thiết kế!";
                        lblKQ.ForeColor = Color.Red;
                        return;
                    }
                }

                csdl.NguyenLieuThietKes.Remove(nl);
                csdl.SaveChanges();
                LamMoiForm();
                LoadNguyenLieu();
                CapNhatTieuDeTab();
                lblKQ.Text = "Đã xóa nguyên liệu!";
                lblKQ.ForeColor = Color.Green;
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int maNL = int.Parse(txtMaNL.Text);
            var nl = csdl.NguyenLieuThietKes.FirstOrDefault(x => x.MaNL == maNL);
            if (nl == null)
            {
                lblKQ.Text = "Không tìm thấy nguyên liệu cần sửa!";
                lblKQ.ForeColor = Color.Red;
                return;
            }

            if (nl.Nhom == "DayDeo" && !chkMoBan.Checked)
            {
                int soDayMoKhac = csdl.NguyenLieuThietKes.Count(x => x.Nhom == "DayDeo" && x.DangMoBan && x.MaNL != maNL);
                if (soDayMoKhac == 0)
                {
                    lblKQ.Text = "Phải giữ lại ít nhất 1 mẫu dây đeo đang mở bán!";
                    lblKQ.ForeColor = Color.Red;
                    return;
                }
            }

            string nhom = ddlNhom.SelectedValue;
            string tienTo = nhom == "DayDeo" ? "day" : (nhom == "VongChan" ? "vc" : "charm");

            nl.TenNL = txtTenNL.Text.Trim();
            nl.Nhom = nhom;
            nl.ChuDe = string.IsNullOrWhiteSpace(txtChuDe.Text) ? LayTenNhom(nhom) : txtChuDe.Text.Trim();
            nl.Gia = decimal.Parse(txtGia.Text.Trim());
            nl.DangMoBan = chkMoBan.Checked;

            if (fuHinhAnh.HasFile)
                nl.HinhAnh = LuuAnhUpload(fuHinhAnh, tienTo);

            if (fuHinhTrenVong.HasFile)
                nl.HinhTrenVong = LuuAnhUpload(fuHinhTrenVong, tienTo + "_tv");

            csdl.SaveChanges();
            LamMoiForm();
            LoadNguyenLieu();
            CapNhatTieuDeTab();
            lblKQ.Text = "Cập nhật nguyên liệu thành công!";
            lblKQ.ForeColor = Color.Green;
        }

        protected void BtnCancel_Click(object sender, EventArgs e)
        {
            LamMoiForm();
            lblKQ.Text = "";
        }

        private void XoaFileAnhCustom(string tenFile)
        {
            if (string.IsNullOrEmpty(tenFile) || !tenFile.StartsWith("custom_"))
                return;
            string path = Server.MapPath("~/hinh_anh/" + tenFile);
            if (File.Exists(path))
                File.Delete(path);
        }

        protected void RepeaterMauKhach_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int masp = int.Parse(e.CommandArgument.ToString());
            var sp = csdl.SanPhams.FirstOrDefault(x => x.MaSP == masp);
            if (sp == null) return;

            if (e.CommandName == "DuaLenShop")
            {
                sp.MoTa = BoTienTo(sp.MoTa);
                if (sp.SoLuong < 1)
                    sp.SoLuong = 10;
                csdl.SaveChanges();

                LoadMauKhach();
                CapNhatTieuDeTab();
                lblKQMau.Text = "Đã đưa \"" + sp.TenSP + "\" lên bán công khai tại Cửa hàng!";
                lblKQMau.ForeColor = Color.Green;
            }
            else if (e.CommandName == "XoaMau")
            {
                if (csdl.ChiTietDonHangs.Any(x => x.MaSP == masp))
                {
                    lblKQMau.Text = "Không thể xóa mẫu đã có trong đơn hàng!";
                    lblKQMau.ForeColor = Color.Red;
                    return;
                }

                string anh = sp.HinhAnh;
                csdl.SanPhams.Remove(sp);
                csdl.SaveChanges();
                XoaFileAnhCustom(anh);

                LoadMauKhach();
                CapNhatTieuDeTab();
                lblKQMau.Text = "Đã xóa mẫu thiết kế!";
                lblKQMau.ForeColor = Color.Green;
            }
        }

        protected void btnDonMauRac_Click(object sender, EventArgs e)
        {
            var dsRac = csdl.SanPhams
                .Where(x => x.MoTa != null && x.MoTa.StartsWith("[Thiết kế riêng]") && !x.ChiTietDonHangs.Any())
                .ToList();

            if (dsRac.Count == 0)
            {
                lblKQMau.Text = "Không có mẫu rác nào cần dọn.";
                lblKQMau.ForeColor = Color.Green;
                return;
            }

            foreach (var sp in dsRac)
            {
                string anh = sp.HinhAnh;
                csdl.SanPhams.Remove(sp);
                XoaFileAnhCustom(anh);
            }
            csdl.SaveChanges();

            LoadMauKhach();
            CapNhatTieuDeTab();
            lblKQMau.Text = "Đã dọn " + dsRac.Count + " mẫu chưa đặt đơn!";
            lblKQMau.ForeColor = Color.Green;
        }
    }
}
