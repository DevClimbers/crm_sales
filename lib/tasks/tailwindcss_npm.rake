Rake::Task["tailwindcss:build"].clear

namespace :tailwindcss do
  desc "Build Tailwind CSS via npm (with DaisyUI)"
  task build: [:environment] do
    system("npm run build:css", exception: true)
  end
end
