#!/usr/bin/env bash

# BashBlog, a simple blog system written in a single bash script
# (C) Carlos Fenollosa <carlos@cfenollosa.com>, 2011-2026 and contributors
# https://github.com/cfenollosa/bashblog/contributors
# Check out README.md for more details

# Global variables
# It is recommended to perform a 'rebuild' after changing any of this in the code

# Config file. Any settings "key=value" written there will override the
# global_variables defaults. Useful to avoid editing bb.sh and having to deal
# with merges in VCS
global_config=".config"

# This function will load all the variables defined here. They might be overridden
# by the 'global_config' file contents
global_variables() {
	global_software_name="bashblog"
	global_software_version="2.16-tilde.1"

	# Blog title
	global_title="my tildelog"
	# The typical subtitle for each blog
	global_description="a blog about tildes"
	# The public base URL for this blog
	global_url="https://tilde.club/~$USER/blog"

	# Your name
	global_author="~$USER"
	# You can use twitter or facebook or anything for global_author_url
	global_author_url="https://tilde.club/~$USER/"
	# Your email
	global_email="$USER@tilde.club"

	# CC by-nc-nd is a good starting point, you can change this to "&copy;" for Copyright
	global_license="CC by-nc-nd"


	# Leave this empty (i.e. "") if you don't want to use feedburner, 
	# or change it to your own URL
	global_feedburner=""

	# Change this to your username if you want Twitter cards or comments
	global_twitter_username=""
	# Set to a non-empty value to disable Twitter comments but keep cards
	global_no_twitter_comments=""
	# Default image for social previews (absolute URL recommended)
	global_twitter_card_image=""
	# Set this to false for a Twitter button with share count. The cookieless version
	# is just a link.
	global_twitter_cookieless="true"
	# Default search page, where tweets more than a week old are hidden
	global_twitter_search="twitter"

	# Blog generated files
	# index page of blog (it is usually good to use "index.html" here)
	index_file="index.html"
	number_of_index_articles="10"
	# global archive
	archive_index="all_posts.html"
	tags_index="all_tags.html"

	# ignore gophermap file
	gophermap="gophermap"

	# Non blogpost files. Bashblog will ignore these. Useful for static pages and custom content
	# Add them as a bash array, e.g. non_blogpost_files=("news.html" "test.html")
	non_blogpost_files=()

	# feed file (rss in this case)
	blog_feed="feed.rss"
	number_of_feed_articles="50"
	# HTML included before and after each RSS entry
	feed_header_file=""
	feed_footer_file=""
	# Set to "yes" to generate a separate RSS feed for each tag
	category_feeds=""
	# "cut" blog entry when putting it to index page. Leave blank for full articles in front page
	# i.e. include only up to first '<hr>', or '----' in markdown
	cut_do="cut"
	# When cutting, cut also tags? If "no", tags will appear in index page for cut articles
	cut_tags="yes"
	# Regexp matching the HTML line where to do the cut
	# note that slash is regexp separator so you need to prepend it with backslash
	cut_line='<hr ?\/?>'
	# save markdown file when posting with "bb post -m". Leave blank to discard it.
	save_markdown="yes"
	# prefix for tags/categories files
	# please make sure that no other html file starts with this prefix
	prefix_tags="tag_"
	# Triples: tag name, short description, HTML introduction
	tags_descriptions=()
	# Set to "staticpage" (or another tag) to enable managed static pages
	# Disabled by default so existing tags retain their meaning
	staticpage_tag=""
	# personalized header and footer (only if you know what you're doing)
	# DO NOT name them .header.html, .footer.html or they will be overwritten
	# leave blank to generate them, recommended
	header_file=""
	footer_file=""
	# extra content to add just after we open the <body> tag
	# and before the actual blog content
	body_begin_file=""
	# Extra content to add just before closing </body>
	body_end_file=""
	# Extra content only on the homepage, after body_begin_file
	body_begin_file_index=""
	# CSS files to include on every page, f.ex. css_include=('main.css' 'blog.css')
	# leave empty to use generated
	css_include=()
	# HTML files to exclude from index, f.ex. post_exclude=('imprint.html 'aboutme.html')
	html_exclude=()

	# Localization and i18n
	# "Comments?" (used in twitter link after every post)
	template_comments="comments?"
	# "Read more..." (link under cut article on index page)
	template_read_more="read more..."
	# "View more posts" (used on bottom of index page as link to archive)
	template_archive="archive"
	# "All posts" (title of archive page)
	template_archive_title="all posts"
	# "All tags"
	template_tags_title="all tags"
	# "posts" (on "All tags" page, text at the end of each tag line, like "2. Music - 15 posts")
	template_tags_posts="posts"
	template_tags_posts_2_4="posts"  # Some slavic languages use a different plural form for 2-4 items
	template_tags_posts_singular="post"
	template_tags_feed="feed"
	# "Posts tagged" (text on a title of a page with index of one tag, like "My Blog - Posts tagged "Music"")
	template_tag_title="posts tagged"
	# "Tags:" (beginning of line in HTML file with list of all tags for this article)
	template_tags_line_header="tags:"
	# "Back to the index page" (used on archive page, it is link to blog index)
	template_archive_index_page="back home"
	# "Subscribe" (used on bottom of index page, it is link to RSS feed)
	template_subscribe="rss"
	# "Subscribe to this page..." (used as text for browser feed button that is embedded to html)
	template_subscribe_browser_button="subscribe to this page..."
	# "Tweet" (used as twitter text button for posting to twitter)
	template_twitter_button="tweet"
	template_twitter_comment="&lt;type your comment here but please leave the URL so that other people can follow the comments&gt;"
	
	# The locale to use for the dates displayed on screen
	date_format="%B %d, %Y"
	date_locale="C"
	date_inpost="bashblog_timestamp"
	# Don't change these dates
	date_format_full="%a, %d %b %Y %H:%M:%S %z"
	date_format_timestamp="%Y%m%d%H%M.%S"
	date_allposts_header="%B %Y"

	# Perform the post title -> filename conversion
	# Experts only. You may need to tune the locales too
	# Leave empty for no conversion, which is not recommended
	# This default filter respects backwards compatibility
	convert_filename="iconv -f utf-8 -t ascii//translit | sed 's/^-*//' | tr [:upper:] [:lower:] | tr ' ' '-' | tr -dc '[:alnum:]-'"

	# URL where you can view the post while it's being edited
	# same as global_url by default
	# You can change it to path on your computer, if you write posts locally
	# before copying them to the server
	preview_url=""

	# Markdown location. Trying to autodetect by default.
	# The invocation must support the signature 'markdown_bin in.md > out.html'
	[[ -f Markdown.pl ]] && markdown_bin=./Markdown.pl || markdown_bin=$(which Markdown.pl 2>/dev/null || which markdown 2>/dev/null)
}

