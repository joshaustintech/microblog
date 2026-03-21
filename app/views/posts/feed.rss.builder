xml.instruct! :xml, version: "1.0"
xml.rss version: "2.0" do
  xml.channel do
    xml.title "Microblog"
    xml.link root_url
    xml.description "A microblog"
    xml.language "en-us"

    @posts.each do |post|
      xml.item do
        xml.title post.content.truncate(50)
        xml.description post.content
        xml.pubDate post.created_at.to_fs(:rfc822)
        xml.guid post_url(post)
        xml.link post_url(post)
      end
    end
  end
end
