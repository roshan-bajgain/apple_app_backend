namespace :demo do
  desc "Prepare the online demo: product pictures and the admin account"
  task prepare: :environment do
    # Free hosts wipe the disk on every restart, so put the pictures of the
    # starter products back where the app looks for them.
    MenuItem.find_each do |item|
      next if item.image.path.blank? || File.exist?(item.image.path)

      source = Rails.root.join("app/assets/images", File.basename(item.image.path))
      next unless source.exist?

      FileUtils.mkdir_p(File.dirname(item.image.path))
      FileUtils.cp(source, item.image.path)
    end

    email = ENV["ADMIN_EMAIL"].to_s.strip
    password = ENV["ADMIN_PASSWORD"].to_s
    if email.present? && password.present? && !User.exists?(email: email)
      User.create!(email: email, full_name: "Admin", password: password, admin: true)
    end
  end
end
