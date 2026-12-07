using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PetitionsWeb.Models
{
    [Table("category")]
    public class Category
    {
        [Key]
        public byte Id { get; set; }

        public byte? ParentCategoryId { get; set; }

        [Required(ErrorMessage = "Введіть назву категорії")]
        [StringLength(50)]
        public string Name { get; set; } = string.Empty;

        [StringLength(255)]
        public string? Description { get; set; }

        [ForeignKey(nameof(ParentCategoryId))]
        public Category? ParentCategory { get; set; }

        public ICollection<Category> SubCategories { get; set; } = new List<Category>();
        public ICollection<PetitionCategory> PetitionCategories { get; set; } = new List<PetitionCategory>();
    }
}