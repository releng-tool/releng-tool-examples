// SPDX-License-Identifier: 0BSD

fn main() {
    println!("{}", unsafe { libc::abs(-7) });

    let val = libc::my_custom_patch(2);
    println!("{}", val);
}
