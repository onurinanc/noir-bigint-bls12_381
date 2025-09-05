use crate::BITS_PER_LIMB as BITS;

// Compute a + b + carry, returning the result and the new carry over.
// TODO: Does carry need to be a u64?
pub fn adc(a: u64, b: u64, carry: u64) -> (u64, u64) {
    let ret = a as Field + b as Field + carry as Field;
    (ret as u64, (ret as u128 >> (BITS as u8)) as u64)
}

// Compute a - (b + borrow), returning the result and the new borrow.
pub fn sbb(a: u64, b: u64, borrow: u64) -> (u64, u64) {
    // Use the same pattern as the original but with Field arithmetic to handle underflow
    let a_field = a as Field;
    let b_field = b as Field;
    let borrow_field = borrow as Field;
    
    // Extract borrow bit (the high bit at position BITS-1 = 55)  
    let borrow_bit = (borrow >> (BITS as u8 - 1)) as Field;
    
    // Perform the subtraction: a - (b + borrow_bit)
    let ret_field = a_field - (b_field + borrow_bit);
    
    // Convert to u128 to extract the low and high parts
    let ret_u128 = ret_field as u128;
    (ret_u128 as u64, (ret_u128 >> 56) as u64)
}

// Compute a + (b * c) + carry, returning the result and the new carry over.
pub fn mac(a: u64, b: u64, c: u64, carry: u64) -> (u64, u64) {
    let ret = (a as Field) + ((b as Field) * (c as Field)) + (carry as Field);
    (ret as u64, (ret as u128 >> BITS as u8) as u64)
}