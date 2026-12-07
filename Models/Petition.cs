using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PetitionsWeb.Models
{
    [Table("petition")]
    public class Petition
    {
        [Key]
        public ushort Id { get; set; }

        public uint UserId { get; set; }
        public byte StatusId { get; set; }
        public byte SettingId { get; set; }

        [Required(ErrorMessage = "Введіть заголовок петиції")]
        [StringLength(255)]
        public string Title { get; set; } = string.Empty;

        [Required(ErrorMessage = "Введіть текст петиції")]
        [StringLength(4000)]
        public string Content { get; set; } = string.Empty;

        public DateTime CreatedAt { get; set; } = DateTime.Now;
        public DateTime EndDate { get; set; } = DateTime.Now.AddDays(90);
        public uint VotesCount { get; set; }

        [ForeignKey(nameof(UserId))]
        public User? User { get; set; }

        [ForeignKey(nameof(StatusId))]
        public PetitionStatus? Status { get; set; }

        [ForeignKey(nameof(SettingId))]
        public SystemSetting? Setting { get; set; }

        public ICollection<PetitionCategory> PetitionCategories { get; set; } = new List<PetitionCategory>();
        public ICollection<Vote> Votes { get; set; } = new List<Vote>();
        public ICollection<OfficialResponse> OfficialResponses { get; set; } = new List<OfficialResponse>();
        public ICollection<PetitionLog> Logs { get; set; } = new List<PetitionLog>();
    }
}