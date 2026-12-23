using Microsoft.EntityFrameworkCore;
using PetitionsWeb.Data;
using PetitionsWeb.Models;

namespace PetitionsWeb.Services
{
    public class LogService
    {
        private readonly IDbContextFactory<ApplicationDbContext> _dbFactory;

        public LogService(IDbContextFactory<ApplicationDbContext> dbFactory)
        {
            _dbFactory = dbFactory;
        }

        public async Task<List<PetitionLog>> GetAllAsync()
        {
            await using var db = await _dbFactory.CreateDbContextAsync();
            return await db.PetitionLogs
                .AsNoTracking()
                .Include(l => l.Petition)
                .OrderByDescending(l => l.ModifiedTime)
                .ToListAsync();
        }
    }
}