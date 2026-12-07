using Google.Protobuf.Reflection;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PetitionsWeb.Models
{
    [Table("petitionstatus")]
    public class PetitionStatus
    {
        [Key]
        public byte Id { get; set; }

        [Required(ErrorMessage = "Введіть назву статусу")]
        [StringLength(50)]
        public string Name { get; set; } = string.Empty;

        [StringLength(255)]
        public string? Description { get; set; }

        public ICollection<Petition> Petitions { get; set; } = new List<Petition>();
    }
}