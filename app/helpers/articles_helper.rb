require 'cgi'
require 'json'

module ArticlesHelper
  def display_content(content)
    # Return an empty string if content is nil or empty to prevent errors
    return "" if content.blank?

    parsed_content = JSON.parse(content)
    content_html = parsed_content["blocks"].map do |block|
      case block["type"]
      when 'paragraph'
        "<p>#{block['data']['text']}</p>"
      when 'header'
        "<h#{block['data']['level']}>#{block['data']['text']}</h#{block['data']['level']}>"
      when 'list'
        # Correctly access the 'content' key for each list item
        list_items = block['data']['items'].map { |item|
          "<li>#{item['content']}</li>"
        }.join

        # Support for ordered lists if 'style' is 'ordered'
        tag = block['data']['style'] == 'ordered' ? 'ol' : 'ul'
        "<#{tag}>#{list_items}</#{tag}>"
      when "code"
        escaped_code = CGI.escapeHTML(block['data']['code'])
        "<pre><code>#{escaped_code}</code></pre>"
      else
        ""
      end
    end
    content_html.join.html_safe
  end
end