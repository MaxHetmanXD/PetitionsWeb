using Microsoft.EntityFrameworkCore;
using PetitionsWeb.Data;
using PetitionsWeb.Models;

namespace PetitionsWeb.Services
{
    public class ResponseService
    {
        private readonly IDbContextFactory<ApplicationDbContext> _dbFactory;

        public ResponseService(IDbContextFactory<ApplicationDbContext> dbFactory)
        {
            _dbFactory = dbFactory;
        }

        public async Task<List<OfficialResponse>> GetAllAsync()
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.OfficialResponses
                .AsNoTracking()
                .Include(r => r.Petition)
                .Include(r => r.Admin)
                .OrderByDescending(r => r.ResponseDate)
                .ToListAsync();
        }

        public async Task<OfficialResponse?> GetByIdAsync(ushort id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.OfficialResponses.AsNoTracking().FirstOrDefaultAsync(r => r.Id == id);
        }

        public async Task CreateAsync(OfficialResponse response)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            response.ResponseDate = DateTime.Now;
            db.OfficialResponses.Add(response);
            await db.SaveChangesAsync();
        }

        public async Task UpdateAsync(OfficialResponse response)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            db.OfficialResponses.Update(response);
            await db.SaveChangesAsync();
        }

        public async Task DeleteAsync(ushort id)
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            var response = await db.OfficialResponses.FindAsync(id);
            if (response != null)
            {
                db.OfficialResponses.Remove(response);
                await db.SaveChangesAsync();
            }
        }
    }
}