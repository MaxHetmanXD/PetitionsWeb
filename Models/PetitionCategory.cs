using System.ComponentModel.DataAnnotations.Schema;

namespace PetitionsWeb.Models
{
    [Table("petitioncategory")]
    public class PetitionCategory
    {
        public ushort PetitionId { get; set; }
        public byte CategoryId { get; set; }

        [ForeignKey(nameof(PetitionId))]
        public Petition? Petition { get; set; }

        [ForeignKey(nameof(CategoryId))]
        public Category? Category { get; set; }
    }
}