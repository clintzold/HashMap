require_relative 'linked_list'


class HashMap 
  attr_accessor :buckets, :load_factor, :capacity

  def initialize(capacity = 16, load_factor = 0.75)
    @buckets = Array.new(capacity)
    @capacity = capacity
    @load_factor = load_factor
  end

  #Hash code generator 
  def hash(string)

    hash_code = 0
    prime_number = 31

    string.each_char { |char| hash_code = prime_number * hash_code + char.ord}
    hash_code = hash_code % self.capacity #Ensures that each hash code will fall within bucket index limits

    return hash_code

  end

  #Doubles the capacity of HashMap and redistributes entries
  def grow
    
    entries = self.entries
    self.capacity = self.capacity * 2
    self.buckets = Array.new(self.capacity)
    
    entries.each do |entry|
      self.set(entry[0], entry[1])
    end
      
  end

  #Creates new entries as linked list Nodes
  def set(key, value)

    index = self.hash(key)  #Uses Key to calculate a bucket index
    
    raise IndexError if index.negative? || index >= @buckets.capacity #Stops buckets array from growing beyond set limits

    self.buckets[index] = LinkedList.new if self.buckets[index].nil?  #Creates a new linked list if bucket index is empty
    self.buckets[index].add(key, value)  #Stores key and value in a Linked-List Node

    self.grow if self.length.to_f / self.capacity > self.load_factor  #Triggers growth and redistribution of entries when load factor is exceeded

  end

  #Returns value of specified key
  def get(key)

    index = hash(key)
    
    if self.buckets[index].nil? || !self.buckets[index].contains?(key)
      puts "Error: key not found"
    else 
      node = self.buckets[index].find(key)
      return self.buckets[index].at(node).value
    end

  end

  #Checks if entry exists within HashMap(boolean response)
  def has?(key)

    index = hash(key)

    return false if self.buckets[index].nil?
    return self.buckets[index].contains?(key)
    
  end
  

  def remove(key)
    index = hash(key)
    self.buckets[index].remove(key)
  end

  #Returns number of entries in HashMap
  def length
    count = 0
    self.buckets.each do |bucket|
      count += bucket.size if !bucket.nil?
    end
    return count
  end

  #Clears all entries from HashMap
  def clear
    self.buckets.each_with_index {|bucket, index| self.buckets[index] = nil}
  end


  def keys
    array = []
    self.buckets.each do |bucket|
      array << bucket.get_keys if !bucket.nil?
    end
    return array.flatten
  end


  def values
    array = []
    self.buckets.each do |bucket|
      array << bucket.get_values if !bucket.nil?
    end
    return array.flatten
  end


  
  def entries
    array = []
    self.buckets.each do |bucket|
      if bucket.nil?
        next
      else
        current = bucket.head
        array << [current.key, current.value]
        until current.next_node.nil?
          current = current.next_node
          array << [current.key, current.value]
        end
      end
    end
    return array
  end

end
