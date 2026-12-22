def solution(arr)
    rows = arr.length
    cols = arr[0].length
    
    if rows > cols
        arr.each do |row|
            row.concat(Array.new(rows - cols, 0))
        end
    elsif rows < cols
        (cols - rows).times do
           arr << Array.new(cols, 0) 
        end
    end
    
    arr
end