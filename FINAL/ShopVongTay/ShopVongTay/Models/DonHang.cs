namespace ShopVongTay.Models
{
    using System;
    using System.Collections.Generic;
    using System.ComponentModel.DataAnnotations;
    using System.ComponentModel.DataAnnotations.Schema;

    [Table("DonHang")]
    public partial class DonHang
    {
        public DonHang()
        {
            ChiTietDonHangs = new HashSet<ChiTietDonHang>();
        }

        [Key]
        public int MaDH { get; set; }

        public int? MaND { get; set; }

        [Required]
        [StringLength(100)]
        public string TenKhach { get; set; }

        [Required]
        [StringLength(20)]
        public string SoDienThoai { get; set; }

        [Required]
        [StringLength(255)]
        public string DiaChi { get; set; }

        public DateTime NgayDat { get; set; }

        public decimal PhiShip { get; set; }

        [Required]
        [StringLength(30)]
        public string TrangThai { get; set; }

        public decimal TongTien { get; set; }

        public virtual NguoiDung NguoiDung { get; set; }

        public virtual ICollection<ChiTietDonHang> ChiTietDonHangs { get; set; }
    }
}
