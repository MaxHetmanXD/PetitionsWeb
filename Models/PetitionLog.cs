using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PetitionsWeb.Models
{
    [Table("petition_log")]
    public class PetitionLog
    {
        [Key]
        [Column("Petition_Log_Id")]
        public uint PetitionLogId { get; set; }

        public ushort PetitionId { get; set; }
        public byte StatusId { get; set; }
        public uint VotesCount { get; set; }
        public DateTime ModifiedTime { get; set; }
        public uint? ModifierId { get; set; }

        [ForeignKey(nameof(PetitionId))]
        public Petition? Petition { get; set; }
    }
}