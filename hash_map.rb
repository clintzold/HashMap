class HashMap
  attr_accessor :capacity, :load_factor

  def initialize(capacity = 16, load_factor = 0.8)
    @capacity = capacity
    @load_factor = load_factor
  end


  def hash(string)

    hash_code = 0
    prime_number = 31

    string.each_char { |char| hash_code += hash_code * prime_number + char.ord}
    hash_code = hash_code % self.capacity

    return hash_code

  end

end
