using PetitionsWeb.Components;
using Microsoft.EntityFrameworkCore;
using PetitionsWeb.Data;
using PetitionsWeb.Services;

namespace PetitionsWeb
{
    public class Program
    {
        public static void Main(string[] args)
        {
            var builder = WebApplication.CreateBuilder(args);

            var connectionString = builder.Configuration.GetConnectionString("DefaultConnection")
            ?? throw new InvalidOperationException("Рядок підключення 'DefaultConnection' не знайдено.");

            builder.Services.AddDbContextFactory<ApplicationDbContext>(options =>
                options.UseMySQL(connectionString));

            builder.Services.AddScoped<AuthService>();
            builder.Services.AddScoped<UserService>();
            builder.Services.AddScoped<CategoryService>();
            builder.Services.AddScoped<StatusService>();
            builder.Services.AddScoped<SettingService>();
            builder.Services.AddScoped<PetitionService>();
            builder.Services.AddScoped<ResponseService>();
            builder.Services.AddScoped<VoteService>();
            builder.Services.AddScoped<LogService>();

            // Add services to the container.
            builder.Services.AddRazorComponents()
                .AddInteractiveServerComponents();

            var app = builder.Build();

            // Configure the HTTP request pipeline.
            if (!app.Environment.IsDevelopment())
            {
                app.UseExceptionHandler("/Error");
                // The default HSTS value is 30 days. You may want to change this for production scenarios, see https://aka.ms/aspnetcore-hsts.
                app.UseHsts();
            }

            app.UseStatusCodePagesWithReExecute("/not-found", createScopeForStatusCodePages: true);
            app.UseHttpsRedirection();

            app.UseAntiforgery();

            app.MapStaticAssets();
            app.MapRazorComponents<App>()
                .AddInteractiveServerRenderMode();

            app.Run();
        }
    }
}
