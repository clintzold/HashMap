HashMap

This is a simple HashMap program for storing key/value pairs.

NOTES

    -   HashMap buckets are simply array indices

    -   Keys MUST be strings!
    
    -   I recycled my previously written Linked List class by modifying the methods
        to suit the needs of this program(mostly modifying the number of params passed to accept a key as well as a value). 
    
    -   ***Some methods from the LinkedList class are not called by any methods in the HashMap class and are untested***

METHODS

    #get(key)
        - returns corresponding value of key

    #set(key, value)
        - creates a new entry in the HasMap

    #has?(key)
        - returns a boolean response if key exists within the HashMap

    #grow
        - doubles the size of the HashMap and redistributes the current entries, minimizing the likelihood of collisions
    
    #remove(key)
        - deletes an entry

    #clear
        - deletes ALL entries

    #length
        - returns the number of entries in the HashMap(including collisions stored linked list nodes)

    #keys
        - returns all keys

    #values
        - returns all values

    #entries
        - returns all entries

    #hash(string)
        - returns a hash code that falls within the bounds of the buckets index. Called upon by #set, it converts the key passed into a hash code for indexing
