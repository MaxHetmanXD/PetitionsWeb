using Google.Protobuf.Reflection;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PetitionsWeb.Models
{
    [Table("systemsetting")]
    public class SystemSetting
    {
        [Key]
        public byte Id { get; set; }

        public uint AdminId { get; set; }

        [Range(1, 1000000, ErrorMessage = "Кількість голосів має бути більшою за 0")]
        public uint RequiredVotes { get; set; } = 1000;

        [Range(1, 365, ErrorMessage = "Тривалість має бути від 1 до 365 днів")]
        public ushort DurationDays { get; set; } = 90;

        public DateTime UpdatedAt { get; set; } = DateTime.Now;

        [ForeignKey(nameof(AdminId))]
        public User? Admin { get; set; }

        public ICollection<Petition> Petitions { get; set; } = new List<Petition>();
    }
}