# Check for the validity of some variables
# DO NOT EDIT THIS FUNCTION unless you know what you're doing
global_variables_check() {
	[[ $header_file == .header.html ]] &&
		echo "Please check your configuration. '.header.html' is not a valid value for the setting 'header_file'" &&
		exit 1
	[[ $footer_file == .footer.html ]] &&
		echo "Please check your configuration. '.footer.html' is not a valid value for the setting 'footer_file'" &&
		exit 1
	(( ${#tags_descriptions[@]} % 3 )) &&
		echo "Please check your configuration. 'tags_descriptions' requires three elements per tag" >&2 &&
		exit 1
}


# Test if the markdown script is working correctly
test_markdown() {
	[[ -n $markdown_bin ]] &&
		(
		[[ $("$markdown_bin" <<< $'line 1\n\nline 2') == $'<p>line 1</p>\n\n<p>line 2</p>' ]] ||
		[[ $("$markdown_bin" <<< $'line 1\n\nline 2') == $'<p>line 1</p>\n<p>line 2</p>' ]]
		)
}


# Parse a Markdown file into HTML and return the generated file
markdown() {
	out=${1%.md}.html
	while [[ -f $out ]]; do out=${out%.html}.$RANDOM.html; done
	$markdown_bin "$1" > "$out"
	echo "$out"
}

# Reads HTML file from stdin, prints its content to stdout
# $1    where to start ("text" or "entry")
# $2    where to stop ("text" or "entry")
# $3    "cut" to remove text from <hr /> to <!-- text end -->
#       note that this does not remove <hr /> line itself,
#       so you can see if text was cut or not
get_html_file_content() {
	awk "/<!-- $1 begin -->/, /<!-- $2 end -->/{
		if (!/<!-- $1 begin -->/ && !/<!-- $2 end -->/) print
		if (\"$3\" == \"cut\" && /$cut_line/){
			if (\"$2\" == \"text\") exit # no need to read further
			while (getline > 0 && !/<!-- text end -->/) {
				if (\"$cut_tags\" == \"no\" && /^<p>$template_tags_line_header/ ) print 
			}
		}
	}"
}

# Edit an existing, published .html file while keeping its original timestamp
# Please note that this function does not automatically republish anything, as
# it is usually called from 'main'.
#
# Note that it edits HTML file, even if you wrote the post as markdown originally
# Note that if you edit title then filename might also change
#
# $1 	the file to edit
# $2	(optional) edit mode:
#	"keep" to keep old filename
#	"full" to edit full HTML, and not only text part (keeps old filename)
#	leave empty for default behavior (edit only text part and change name)
edit() {
	[[ ! -f "${1%%.*}.html" ]] && echo "Can't edit post "${1%%.*}.html", did you mean to use \"bb.sh post <draft_file>\"?" && exit 1
	# Original post timestamp
	edit_timestamp=$(LC_ALL=C date -r "${1%%.*}.html" +"$date_format_full" )
	touch_timestamp=$(LC_ALL=C date -r "${1%%.*}.html" +"$date_format_timestamp")
	tags_before=$(tags_in_post "${1%%.*}.html")
	if [[ $2 == full ]]; then
		$EDITOR "$1"
		filename=$1
	else
		if [[ ${1##*.} == md ]]; then
			test_markdown
			if (($? != 0)); then
				echo "Markdown is not working, please edit HTML file directly."
				exit 1
			fi
			# editing markdown file
			$EDITOR "$1"
			TMPFILE=$(markdown "$1")
			filename=${1%%.*}.html
		else
			# Create the content file
			TMPFILE=$(basename "$1").$RANDOM.html
			# Title
			get_post_title "$1" > "$TMPFILE"
			# Post text with plaintext tags
			get_html_file_content 'text' 'text' <"$1" | sed -E "/^<p( hidden)?>$template_tags_line_header/ { s/^<p hidden>/<p>/; s|<a href='$prefix_tags([^']*)\\.html'>\\1</a>|\\1|g; }" >> "$TMPFILE"
			$EDITOR "$TMPFILE"
			filename=$1
		fi
		rm "$filename"
		if [[ $2 == keep ]]; then
			parse_file "$TMPFILE" "$edit_timestamp" "$filename"
		else
			parse_file "$TMPFILE" "$edit_timestamp" # this command sets $filename as the html processed file
			[[ ${1##*.} == md ]] && mv "$1" "${filename%%.*}.md" 2>/dev/null
		fi
		rm "$TMPFILE"
	fi
	touch -t "$touch_timestamp" "$filename"
	# A renamed post must not recreate its old filename.
	[[ -f $1 && $1 != "$filename" ]] && touch -t "$touch_timestamp" "$1"
	chmod 644 "$filename"
	echo "Posted $filename"
	tags_after=$(tags_in_post "$filename")
	relevant_tags=$(echo "$tags_before $tags_after" | tr ',' ' ' | tr ' ' '\n' | sort -u | tr '\n' ' ')
	if [[ ! -z $relevant_tags ]]; then
		rebuild_tags "$relevant_tags" "$filename"
	fi
}

# Escape text for an HTML attribute without double-escaping existing entities.
html_attribute() {
	printf '%s' "$1" | sed -E 's/&/\&amp;/g; s/&amp;([[:alpha:]][[:alnum:]]*|#[0-9]+|#[xX][0-9a-fA-F]+);/\&\1;/g; s/</\&lt;/g; s/>/\&gt;/g; s/"/\&quot;/g'
}

# Resolve a URL relative to the blog or the current post.
absolute_url() {
	local url=$1 base=${global_url%/} scheme=${global_url%%://*} rest=${global_url#*://}
	case $url in
		//*) printf '%s:%s' "$scheme" "$url" ;;
		/*) printf '%s://%s%s' "$scheme" "${rest%%/*}" "$url" ;;
		\#*|\?*) printf '%s%s' "$2" "$url" ;;
		*) if [[ $url =~ ^[a-zA-Z][a-zA-Z0-9+.-]*: ]]; then
			printf '%s' "$url"
		else
			printf '%s/%s' "$base" "${url#./}"
		fi ;;
	esac
}

# Open Graph metadata for every page, plus Twitter cards when configured.
# $1 post content, $2 title, $3 index page (yes/no), $4 public page filename
twitter_card() {
	local post_type=article description=$global_description image="" page_url="${global_url%/}/$4" tag
	[[ $3 == yes ]] && post_type=website
	if [[ $post_type == article ]]; then
		description=$(grep -vE "^<p( hidden)?>$template_tags_line_header" "$1" | sed 's/<[^>]*>//g' | tr '\n' ' ')
		description=${description:0:250}
		# Read image tags in document order; accept either kind of quoted src.
		image=$(awk -v sq="'" '
			BEGIN { RS="<"; pattern="[[:space:]]src[[:space:]]*=[[:space:]]*(\"[^\"]*\"|" sq "[^" sq "]*" sq ")" }
			/^[Ii][Mm][Gg][[:space:]]/ {
				sub(/>.*/, "")
				if (match($0, pattern)) {
					value=substr($0, RSTART, RLENGTH)
					sub(/^[^=]*=[[:space:]]*/, "", value)
					print substr(value, 2, length(value)-2)
					exit
				}
			}' "$1")
	elif [[ $4 == "$prefix_tags"*.html ]]; then
		tag=${4#"$prefix_tags"}
		description=$(tag_description "${tag%.html}" 1)
		[[ -n $description ]] || description=$global_description
	fi
	[[ -n $image ]] || image=$global_twitter_card_image
	[[ -z $image ]] || image=$(absolute_url "$image" "$page_url")
	echo "<meta property=\"og:type\" content=\"$post_type\" />"
	echo "<meta property=\"og:title\" content=\"$(html_attribute "$2")\" />"
	echo "<meta property=\"og:description\" content=\"$(html_attribute "$description")\" />"
	echo "<meta property=\"og:url\" content=\"$(html_attribute "$page_url")\" />"
	[[ -n $image ]] && echo "<meta property=\"og:image\" content=\"$(html_attribute "$image")\" />"
	[[ -z $global_twitter_username ]] && return
	echo '<meta name="twitter:card" content="summary" />'
	echo "<meta name=\"twitter:site\" content=\"$(html_attribute "@$global_twitter_username")\" />"
	echo "<meta name=\"twitter:title\" content=\"$(html_attribute "$2")\" />"
	echo "<meta name=\"twitter:description\" content=\"$(html_attribute "$description")\" />"
	[[ -n $image ]] && echo "<meta name=\"twitter:image\" content=\"$(html_attribute "$image")\" />"
}

# Adds the code needed by the twitter button
#
# $1 the post URL
twitter() {
	[[ -z $global_twitter_username || -n $global_no_twitter_comments ]] && return

	if [[ $global_twitter_cookieless == true ]]; then 
		id=$RANDOM

		search_engine="https://twitter.com/search?q="

		echo "<p id='twitter'><a href='http://twitter.com/intent/tweet?url=$1&text=$template_twitter_comment&via=$global_twitter_username'>$template_comments $template_twitter_button</a> "
		echo "<a href='$search_engine""$1'><span id='count-$id'></span></a>&nbsp;</p>"
		return;
	else 
		echo "<p id='twitter'>$template_comments&nbsp;"; 
	fi

	echo "<a href=\"https://twitter.com/share\" class=\"twitter-share-button\" data-text=\"$template_twitter_comment\" data-url=\"$1\""
	echo " data-via=\"$global_twitter_username\""
	echo ">$template_twitter_button</a>	<script>!function(d,s,id){var js,fjs=d.getElementsByTagName(s)[0];if(!d.getElementById(id)){js=d.createElement(s);js.id=id;js.src=\"//platform.twitter.com/widgets.js\";fjs.parentNode.insertBefore(js,fjs);}}(document,\"script\",\"twitter-wjs\");</script>"
	echo "</p>"
}

# Check if the file is a 'boilerplate' (i.e. not a post)
# The return values are designed to be used like this inside a loop:
# is_boilerplate_file <file> && continue
#
# $1 the file
#
# Return 0 (bash return value 'true') if the input file is an index, feed, etc
# or 1 (bash return value 'false') if it is a blogpost
is_boilerplate_file() {
	name=${1#./}
	local include
	for include in "$feed_header_file" "$feed_footer_file" "$body_begin_file_index"; do
		[[ -n $include && ( $name == "${include#./}" || $PWD/$name == "$include" ) ]] && return 0
	done
	# First check against user-defined non-blogpost pages
	for item in "${non_blogpost_files[@]}"; do
		[[ "$name" == "$item" ]] && return 0
	done

	case $name in
	( "$index_file" | "$archive_index" | "$gophermap" | "$tags_index" | "$footer_file" | "$header_file" | "$global_analytics_file" | "$prefix_tags"* )
		return 0 ;;
	( * ) # Check for excluded
		for excl in "${html_exclude[@]}"; do
			[[ $name == "$excl" ]] && return 0
		done
		return 1 ;;
	esac
}

# Managed static pages are opt-in. The tag is retained in the HTML for editing.
is_staticpage() {
	[[ -n $staticpage_tag ]] || return 1
	local tag
	for tag in $(tags_in_post "$1"); do
		[[ $tag == "$staticpage_tag" ]] && return 0
	done
	return 1
}

# Adds all the bells and whistles to format the html page
# Every blog post is marked with a <!-- entry begin --> and <!-- entry end -->
# which is parsed afterwards in the other functions. There is also a marker
# <!-- text begin --> to determine just the beginning of the text body of the post
#
# $1     a file with the body of the content
# $2     the output file
# $3     "yes" if we want to generate the index.html,
#        "no" to insert new blog posts
# $4     title for the html header
# $5     original blog timestamp
# $6     post author
create_html_page() {
	content=$1
	filename=$2
	index=$3
	title=$4
	timestamp=$5
	author=$6
	local staticpage="" page_url=${filename#./} tag_feed
	[[ $index == no ]] && is_staticpage "$content" && staticpage=" hidden"
	page_url=${page_url%.rebuilt}
	page_url=${page_url%.tmp}
	[[ $page_url == "$index_file".* ]] && page_url=$index_file

	# Create the actual blog post
	# html, head
	{
		cat ".header.html"
		echo "<title>$title</title>"
		twitter_card "$content" "$title" "$index" "$page_url"
		if [[ $category_feeds == yes && $page_url == "$prefix_tags"*.html ]]; then
			tag_feed=${page_url%.html}.rss
			if is_category_feed "$tag_feed"; then
				echo "<link rel=\"alternate\" type=\"application/rss+xml\" title=\"$(html_attribute "$title")\" href=\"$(html_attribute "$tag_feed")\" />"
			fi
		fi
		echo "</head><body>"
		# stuff to add before the actual body content
		[[ -n $body_begin_file ]] && cat "$body_begin_file"
		[[ $page_url == "$index_file" && -n $body_begin_file_index ]] && cat "$body_begin_file_index"
		# body divs
		echo '<div id="divbodyholder">'
		echo '<div class="headerholder"><div class="header">'
		# blog title
		echo '<div id="title">'
		cat .title.html
		echo '</div></div></div>' # title, header, headerholder
		echo '<div id="divbody"><div class="content">'

		file_url=${filename#./}
		file_url=${file_url%.rebuilt} # Get the correct URL when rebuilding
		# one blog entry
		if [[ $index == no ]]; then
			echo '<!-- entry begin -->' # marks the beginning of the whole post
			echo "<h3$staticpage><a class=\"ablack\" href=\"$file_url\">"
			# remove possible <p>'s on the title because of markdown conversion
			title=${title//<p>/}
			title=${title//<\/p>/}
			echo "$title"
			echo '</a></h3>'
			if [[ -z $timestamp ]]; then
				echo "<!-- $date_inpost: #$(LC_ALL=$date_locale date +"$date_format_timestamp")# -->"
			else
				echo "<!-- $date_inpost: #$(LC_ALL=$date_locale date +"$date_format_timestamp" --date="$timestamp")# -->"
			fi
			if [[ -z $timestamp ]]; then
				echo -n "<div class=\"subtitle\"$staticpage>$(LC_ALL=$date_locale date +"$date_format")"
			else
				echo -n "<div class=\"subtitle\"$staticpage>$(LC_ALL=$date_locale date +"$date_format" --date="$timestamp")"
			fi
			[[ -n $author ]] && echo -e " &mdash; \n$author"
			echo "</div>"
			echo '<!-- text begin -->' # This marks the text body, after the title, date...
		fi
		if [[ $index == no ]]; then
			sed -E "s/^<p( hidden)?>$template_tags_line_header/<p$staticpage>$template_tags_line_header/" "$content"
		else
			cat "$content"
		fi
		if [[ $index == no ]]; then
			echo -e '\n<!-- text end -->'

			[[ -z $staticpage ]] && twitter "$global_url/$file_url"

			echo '<!-- entry end -->' # absolute end of the post
		fi

		echo '</div>' # content

		# page footer
		cat .footer.html
		# close divs
		echo '</div></div>' # divbody and divbodyholder 
		[[ -n $body_end_file ]] && cat "$body_end_file"
		echo '</body></html>'
	} > "$filename"
}

# Parse the plain text file into an html file
#
# $1    source file name
# $2    (optional) timestamp for the file
# $3    (optional) destination file name
# note that although timestamp is optional, something must be provided at its
# place if destination file name is provided, i.e:
# parse_file source.txt "" destination.html
parse_file() {
	# Read for the title and check that the filename is ok
	title=""
	while IFS='' read -r line; do
		if [[ -z $title ]]; then
			# remove extra <p> and </p> added by markdown
			title=$(echo "$line" | sed 's/<\/*p>//g')
			if [[ -n $3 ]]; then
				filename=$3
			else
				filename=$title
				[[ -n $convert_filename ]] &&
					filename=$(echo "$title" | eval "$convert_filename")
				[[ -n $filename ]] || 
					filename=$RANDOM # don't allow empty filenames

				filename=$filename.html

				# Check for duplicate file names
				while [[ -f $filename ]]; do
					filename=${filename%.html}$RANDOM.html
				done
			fi
			content=$filename.tmp
		# Parse possible tags
		elif [[ $line == "<p>$template_tags_line_header"* ]]; then
			tags=$(echo "$line" | cut -d ":" -f 2- | sed -e 's/<\/p>//g' -e 's/^ *//' -e 's/ *$//' -e 's/, /,/g')
			IFS=, read -r -a array <<< "$tags"

			echo -n "<p>$template_tags_line_header " >> "$content"
			for item in "${array[@]}"; do
				echo -n "<a href='$prefix_tags$item.html'>$item</a>, "
			done | sed 's/, $/<\/p>/g' >> "$content"
		else
			echo "$line" >> "$content"
		fi
	done < "$1"

	# Create the actual html page
	create_html_page "$content" "$filename" no "$title" "$2" "$global_author"
	rm "$content"
}

# Manages the creation of the text file and the parsing to html file
# also the drafts
write_entry() {
	test_markdown && fmt=md || fmt=html
	f=$2
	[[ $2 == -html ]] && fmt=html && f=$3

	if [[ -n $f ]]; then
		TMPFILE=$f
		if [[ ! -f $TMPFILE ]]; then
			echo "The file doesn't exist"
			delete_includes
			exit 1
		fi
		# guess format from TMPFILE
		extension=${TMPFILE##*.}
		[[ $extension == md || $extension == html ]] && fmt=$extension
		# but let user override it (`bb.sh post -html file.md`)
		[[ $2 == -html ]] && fmt=html
		# Test if Markdown is working before re-posting a .md file
		if [[ $extension == md ]]; then
			test_markdown
			if (($? != 0)); then
				echo "Markdown is not working, please edit HTML file directly."
				exit 1
			fi
		fi
	else
		TMPFILE=.entry-$RANDOM.$fmt
		echo -e "Title on this line\n" >> "$TMPFILE"

		[[ $fmt == html ]] && cat << EOF >> "$TMPFILE"
<p>The rest of the text file is an <b>html</b> blog post. The process will continue as soon
as you exit your editor.</p>

<p>$template_tags_line_header keep-this-tag-format, tags-are-optional, example</p>
EOF
		[[ $fmt == md ]] && cat << EOF >> "$TMPFILE"
The rest of the text file is a **Markdown** blog post. The process will continue
as soon as you exit your editor.

$template_tags_line_header keep-this-tag-format, tags-are-optional, beware-with-underscores-in-markdown, example
EOF
	fi
	chmod 600 "$TMPFILE"

	post_status="E"
	filename=""
	while [[ $post_status != "p" && $post_status != "P" ]]; do
		[[ -n $filename ]] && rm "$filename" # Delete the generated html file, if any
		$EDITOR "$TMPFILE"
		if [[ $fmt == md ]]; then
			html_from_md=$(markdown "$TMPFILE")
			parse_file "$html_from_md"
			rm "$html_from_md"
		else
			parse_file "$TMPFILE" # this command sets $filename as the html processed file
		fi

		chmod 644 "$filename"
		[[ -n $preview_url ]] || preview_url=$global_url
		echo "To preview the entry, open $preview_url/$filename in your browser"

		echo -n "[P]ost this entry, [E]dit again, [D]raft for later? (p/E/d) "
		read -r post_status
		if [[ $post_status == d || $post_status == D ]]; then
			mkdir -p "drafts/"
			chmod 700 "drafts/"

			title=$(head -n 1 "$TMPFILE")
			[[ -n $convert_filename ]] && title=$(echo "$title" | eval "$convert_filename")
			[[ -n $title ]] || title=$RANDOM

			draft=drafts/$title.$fmt
			mv "$TMPFILE" "$draft"
			chmod 600 "$draft"
			rm "$filename"
			delete_includes
			echo "Saved your draft as '$draft'"
			exit
		fi
	done

	if [[ $fmt == md && -n $save_markdown ]]; then
		mv "$TMPFILE" "${filename%%.*}.md"
	else
		rm "$TMPFILE"
	fi
	chmod 644 "$filename"
	echo "Posted $filename"
	relevant_tags=$(tags_in_post "$filename")
	if [[ -n $relevant_tags ]]; then
		rebuild_tags "$relevant_tags" "$filename"
	fi
}

# Create an index page with all the posts
all_posts() {
	echo -n "Creating an index page with all the posts "
	contentfile=$archive_index.$RANDOM
	while [[ -f $contentfile ]]; do
		contentfile=$archive_index.$RANDOM
	done

	{
		echo "<h3>$template_archive_title</h3>"
		prev_month=""
		while IFS='' read -r i; do
			is_boilerplate_file "$i" && continue
			is_staticpage "$i" && continue
			echo -n "." 1>&3
			# Month headers
			month=$(LC_ALL=$date_locale date -r "$i" +"$date_allposts_header")
			if [[ $month != "$prev_month" ]]; then
				[[ -n $prev_month ]] && echo "</ul>"  # Don't close ul before first header
				echo "<h4 class='allposts_header'>$month</h4>"
				echo "<ul>"
				prev_month=$month
			fi
			# Title
			title=$(get_post_title "$i")
			echo -n "<li><a href=\"$i\">$title</a> &mdash;"
			# Date
			date=$(LC_ALL=$date_locale date -r "$i" +"$date_format")
			echo " $date</li>"
		done < <(ls -t ./*.html)
		echo "" 1>&3
		echo "</ul>"
		echo "<div id=\"all_posts\"><a href=\"./$index_file\">$template_archive_index_page</a></div>"
	} 3>&1 >"$contentfile"

	create_html_page "$contentfile" "$archive_index.tmp" yes "$global_title &mdash; $template_archive_title" "$global_author"
	mv "$archive_index.tmp" "$archive_index"
	chmod 644 "$archive_index"
	rm "$contentfile"
}

# Create an index page with all the tags
all_tags() {
	echo -n "Creating an index page with all the tags "
	contentfile=$tags_index.$RANDOM
	while [[ -f $contentfile ]]; do
		contentfile=$tags_index.$RANDOM
	done

	{
		echo "<h3>$template_tags_title</h3>"
		echo "<ul>"
		for i in $prefix_tags*.html; do
			[[ -f "$i" ]] || break
			echo -n "." 1>&3
			nposts=$(grep -c "<\!-- text begin -->" "$i")
			tagname=${i#"$prefix_tags"}
			tagname=${tagname%.html}
			case $nposts in
				1) word=$template_tags_posts_singular;;
				2|3|4) word=$template_tags_posts_2_4;;
				*) word=$template_tags_posts;;
			esac
			tag_feed=""
			if [[ $category_feeds == yes ]] && is_category_feed "${i%.html}.rss"; then
				tag_feed=" &mdash; <a href=\"${i%.html}.rss\">$template_tags_feed</a>"
			fi
			tag_desc=$(tag_description "$tagname" 1)
			[[ -z $tag_desc ]] || tag_desc=" &mdash; <i>$tag_desc</i>"
			echo "<li><a href=\"$i\">$tagname</a>$tag_feed &mdash; $nposts $word$tag_desc</li>"
		done
		echo "" 1>&3
		echo "</ul>"
		echo "<div id=\"all_posts\"><a href=\"./$index_file\">$template_archive_index_page</a></div>"
	} 3>&1 > "$contentfile"

	create_html_page "$contentfile" "$tags_index.tmp" yes "$global_title &mdash; $template_tags_title" "$global_author"
	mv "$tags_index.tmp" "$tags_index"
	chmod 644 "$tags_index"
	rm "$contentfile"
}

# Generate the index.html with the content of the latest posts
rebuild_index() {
	echo -n "Rebuilding the index "
	newindexfile=$index_file.$RANDOM
	contentfile=$newindexfile.content
	while [[ -f $newindexfile ]]; do 
		newindexfile=$index_file.$RANDOM
		contentfile=$newindexfile.content
	done

	# Create the content file
	{
		n=0
		while IFS='' read -r i; do
			is_boilerplate_file "$i" && continue
			is_staticpage "$i" && continue
			if ((n >= number_of_index_articles)); then break; fi
			if [[ -n $cut_do ]]; then
				get_html_file_content 'entry' 'entry' 'cut' <"$i" | awk "/$cut_line/ { print \"<p class=\\\"readmore\\\"><a href=\\\"$i\\\">$template_read_more</a></p>\" ; next } 1"
			else
				get_html_file_content 'entry' 'entry' <"$i"
			fi
			echo -n "." 1>&3
			n=$(( n + 1 ))
		done < <(ls -t ./*.html) # sort by date, newest first

		feed=$blog_feed
		if [[ -n $global_feedburner ]]; then feed=$global_feedburner; fi
		echo "<div id=\"all_posts\"><a href=\"$archive_index\">$template_archive</a> &mdash; <a href=\"$tags_index\">$template_tags_title</a> &mdash; <a href=\"$feed\">$template_subscribe</a></div>"
	} 3>&1 >"$contentfile"

	echo ""

	create_html_page "$contentfile" "$newindexfile" yes "$global_title" "$global_author"
	rm "$contentfile"
	mv "$newindexfile" "$index_file"
	chmod 644 "$index_file"
}

# Finds all tags referenced in one post.
# Accepts either filename as first argument, or post content at stdin
# Prints one line with space-separated tags to stdout
tags_in_post() {
	sed -nE "/^<p( hidden)?>$template_tags_line_header/{s/^<p( hidden)?>$template_tags_line_header//;s/<[^>]*>//g;s/[ ,]+/ /g;p;}" "$@" | tr ', ' ' '
}

# Find the posts referenced in a generated tag page or its temporary content.
posts_in_tag_page() {
	sed -n '/^<h3><a class="ablack" href="[^"]*">/{s/.*href="\([^"]*\)">.*/\1/;p;}' "$1" | sed 's|^\./||; s|^|./|'
}

# Only remove RSS files made by this version of bashblog, never a user's feed.
is_category_feed() {
	[[ -f $1 && ! -L $1 ]] && grep -Fqx '<!-- bashblog category feed -->' "$1"
}

# Rebuild all tag pages, or only those named in the optional argument.
rebuild_tags() {
	local tags=${1//$'\n'/ } i tag tagname tmpfile tag_intro tag_feed tag_title
	local post_tags selected_tags files=()
	echo -n "Rebuilding tag pages "
	if [[ -z $tags ]]; then
		files=(./*.html)
		rm -f ./"$prefix_tags"*.html
		for i in ./"$prefix_tags"*.rss; do
			is_category_feed "$i" && rm -- "$i"
		done
	else
		# Retain incremental rebuilds, gathering affected posts before removing
		# their old tag indexes. Keep filenames intact, including spaces.
		while IFS= read -r i; do
			[[ -f $i ]] && files+=("$i")
		done < <(
			{
				for tag in $tags; do
					[[ -f $prefix_tags$tag.html ]] && posts_in_tag_page "$prefix_tags$tag.html"
				done
				printf './%s\n' "${2#./}"
			} | sort -u
		)
		for tag in $tags; do
			rm -f "./$prefix_tags$tag.html"
			i=./$prefix_tags$tag.rss
			is_category_feed "$i" && rm -- "$i"
		done
	fi
	# First collect the content of each tag from the current posts.
	tmpfile=$(mktemp .tag-content.XXXXXX) || return 1
	while IFS='' read -r i; do
		[[ -f $i ]] || continue
		is_boilerplate_file "$i" && continue
		is_staticpage "$i" && continue
		post_tags=$(tags_in_post "$i" | tr ' ' '\n' | sort -u)
		selected_tags=()
		for tag in $post_tags; do
			if [[ -z $tags || " $tags " == *" $tag "* ]]; then
				selected_tags+=("$tag")
			fi
		done
		(( ${#selected_tags[@]} )) || continue
		echo -n "."
		if [[ -n $cut_do ]]; then
			get_html_file_content 'entry' 'entry' 'cut' <"$i" | awk "/$cut_line/ { print \"<p class=\\\"readmore\\\"><a href=\\\"$i\\\">$template_read_more</a></p>\" ; next } 1"
		else
			get_html_file_content 'entry' 'entry' <"$i"
		fi >"$tmpfile"
		for tag in "${selected_tags[@]}"; do
			cat "$tmpfile" >> "$prefix_tags$tag".tmp.html
		done
	done < <( (( ${#files[@]} )) && ls -t -- "${files[@]}" 2>/dev/null )
	rm "$tmpfile"
	# Generate the feed before the page, so feed discovery links are accurate.
	while IFS='' read -r i; do
		tagname=${i#./"$prefix_tags"}
		tagname=${tagname%.tmp.html}
		tag_title="$global_title &mdash; $template_tag_title \"$tagname\""
		tag_feed=$prefix_tags$tagname.rss
		if [[ $category_feeds == yes ]]; then
			if [[ $tag_feed == "${blog_feed#./}" ]]; then
				printf '\nCategory feed conflicts with main feed: %s\n' "$tag_feed" >&2
			elif [[ ! -e $tag_feed && ! -L $tag_feed ]] || is_category_feed "$tag_feed"; then
				make_rss "$tag_feed" "$tag_title" "$prefix_tags$tagname.html" "$(posts_in_tag_page "$i")" "$(tag_description "$tagname" 1)" || return 1
			else
				printf '\nNot overwriting existing feed: %s\n' "$tag_feed" >&2
			fi
		fi
		tag_intro=$(tag_description "$tagname" 2)
		if [[ -n $tag_intro ]]; then
			{ echo "<div class=\"tag_description\">$tag_intro</div>"; cat "$i"; } > "$i.intro"
			mv "$i.intro" "$i"
		fi
		create_html_page "$i" "$prefix_tags$tagname.html" yes "$tag_title" "$global_author"
		rm "$i"
	done < <(ls -t ./"$prefix_tags"*.tmp.html 2>/dev/null)
	echo
}

# Return the short description (1) or HTML introduction (2) for a tag.
tag_description() {
	local i
	for ((i=0; i+2<${#tags_descriptions[@]}; i+=3)); do
		if [[ ${tags_descriptions[i]} == "$1" ]]; then
			printf '%s' "${tags_descriptions[i+$2]}"
			return
		fi
	done
}

# Return the post title
#
# $1 the html file
get_post_title() {
	awk '/<h3( hidden)?><a class="ablack" href=".+">/, /<\/a><\/h3>/{if (!/<h3( hidden)?><a class="ablack" href=".+">/ && !/<\/a><\/h3>/) print}' "$1"
}

# Return the post author
#
# $1 the html file
get_post_author() { 
	awk '/<div class="subtitle"( hidden)?>.+/, /<!-- text begin -->/{if (!/<div class="subtitle"( hidden)?>.+/ && !/<!-- text begin -->/) print}' "$1" | sed 's/<\/div>//g'
}

# Displays a list of the tags
#
# $2 if "-n", tags will be sorted by number of posts
list_tags() {
	if [[ $2 == -n ]]; then do_sort=1; else do_sort=0; fi

	ls ./$prefix_tags*.html &> /dev/null
	(($? != 0)) && echo "No posts yet. Use 'bb.sh post' to create one" && return

	lines=""
	for i in $prefix_tags*.html; do
		[[ -f "$i" ]] || break
		nposts=$(grep -c "<\!-- text begin -->" "$i")
		tagname=${i#"$prefix_tags"}
		tagname=${tagname%.html}
		((nposts > 1)) && word=$template_tags_posts || word=$template_tags_posts_singular
		line="$tagname # $nposts # $word"
		lines+=$line\\n
	done

	if (( do_sort == 1 )); then
		echo -e "$lines" | column -t -s "#" | sort -nrk 2
	else
		echo -e "$lines" | column -t -s "#" 
	fi
}

# Displays a list of the posts
list_posts() {
	ls ./*.html &> /dev/null
	(($? != 0)) && echo "No posts yet. Use 'bb.sh post' to create one" && return

	lines=""
	n=1
	while IFS='' read -r i; do
		is_boilerplate_file "$i" && continue
		line="$n # $(get_post_title "$i") # $(LC_ALL=$date_locale date -r "$i" +"$date_format")"
		lines+=$line\\n
		n=$(( n + 1 ))
	done < <(ls -t ./*.html)

	echo -e "$lines" | column -t -s "#"
}

# Escape XML text/attributes, retaining valid XML character references.
xml_escape() {
	printf '%s' "$1" | sed -E 's/&/\&amp;/g; s/&amp;(amp|lt|gt|quot|apos|#[0-9]+|#x[0-9a-fA-F]+);/\&\1;/g; s/&amp;mdash;/\&#8212;/g; s/&amp;nbsp;/\&#160;/g; s/</\&lt;/g; s/>/\&gt;/g; s/"/\&quot;/g'
}

# Escape values interpolated into a sed replacement string.
sed_replacement() {
	printf '%s' "$1" | sed 's/[\\&|]/\\&/g'
}

# Resolve quoted href/src attributes in feed HTML, including root-relative,
# scheme-relative, fragment and query references. Leave absolute schemes alone.
absolute_urls() {
	local base=${global_url%/} scheme=${global_url%%://*} rest=${global_url#*://} origin a prefix
	origin="$scheme://${rest%%/*}"
	base=$(sed_replacement "$base")
	scheme=$(sed_replacement "$scheme")
	origin=$(sed_replacement "$origin")
	local page=$(sed_replacement "$1")
	local args=()
	for a in src href; do
		prefix="([[:space:]]$a[[:space:]]*=[[:space:]]*['\"])"
		args+=(-e "s|$prefix//|\\1$scheme://|g"
		       -e "s|$prefix/|\\1$origin/|g"
		       -e "s|$prefix([#?])|\\1$page\\2|g"
		       -e "s|$prefix([^'\"#/:?]+)(['\"#/?])|\\1$base/\\2\\3|g")
	done
	sed -E "${args[@]}"
}

# Generate the main feed or an individual tag feed (newest posts first).
# $1 feed filename, $2 title, $3 page filename, $4 post list, $5 description
make_rss() {
	local feed=${1:-$blog_feed} feed_title=${2:-$global_title} link=${3:-$index_file}
	local posts=$4 description=${5:-$global_description} rssfile pubdate n i post_url
	if [[ -z $1 ]]; then
		echo -n "Making RSS "
		posts=$(ls -t ./*.html 2>/dev/null)
	fi
	rssfile=$(mktemp "$feed.XXXXXX") || return 1
	{
		pubdate=$(LC_ALL=C date +"$date_format_full")
		echo '<?xml version="1.0" encoding="UTF-8" ?>'
		[[ -n $1 ]] && echo '<!-- bashblog category feed -->'
		echo '<rss version="2.0" xmlns:atom="http://www.w3.org/2005/Atom" xmlns:dc="http://purl.org/dc/elements/1.1/">'
		echo "<channel><title>$(xml_escape "$feed_title")</title><link>$(xml_escape "${global_url%/}/$link")</link>"
		echo "<description>$(xml_escape "$description")</description><language>en</language>"
		echo "<lastBuildDate>$pubdate</lastBuildDate>"
		echo "<pubDate>$pubdate</pubDate>"
		echo "<atom:link href=\"$(xml_escape "${global_url%/}/$feed")\" rel=\"self\" type=\"application/rss+xml\" />"
		n=0
		while IFS='' read -r i; do
			[[ -f $i ]] || continue
			is_boilerplate_file "$i" && continue
			is_staticpage "$i" && continue
			((n >= number_of_feed_articles)) && break
			[[ -z $1 ]] && echo -n "." 1>&3
			post_url="${global_url%/}/${i#./}"
			echo "<item><title>$(xml_escape "$(get_post_title "$i")")</title><description><![CDATA["
			{
				[[ -f $feed_header_file ]] && cat "$feed_header_file"
				get_html_file_content 'text' 'entry' "$cut_do" <"$i"
				[[ -f $feed_footer_file ]] && cat "$feed_footer_file"
			} | absolute_urls "$post_url" | sed 's/]]>/]]]]><![CDATA[>/g'
			echo "]]></description><link>$(xml_escape "$post_url")</link>"
			# Keep the historical GUID (including ./) stable across the upgrade.
			echo "<guid>$(xml_escape "$global_url/./${i#./}")</guid>"
			echo "<dc:creator>$(xml_escape "$(get_post_author "$i")")</dc:creator>"
			echo "<pubDate>$(LC_ALL=C date -r "$i" +"$date_format_full")</pubDate></item>"
			n=$((n + 1))
		done <<< "$posts"
		echo '</channel></rss>'
	} 3>&1 >"$rssfile"
	[[ -z $1 ]] && echo ""
	chmod 644 "$rssfile" && mv -f "$rssfile" "$feed"
}

make_gophermap() {
	local blog="$HOME/public_html/blog" gopher="$HOME/public_gopher" post
	if [[ ! -d $gopher ]]; then
		printf 'Creating gopher hole\n'
		mkdir "$gopher" || return 1
	fi
	if [[ ! -L $gopher/blog ]]; then
		if [[ -e $gopher/blog ]]; then
			printf 'Not replacing existing Gopher path: %s\n' "$gopher/blog" >&2
			return 1
		fi
		ln -s "$blog/" "$gopher/blog" || return 1
	fi
	cat <<- 'EOF' > "$blog/gophermap" || return 1
	#!/bin/bash
	printf 'my bashblog posts\n\n'
	user=$(stat -c '%U' .)
	while IFS= read -r post; do
		[[ -f $post ]] || continue
		post=${post#./}
		[[ $post != *$'\t'* && $post != *$'\r'* ]] || continue
		printf '0%s\t/~%s/blog/%s\ttilde.club\t70\n' "$post" "$user" "$post"
	done < <(ls -1t -- ./*.md 2>/dev/null)
	EOF
	chmod +x "$blog/gophermap" || return 1
	for post in ./*.md; do
		[[ -f $post ]] || continue
		chmod 644 -- "$post" || return 1
	done
}

# generate headers, footers, etc
create_includes() {
	{
		echo "<h1 class=\"nomargin\"><a class=\"ablack\" href=\"$global_url/$index_file\">$global_title</a></h1>" 
		echo "<div id=\"description\">$global_description</div>"
	} > ".title.html"

	if [[ -f $header_file ]]; then cp "$header_file" .header.html
	else {
		echo '<!DOCTYPE html>'
		echo '<html><head>'
		echo '<meta http-equiv="Content-type" content="text/html;charset=UTF-8" />'
		echo '<meta name="viewport" content="width=device-width, initial-scale=1.0" />'
		printf '<link rel="stylesheet" href="%s" type="text/css" />\n' "${css_include[@]}"
		if [[ -z $global_feedburner ]]; then
			echo "<link rel=\"alternate\" type=\"application/rss+xml\" title=\"$template_subscribe_browser_button\" href=\"$blog_feed\" />"
		else 
			echo "<link rel=\"alternate\" type=\"application/rss+xml\" title=\"$template_subscribe_browser_button\" href=\"$global_feedburner\" />"
		fi
		} > ".header.html"
	fi

	if [[ -f $footer_file ]]; then cp "$footer_file" .footer.html
	else {
		protected_mail=${global_email//@/&#64;}
		protected_mail=${protected_mail//./&#46;}
		echo "<div id=\"footer\">$global_license <a href=\"$global_author_url\">$global_author</a> &mdash; <a href=\"mailto:$protected_mail\">$protected_mail</a><br/>"
		echo 'generated with <a href="https://github.com/tildeclub/bashblog">bashblog</a>, a single bash script to easily create blogs like this one</div>'
		} >> ".footer.html"
	fi
}

# Delete the temporarily generated include files
delete_includes() {
	rm ".title.html" ".footer.html" ".header.html"
}

# Create the css file from scratch
create_css() {
	# To avoid overwriting manual changes. However it is recommended that
	# this function is modified if the user changes the blog.css file
	(( ${#css_include[@]} > 0 )) && return || css_include=('main.css' 'blog.css')
	if [[ ! -f blog.css ]]; then 
		# blog.css directives will be loaded after main.css and thus will prevail
		echo '#title{font-size: x-large;}
		a.ablack{color:black !important;}
		li{margin-bottom:8px;}
		ul,ol{margin-left:24px;margin-right:24px;}
		#all_posts{margin-top:24px;text-align:center;}
		.subtitle{font-size:small;margin:12px 0px;}
		.content p{margin-left:24px;margin-right:24px;}
		h1{margin-bottom:12px !important;}
		#description{font-size:large;margin-bottom:12px;}
		h3{margin-top:42px;margin-bottom:8px;}
		h4{margin-left:24px;margin-right:24px;}
		img{max-width:100%;}
		#twitter{line-height:20px;vertical-align:top;text-align:right;font-style:italic;color:#333;margin-top:24px;font-size:14px;}' > blog.css
	fi

	# If there is a style.css from the parent page (i.e. some landing page)
	# then use it. This directive is here for compatibility with my own
	# home page. Feel free to edit it out, though it doesn't hurt
	if [[ -f ../style.css ]] && [[ ! -f main.css ]]; then
		ln -s "../style.css" "main.css" 
	elif [[ ! -f main.css ]]; then
		echo 'body{font-family:Georgia,"Times New Roman",Times,serif;margin:0;padding:0;background-color:#F3F3F3;}
		#divbodyholder{padding:5px;background-color:#DDD;width:100%;max-width:874px;margin:24px auto;}
		#divbody{border:solid 1px #ccc;background-color:#fff;padding:0px 48px 24px 48px;top:0;}
		.headerholder{background-color:#f9f9f9;border-top:solid 1px #ccc;border-left:solid 1px #ccc;border-right:solid 1px #ccc;}
		.header{width:100%;max-width:800px;margin:0px auto;padding-top:24px;padding-bottom:8px;}
		.content{margin-bottom:5%;}
		.nomargin{margin:0;}
		.description{margin-top:10px;border-top:solid 1px #666;padding:10px 0;}
		h3{font-size:20pt;width:100%;font-weight:bold;margin-top:32px;margin-bottom:0;}
		.clear{clear:both;}
		#footer{padding-top:10px;border-top:solid 1px #666;color:#333333;text-align:center;font-size:small;font-family:"Courier New","Courier",monospace;}
		a{text-decoration:none;color:#003366 !important;}
		a:visited{text-decoration:none;color:#336699 !important;}
		blockquote{background-color:#f9f9f9;border-left:solid 4px #e9e9e9;margin-left:12px;padding:12px 12px 12px 24px;}
		blockquote img{margin:12px 0px;}
		blockquote iframe{margin:12px 0px;}' > main.css
	fi
}

# Regenerates all the single post entries, keeping the post content but modifying
# the title, html structure, etc
rebuild_all_entries() {
	echo -n "Rebuilding all entries "

	for i in ./*.html; do
		is_boilerplate_file "$i" && continue;
		contentfile=.tmp.$RANDOM
		while [[ -f $contentfile ]]; do contentfile=.tmp.$RANDOM; done

		echo -n "."
		# Get the title and entry, and rebuild the html structure from scratch (divs, title, description...)
		title=$(get_post_title "$i")

		get_html_file_content 'text' 'text' <"$i" >> "$contentfile"

		# Read timestamp from post, if present, and sync file timestamp
		timestamp=$(awk '/<!-- '$date_inpost': .+ -->/ { print }' "$i" | cut -d '#' -f 2)
		[[ -n $timestamp ]] && touch -t "$timestamp" "$i"
		# Read timestamp from file in correct format for 'create_html_page'
		timestamp=$(LC_ALL=C date -r "$i" +"$date_format_full")

		create_html_page "$contentfile" "$i.rebuilt" no "$title" "$timestamp" "$(get_post_author "$i")"
		# keep the original timestamp!
		timestamp=$(LC_ALL=C date -r "$i" +"$date_format_timestamp")
		mv "$i.rebuilt" "$i"
		chmod 644 "$i"
		touch -t "$timestamp" "$i"
		rm "$contentfile"
	done
	echo ""
}

# Displays the help
usage() {
	echo "$global_software_name v$global_software_version"
	echo "usage: bb command [filename]"
	echo ""
	echo "Commands:"
	echo "    post [-html] [filename] insert a new blog post, or the filename of a draft to continue editing it"
	echo "                            it tries to use markdown by default, and falls back to HTML if it's not available."
	echo "                            use '-html' to override it and edit the post as HTML even when markdown is available"
	echo "    edit [-n|-f] [filename] edit an already published .html or .md file. **NEVER** edit manually a published .html file,"
	echo "                            always use this function as it keeps internal data and rebuilds the blog"
	echo "                            use '-n' to give the file a new name, if title was changed"
	echo "                            use '-f' to edit full html file, instead of just text part (also preserves name)"
	echo "    print [filename]        prints a published HTML post to standard output"
	echo "    delete [filename]       deletes the post and rebuilds the blog"
	echo "    rebuild                 regenerates all the pages and posts, preserving the content of the entries"
	echo "    reset                   deletes everything except this script. Use with a lot of caution and back up first!"
	echo "    list                    list all posts"
	echo "    tags [-n]               list all tags in alphabetical order"
	echo "                            use '-n' to sort list by number of posts"
	echo ""
	echo "for more information please see https://tilde.club/wiki/bashblog.html"
	echo "source here: https://github.com/tildeclub/bashblog"
}

# Delete all generated content, leaving only this script
reset() {
	echo "Are you sure you want to delete all blog entries? Please write \"Yes, I am!\" "
	read -r line
	if [[ $line == "Yes, I am!" ]]; then
		rm .*.html ./*.html ./*.css ./*.rss &> /dev/null
		echo
		echo "Deleted all posts, stylesheets and feeds."
		echo "Kept your old '.backup.tar.gz' just in case, please delete it manually if needed."
	else
		echo "Phew! You dodged a bullet there. Nothing was modified."
	fi
}

# Detects if GNU date is installed
date_version_detect() {
	date --version >/dev/null 2>&1
	if (($? != 0));  then
		# date utility is BSD. Test if gdate is installed 
		if gdate --version >/dev/null 2>&1 ; then
			date() {
				gdate "$@"
			}
		else
			# BSD date
			date() {
				if [[ $1 == -r ]]; then
					# Fall back to using stat for 'date -r'
					format=${3//+/}
					stat -f "%Sm" -t "$format" "$2"
				elif [[ $2 == --date* ]]; then
					# convert between dates using BSD date syntax
					command date -j -f "$date_format_full" "${2#--date=}" "$1" 
				else
					# acceptable format for BSD date
					command date -j "$@"
				fi
			}
		fi
	fi    
}

# Main function
# Encapsulated on its own function for readability purposes
#
# $1     command to run
# $2     file name of a draft to continue editing (optional)
do_main() {
	# Make sure we're in the right directory before touching any blog files.
	if [[ $# == 0 ]]; then
		global_variables
		usage
		exit 0
	fi
	if [[ $PWD != "$HOME/public_html/blog" ]]; then
		echo "you're not in your blog directory. moving you there now" >&2
		cd "$HOME/public_html/blog" || exit 1
	fi

	# Detect if using BSD date or GNU date
	date_version_detect
	# Load default configuration, then override settings with the config file
	global_variables
	[[ -f $global_config ]] && source "$global_config" &> /dev/null 
	global_variables_check

	# Only commands which open an editor require one.
	if [[ ( $1 == post || $1 == edit ) && -z $EDITOR ]]; then
		echo "Please set your \$EDITOR environment variable. For example, to use nano, add the line 'export EDITOR=nano' to your \$HOME/.bashrc file" >&2
		exit 1
	fi
	case $1 in
		reset|post|rebuild|list|edit|delete|tags|print) ;;
		*) usage; exit 1 ;;
	esac
	if [[ $1 == list ]]; then
		list_posts
		exit $?
	fi
	if [[ $1 == tags ]]; then
		list_tags "$@"
		exit $?
	fi
	if [[ $1 == print ]]; then
		if [[ $# != 2 || ! -f $2 || $2 != *.html ]]; then
			echo "Please enter a valid .html file to print" >&2
			exit 1
		fi
		get_post_title "$2"
		get_html_file_content 'text' 'text' <"$2"
		exit $?
	fi

	if [[ $1 == edit ]]; then
		if (($# < 2)) || [[ ! -f ${!#} ]]; then
			echo "Please enter a valid .md or .html file to edit"
			exit 1
		fi
	fi

	# Do not modify the blog if its pre-operation backup cannot be made.
	if ls ./*.html &> /dev/null; then
		local backup
		backup=$(mktemp .backup.tar.gz.XXXXXX) || exit 1
		if ! tar -c -z -f "$backup" -- *.html || ! chmod 600 "$backup" || ! mv -f "$backup" .backup.tar.gz; then
			rm -f "$backup"
			exit 1
		fi
	elif [[ $1 == rebuild ]]; then
		echo "Can't find any html files, nothing to rebuild"
		exit 1
	fi

	# Keep the first backup of the day, preserving its permissions.
	if [[ -f .backup.tar.gz && ( ! -f .yesterday.tar.gz || $(date -r .yesterday.tar.gz +'%Y-%m-%d') != "$(date +'%Y-%m-%d')" ) ]]; then
		cp -a .backup.tar.gz .yesterday.tar.gz || exit 1
	fi

	[[ $1 == reset ]] &&
		reset && exit

	create_css
	create_includes
	if [[ $1 == post ]]; then
		write_entry "$@" || { delete_includes; exit 1; }
	elif [[ $1 == rebuild ]]; then
		rebuild_all_entries && rebuild_tags || { delete_includes; exit 1; }
	fi
	if [[ $1 == delete ]]; then
		if ! rm -- "$2"; then
			delete_includes
			exit 1
		fi
		rebuild_tags || { delete_includes; exit 1; }
	fi
	if [[ $1 == edit ]]; then
		if [[ $2 == -n ]]; then
			edit "$3" || { delete_includes; exit 1; }
		elif [[ $2 == -f ]]; then
			edit "$3" full || { delete_includes; exit 1; }
		else
			edit "$2" keep || { delete_includes; exit 1; }
		fi
	fi
	rebuild_index
	all_posts
	all_tags
	local status=0
	make_rss || status=1
	make_gophermap || status=1
	delete_includes || status=1
	return "$status"
}


#
# MAIN
# Do not change anything here. If you want to modify the code, edit do_main()
#
do_main "$@"

# vim: set shiftwidth=4 tabstop=4 expandtab:
