namespace ShopVongTay.Models
{
    using System.Collections.Generic;
    using System.ComponentModel.DataAnnotations;
    using System.ComponentModel.DataAnnotations.Schema;

    [Table("NguoiDung")]
    public partial class NguoiDung
    {
        public NguoiDung()
        {
            DonHangs = new HashSet<DonHang>();
        }

        [Key]
        public int MaND { get; set; }

        [Required]
        [StringLength(50)]
        public string TenDangNhap { get; set; }

        [Required]
        [StringLength(100)]
        public string MatKhau { get; set; }

        [Required]
        [StringLength(100)]
        public string HoTen { get; set; }

        [Required]
        [StringLength(20)]
        public string Quyen { get; set; }

        public virtual ICollection<DonHang> DonHangs { get; set; }
    }
}
