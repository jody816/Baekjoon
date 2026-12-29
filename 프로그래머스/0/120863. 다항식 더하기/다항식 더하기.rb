def solution(polynomial)
    coefficient = 0
    constant = 0
    
    polynomial.split(' + ').each do |term|
        if term.end_with?('x')
            coefficient += term == 'x' ? 1 : term.to_i
        else
            constant += term.to_i
        end
    end
    
    answer = []
    
    answer << 'x' if coefficient == 1
    answer << "#{coefficient}x" if coefficient > 1
    answer << constant.to_s if constant > 0
    
    answer.join(' + ')
end