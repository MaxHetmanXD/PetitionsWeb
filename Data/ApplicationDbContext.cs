using Microsoft.EntityFrameworkCore;
using PetitionsWeb.Models;

namespace PetitionsWeb.Data
{
    public class ApplicationDbContext : DbContext
    {
        public ApplicationDbContext(DbContextOptions<ApplicationDbContext> options)
            : base(options)
        {
        }

        public DbSet<User> Users => Set<User>();
        public DbSet<Category> Categories => Set<Category>();
        public DbSet<PetitionStatus> PetitionStatuses => Set<PetitionStatus>();
        public DbSet<SystemSetting> SystemSettings => Set<SystemSetting>();
        public DbSet<Petition> Petitions => Set<Petition>();
        public DbSet<PetitionCategory> PetitionCategories => Set<PetitionCategory>();
        public DbSet<OfficialResponse> OfficialResponses => Set<OfficialResponse>();
        public DbSet<Vote> Votes => Set<Vote>();
        public DbSet<PetitionLog> PetitionLogs => Set<PetitionLog>();

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            modelBuilder.Entity<PetitionCategory>()
                .HasKey(pc => new { pc.PetitionId, pc.CategoryId });

            modelBuilder.Entity<PetitionCategory>()
                .HasOne(pc => pc.Petition)
                .WithMany(p => p.PetitionCategories)
                .HasForeignKey(pc => pc.PetitionId)
                .OnDelete(DeleteBehavior.Cascade);

            modelBuilder.Entity<PetitionCategory>()
                .HasOne(pc => pc.Category)
                .WithMany(c => c.PetitionCategories)
                .HasForeignKey(pc => pc.CategoryId)
                .OnDelete(DeleteBehavior.Cascade);

            modelBuilder.Entity<Category>()
                .HasOne(c => c.ParentCategory)
                .WithMany(c => c.SubCategories)
                .HasForeignKey(c => c.ParentCategoryId)
                .OnDelete(DeleteBehavior.SetNull);

            modelBuilder.Entity<User>()
                .HasIndex(u => u.Email)
                .IsUnique();

            modelBuilder.Entity<Vote>()
                .HasIndex(v => new { v.PetitionId, v.UserId })
                .IsUnique();
        }
    }
}