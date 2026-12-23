using Microsoft.EntityFrameworkCore;
using PetitionsWeb.Data;
using PetitionsWeb.Models;

namespace PetitionsWeb.Services
{
    public class StatusService
    {
        private readonly IDbContextFactory<ApplicationDbContext> _dbFactory;

        public StatusService(IDbContextFactory<ApplicationDbContext> dbFactory)
        {
            _dbFactory = dbFactory;
        }

        public async Task<List<PetitionStatus>> GetAllAsync()
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.PetitionStatuses.AsNoTracking().OrderBy(s => s.Id).ToListAsync();
        }

        public async Task<PetitionStatus?> GetByIdAsync(byte id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.PetitionStatuses.AsNoTracking().FirstOrDefaultAsync(s => s.Id == id);
        }

        public async Task CreateAsync(PetitionStatus status)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            db.PetitionStatuses.Add(status);
            await db.SaveChangesAsync();
        }

        public async Task UpdateAsync(PetitionStatus status)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            db.PetitionStatuses.Update(status);
            await db.SaveChangesAsync();
        }

        public async Task DeleteAsync(byte id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            var status = await db.PetitionStatuses.FindAsync(id);
            if (status != null)
            {
                db.PetitionStatuses.Remove(status);
                await db.SaveChangesAsync();
            }
        }
    }
}