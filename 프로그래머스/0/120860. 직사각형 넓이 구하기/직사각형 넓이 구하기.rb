def solution(dots)
    x = dots.map(&:first)
    y = dots.map(&:last)
    
    (x.max - x.min) * (y.max - y.min)
end