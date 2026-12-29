# frozen_string_literal: true

require "bashcov"
require "bashcov/lexer"

after_closing_quote = Module.new do
  define_method(:mark_multilines) do |content, offset, lineno|
    start = offset
    start = @closed_at if @closed_at.to_i > offset && !content[offset...@closed_at].include?("\n")
    last, stop = super(content, start, lineno)
    return unless last

    @closed_at = stop if ["'", '"'].include?(content[stop - 1])
    [last, stop]
  end
  private :mark_multilines
end
Bashcov::Lexer.prepend(after_closing_quote)
