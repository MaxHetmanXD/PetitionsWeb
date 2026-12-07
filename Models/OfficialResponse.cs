using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PetitionsWeb.Models
{
    [Table("officialresponse")]
    public class OfficialResponse
    {
        [Key]
        public ushort Id { get; set; }

        public ushort PetitionId { get; set; }
        public uint AdminId { get; set; }

        [Required(ErrorMessage = "Вкажіть назву органу влади")]
        [StringLength(100)]
        public string AuthorityName { get; set; } = string.Empty;

        [Required(ErrorMessage = "Введіть текст офіційної відповіді")]
        [StringLength(4000)]
        public string ResponseText { get; set; } = string.Empty;

        public DateTime ResponseDate { get; set; } = DateTime.Now;

        [ForeignKey(nameof(PetitionId))]
        public Petition? Petition { get; set; }

        [ForeignKey(nameof(AdminId))]
        public User? Admin { get; set; }
    }
}