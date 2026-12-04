use std::fs;
use std::collections::HashMap;

fn main() {
   let contents = fs::read_to_string("input.txt").unwrap();

   let mut occurences: HashMap<u32, u32> = HashMap::new();
   for num in contents.lines() {
       let x = num.trim().parse::<u32>().unwrap();
       if occurences.contains_key(&x) {
       	  *occurences.get_mut(&x).unwrap() += 1;
       } else {
       	 occurences.insert(x, 1);
       }
   }

   let mut sorted_occurences: Vec<_> = occurences.iter().collect();
   sorted_occurences.sort_by(|a, b| b.1.cmp(a.1));

   let result = sorted_occurences[0].0 * sorted_occurences[1].0 * sorted_occurences[2].0;
   println!("{}", result);
}