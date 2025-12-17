def putter(n)
  puts "Final num: #{n}"
end

def fib(n)
  a,b = 0,1
  if n==0
    putter(a)
  else
    (n-1).times do |i|
      puts a
      a,b = b, a+b
    end
  end
  puts a
end

puts "Enter a num"

fib(gets.chomp.to_i)