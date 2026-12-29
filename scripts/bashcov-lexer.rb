# frozen_string_literal: true

require "bashcov"
require "bashcov/lexer"

after_closing_quote = Module.new do
  define_method(:mark_multilines) do |content, offset, lineno|
    start = offset
    start = @closed_at if @closed_at.to_i > offset && !content[offset...@closed_at].include?("\n")
    super(content, start, lineno)
  end

  define_method(:mark_multiline) do |content, offset, lineno, regexp, forward: true|
    last, stop = super(content, offset, lineno, regexp, forward: forward)
    return unless last

    @closed_at = stop if regexp.source.end_with?("'", '"')
    [last, stop]
  end
  private :mark_multilines, :mark_multiline
end
Bashcov::Lexer.prepend(after_closing_quote)
