module ReVIEW
  class Compiler
    defblock :flat, 0..1
    defblock :chaptercover, 3..3
    definline :scaleicon
  end

  class HTMLBuilder
    def flat(lines, caption = nil)
      puts %Q(<div class="flat">#{lines.join("\n")}</div>)
    end

    def chaptercover(lines, chapter_title, image_path, lead_text)
      puts %Q(<div class="chapter-cover">)
      puts %Q(= #{chapter_title}\n)
      puts %Q(<img src="#{image_path}" alt="#{chapter_title}" class="chapter-image">)
      puts %Q(<p class="chapter-lead">#{lead_text}</p>)
      puts "</div>"
    end

    def inline_scaleicon(id)
      scale = "1em"
      "<img src=\"images/icons/#{id}\" style=\"width: #{scale}; height: #{scale};\" alt=\"#{id}\">"
    end
  end

  class LATEXBuilder
    def flat(lines, caption = nil)
      puts '\begin{center}'
      puts '\begin{minipage}[t]{\linewidth}'
      lines.join("\n").split("\n").each do |line|
        next if line.to_s.strip.empty?
        puts "\\includegraphics[width=0.25\\linewidth]{images/#{line.to_s.strip}}"
        puts "\\hspace{0.05\\linewidth}"
      end
      puts '\end{minipage}'
      puts '\end{center}'
    end

    def chaptercover(lines, chapter_title, image_path, lead_text)
      puts '\stepcounter{chapter}'
      puts '\addcontentsline{toc}{chapter}{第\arabic{chapter}章　' + escape(chapter_title) + '}'
      puts '\chaptercoverpagecontent{' + escape(chapter_title) + '}{' + image_path + '}{' + escape(lead_text) + '}'
    end

    def inline_scaleicon(id)
      latex_scale = "1em"
      # -0.5ptだけ下に配置するために\raiseboxを使うにゃ！
      "\\includegraphics[width=#{latex_scale}]{images/icons/#{id}}"
    end
  end
end
