using Microsoft.EntityFrameworkCore;
using PetitionsWeb.Data;
using PetitionsWeb.Models;

namespace PetitionsWeb.Services
{
    public class PetitionService
    {
        private readonly IDbContextFactory<ApplicationDbContext> _dbFactory;

        public PetitionService(IDbContextFactory<ApplicationDbContext> dbFactory)
        {
            _dbFactory = dbFactory;
        }

        public async Task<List<Petition>> GetAllAsync(byte? statusId = null, byte? categoryId = null, string? search = null)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();

            var query = db.Petitions
                .AsNoTracking()
                .Include(p => p.User)
                .Include(p => p.Status)
                .Include(p => p.Setting)
                .Include(p => p.PetitionCategories)
                    .ThenInclude(pc => pc.Category)
                .AsQueryable();

            if (statusId.HasValue && statusId.Value > 0)
                query = query.Where(p => p.StatusId == statusId.Value);

            if (categoryId.HasValue && categoryId.Value > 0)
                query = query.Where(p => p.PetitionCategories.Any(pc => pc.CategoryId == categoryId.Value));

            if (!string.IsNullOrWhiteSpace(search))
            {
                var term = search.Trim().ToLower();
                query = query.Where(p => p.Title.ToLower().Contains(term) || p.Content.ToLower().Contains(term));
            }

            return await query.OrderByDescending(p => p.CreatedAt).ToListAsync();
        }

        public async Task<Petition?> GetByIdAsync(ushort id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.Petitions
                .AsNoTracking()
                .Include(p => p.User)
                .Include(p => p.Status)
                .Include(p => p.Setting)
                .Include(p => p.PetitionCategories)
                    .ThenInclude(pc => pc.Category)
                .Include(p => p.OfficialResponses)
                    .ThenInclude(r => r.Admin)
                .FirstOrDefaultAsync(p => p.Id == id);
        }

        public async Task<List<Petition>> GetByUserAsync(uint userId)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.Petitions
                .AsNoTracking()
                .Include(p => p.Status)
                .Include(p => p.Setting)
                .Where(p => p.UserId == userId)
                .OrderByDescending(p => p.CreatedAt)
                .ToListAsync();
        }

        public async Task CreateAsync(Petition petition, List<byte> categoryIds)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();

            petition.CreatedAt = DateTime.Now;
            petition.VotesCount = 0;

            db.Petitions.Add(petition);
            await db.SaveChangesAsync();

            foreach (var catId in categoryIds.Distinct())
            {
                db.PetitionCategories.Add(new PetitionCategory
                {
                    PetitionId = petition.Id,
                    CategoryId = catId
                });
            }

            await db.SaveChangesAsync();
        }

        public async Task UpdateAsync(Petition petition, List<byte> categoryIds, uint? modifierId = null)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();

            var existing = await db.Petitions
                .Include(p => p.PetitionCategories)
                .FirstOrDefaultAsync(p => p.Id == petition.Id);

            if (existing == null)
                return;

            existing.Title = petition.Title;
            existing.Content = petition.Content;
            existing.StatusId = petition.StatusId;
            existing.SettingId = petition.SettingId;
            existing.UserId = petition.UserId;

            db.PetitionCategories.RemoveRange(existing.PetitionCategories);
            foreach (var catId in categoryIds.Distinct())
            {
                db.PetitionCategories.Add(new PetitionCategory
                {
                    PetitionId = existing.Id,
                    CategoryId = catId
                });
            }

            await db.SaveChangesAsync();

            if (modifierId.HasValue)
            {
                await db.Database.ExecuteSqlInterpolatedAsync(
                    $"CALL Insert_Petition_Log({existing.Id}, {modifierId.Value})");
            }
        }

        public async Task DeleteAsync(ushort id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            var petition = await db.Petitions.FindAsync(id);
            if (petition != null)
            {
                db.Petitions.Remove(petition);
                await db.SaveChangesAsync();
            }
        }
    }
}