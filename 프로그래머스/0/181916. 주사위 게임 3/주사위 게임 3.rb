def solution(a, b, c, d)
    counts = [a, b, c, d].tally
    
    case counts.values.sort
    when [4]
        counts.keys.first * 1111
    when [1, 3]
        p = counts.key(3)
        q = counts.key(1)
        (10 * p + q) ** 2
    when [2, 2]
        p, q = counts.keys
        (p + q) * (p - q).abs
    when [1, 1, 2]
        q, r = counts.select { |k, v| v == 1 }.keys
        q * r
    else
       counts.keys.min 
    end
end