/* 2026 11 23 -- 15:28
 * */

// Rust Collection
push(value) / insert(key, value) // Add new elements form the collection

pup() / remove(key) // Remove specified elements from the collection
                    
len() // Get the number of elements in the collection
      
is_empty() // Check if the collection is empty
           
iter() / iter_mut() // Iterate over all elements in the collection

clear() // Clear all elements from the collection

contains(&value) / get(&key) // Check if a specific element exists in the collection

sort() /sort_by(|a, b| ...) // Sort the elements in the collection

extend(iterable) // Extend the collection with elements from another collection
                 
retain(|&x| ...) // Retain only elements that meet a condition

swap(index1, index2) // Swap the positions of two elements in the collection
