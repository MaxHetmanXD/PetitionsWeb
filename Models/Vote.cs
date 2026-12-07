using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PetitionsWeb.Models
{
    [Table("vote")]
    public class Vote
    {
        [Key]
        public uint Id { get; set; }

        public ushort PetitionId { get; set; }
        public uint UserId { get; set; }
        public DateTime VoteDate { get; set; } = DateTime.Now;

        [ForeignKey(nameof(PetitionId))]
        public Petition? Petition { get; set; }

        [ForeignKey(nameof(UserId))]
        public User? User { get; set; }
    }
}