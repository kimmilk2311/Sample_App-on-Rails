module ApplicationHelper
  def full_title(page_title)
    base_title = "Ruby on Rails Tutorial Sample App"
    if page_title.empty?
      base_title
    else
      "#{base_title} | #{page_title}"
    end
  end

  def debug(params)
    content_tag :pre, class: "debug_dump" do
      "---\ncontroller: #{params[:controller]}\naction: #{params[:action]}\nid: #{params[:id]}"
    end
  end
end
