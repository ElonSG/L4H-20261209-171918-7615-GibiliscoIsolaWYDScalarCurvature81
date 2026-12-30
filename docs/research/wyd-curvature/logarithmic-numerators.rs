use std::collections::BTreeMap;
use std::ops::{Add, Mul, Sub};

#[derive(Clone, Debug, Default)]
struct Poly(BTreeMap<(u32, u32), i128>);

impl Poly {
    fn monomial(coefficient: i128, v_degree: u32, s_degree: u32) -> Self {
        let mut result = Self::default();
        result.add_term(coefficient, v_degree, s_degree);
        result
    }

    fn constant(coefficient: i128) -> Self {
        Self::monomial(coefficient, 0, 0)
    }

    fn add_term(&mut self, coefficient: i128, v_degree: u32, s_degree: u32) {
        let powers = (v_degree, s_degree);
        let entry = self.0.entry(powers).or_default();
        *entry += coefficient;
        if *entry == 0 {
            self.0.remove(&powers);
        }
    }

    fn scale(&self, coefficient: i128) -> Self {
        let mut result = Self::default();
        for (&(v, s), &entry) in &self.0 {
            result.add_term(coefficient * entry, v, s);
        }
        result
    }

    fn square(&self) -> Self {
        self.clone() * self.clone()
    }

    fn euler(&self) -> Self {
        let mut result = Self::default();
        for (&(v, s), &entry) in &self.0 {
            result.add_term(entry * i128::from(v), v, s);
            if s > 0 {
                result.add_term(-entry * i128::from(s), v, s - 1);
            }
        }
        result
    }
}

impl Add for Poly {
    type Output = Self;

    fn add(mut self, right: Self) -> Self {
        for ((v, s), entry) in right.0 {
            self.add_term(entry, v, s);
        }
        self
    }
}

impl Sub for Poly {
    type Output = Self;

    fn sub(self, right: Self) -> Self {
        self + right.scale(-1)
    }
}

impl Mul for Poly {
    type Output = Self;

    fn mul(self, right: Self) -> Self {
        let mut result = Self::default();
        for ((v, s), entry) in self.0 {
            for (&(right_v, right_s), &right_entry) in &right.0 {
                result.add_term(entry * right_entry, v + right_v, s + right_s);
            }
        }
        result
    }
}

fn numerators() -> [Poly; 4] {
    let one = Poly::constant(1);
    let v = Poly::monomial(1, 1, 0);
    let s = Poly::monomial(1, 0, 1);
    let t = one.clone() - v.clone();
    let u = s.clone() * t.clone();
    let r = t.clone() - v.clone() * s.clone();
    let q = t.square() - v.clone() * s.square();
    let shared = (v.clone() * s.square() * t.clone()).scale(6)
        - (v.clone() * s.clone() * r.clone()).scale(12)
        + (v.clone() * s.clone() * t.clone()).scale(4)
        - (v.clone() * s.square() * (one.clone() + v.clone())).scale(2);
    let b = shared.clone() - (v.clone() * u.square()).scale(2)
        + (v.clone() * r.clone() * u.clone()).scale(2)
        - v.clone() * (r.clone() - u.clone()).square()
        + (v.clone() * q.clone()).scale(4)
        - r.square().scale(2);
    let c = shared - (r.clone() * u.clone()).scale(2) - r.square() + q.scale(4)
        - (v.clone() * (u.clone() - r).square()).scale(2);

    // The derivative denominator is 2 v² s³ (1-v)³.
    let scaled = |poly: &Poly| poly.clone() * v.clone() * u.clone();
    let derivative = |poly: &Poly| {
        (poly.euler() - poly.clone()) * u.clone()
            + (poly.clone() * (t.clone() + v.clone() * s.clone())).scale(2)
    };
    let db = derivative(&b);
    let dc = derivative(&c);
    let u_cubed = u.clone() * u.square();
    [
        ((one + v.clone()) * (db.clone() + dc.clone()) + scaled(&(b.clone() + c.clone()))).scale(4),
        db.scale(4) - v.square() * u_cubed.clone(),
        u_cubed + (v.clone() * dc.clone() + scaled(&c)).scale(4),
        (v.clone() * db + scaled(&b) + dc).scale(4),
    ]
}

fn main() {
    for (i, polynomial) in numerators().iter().enumerate() {
        println!("D{i}");
        let largest_v_power = polynomial.0.keys().map(|(v, _)| *v).max().unwrap();
        for exponential in (0..=largest_v_power).rev() {
            let v_power = largest_v_power - exponential;
            let coefficients: Vec<_> = (0..=3)
                .map(|s_power| polynomial.0.get(&(v_power, s_power)).copied().unwrap_or(0))
                .collect();
            println!("exp({exponential}s) {coefficients:?}");
        }
        let scaled_coefficient = |degree: u32| -> i128 {
            polynomial
                .0
                .iter()
                .filter(|&(&(_, s), _)| s <= degree)
                .map(|(&(v, s), &coefficient)| {
                    let falling: i128 = (0..s).map(|offset| i128::from(degree - offset)).product();
                    coefficient * falling * i128::from(largest_v_power - v).pow(degree - s)
                })
                .sum()
        };
        let first_positive = (0..=45)
            .find(|&degree| scaled_coefficient(degree) > 0)
            .unwrap();
        let nonpositive_after = (first_positive..=45)
            .filter(|&degree| scaled_coefficient(degree) <= 0)
            .collect::<Vec<_>>();
        println!(
            "first positive degree {first_positive}: {}",
            scaled_coefficient(first_positive)
        );
        println!("later nonpositive degrees through 45: {nonpositive_after:?}");
        println!(
            "terms through degree 12: {:?}",
            (0..=12).map(scaled_coefficient).collect::<Vec<_>>()
        );
    }
}
