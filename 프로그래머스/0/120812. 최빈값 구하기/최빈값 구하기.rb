def solution(array)
    counts = array.tally
    max_count = counts.values.max
    
    return -1 if counts.values.count(max_count) > 1
    
    counts.key(max_count)
end