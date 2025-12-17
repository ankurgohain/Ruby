#!usr/bin/env ruby

class Getter
    
    attr_accessor :names
    def initialize(names = "world")
        @name = names
    end
    
    def greet
        if @names.nil?
            puts "..."
        elsif @names.respond_to?("each")
            @names.each do |name|
                puts "Hello #{name}"
            end
        else
            puts "Hello #{@name}"
        end
    end

    def bye
        if @names.nil?
            puts "..."
        elsif @names.respond_to?("each")
            @names.each do |name|
                puts "Goodbye #{name}"
            end
        else puts "Goodbye #{@name}"
        end
    end

end

if __FILE__==$0
    get = Getter.new()
    get.greet
    get.bye

    get.names = 'A'
    get.names = ['c', 23]
    get.greet
    get.bye
end