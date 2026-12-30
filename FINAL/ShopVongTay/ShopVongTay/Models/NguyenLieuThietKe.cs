namespace ShopVongTay.Models
{
    using System.ComponentModel.DataAnnotations;
    using System.ComponentModel.DataAnnotations.Schema;

    [Table("NguyenLieuThietKe")]
    public partial class NguyenLieuThietKe
    {
        [Key]
        public int MaNL { get; set; }

        [Required]
        [StringLength(40)]
        public string MaCode { get; set; }

        [Required]
        [StringLength(100)]
        public string TenNL { get; set; }

        [Required]
        [StringLength(20)]
        public string Nhom { get; set; }

        [StringLength(50)]
        public string ChuDe { get; set; }

        public decimal Gia { get; set; }

        [Required]
        [StringLength(255)]
        public string HinhAnh { get; set; }

        [StringLength(255)]
        public string HinhTrenVong { get; set; }

        public bool DangMoBan { get; set; }
    }
}
