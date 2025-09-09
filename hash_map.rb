require_relative 'linked_list'


class HashMap 
  attr_accessor :buckets, :load_factor

  def initialize(buckets = 16, load_factor = 0.8)
    @buckets = Array.new(buckets)
    @load_factor = load_factor
  end


  def hash(string)

    hash_code = 0
    prime_number = 31

    string.each_char { |char| hash_code += hash_code * prime_number + char.ord}
    hash_code = hash_code % self.buckets.length

    return hash_code

  end

  def set(key, value)

    index = hash(key)
    self.buckets[index] = LinkedList.new
    self.buckets[index].add(key, value)  #Stores key and value in a Linked-List Node

  end


end
