namespace ShopVongTay.Models
{
    using System.Collections.Generic;
    using System.ComponentModel.DataAnnotations;
    using System.ComponentModel.DataAnnotations.Schema;

    [Table("SanPham")]
    public partial class SanPham
    {
        public SanPham()
        {
            ChiTietDonHangs = new HashSet<ChiTietDonHang>();
        }

        [Key]
        public int MaSP { get; set; }

        public int MaLoai { get; set; }

        [Required]
        [StringLength(150)]
        public string TenSP { get; set; }

        [StringLength(500)]
        public string MoTa { get; set; }

        public decimal Gia { get; set; }

        public int SoLuong { get; set; }

        [StringLength(255)]
        public string HinhAnh { get; set; }

        public virtual ICollection<ChiTietDonHang> ChiTietDonHangs { get; set; }

        public virtual LoaiVong LoaiVong { get; set; }
    }
}
