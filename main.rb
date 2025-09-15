require 'pry-byebug'
require_relative 'hash_map'
require_relative 'linked_list'


test = HashMap.new

 test.set('apple', 'red')
 test.set('banana', 'yellow')
 binding.pry
 test.set('carrot', 'orange')
 test.set('dog', 'brown')
 test.set('elephant', 'gray')
 test.set('frog', 'green')
 test.set('grape', 'purple')
 test.set('hat', 'black')
 test.set('ice cream', 'white')
 test.set('jacket', 'blue')
 test.set('kite', 'pink')
 test.set('lion', 'golden')
 binding.pry
 test.set('moon', 'silver')


binding.pry
puts 'end test'
