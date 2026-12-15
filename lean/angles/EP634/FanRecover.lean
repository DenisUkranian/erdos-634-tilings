import EP634.FanIdentities

/-! Recover an ordered angle from three sides at arbitrary positive scale. -/
namespace EP634.Fan
open Real

theorem recover_cos {a b c r u v w : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h : a+b+c=π)
    (hr : 0 < r) (hu : u=r*sin a) (hv : v=r*sin b) (hw : w=r*sin c) :
    cos a = (v^2+w^2-u^2)/(2*v*w) := by
  obtain ⟨_,hp,hq⟩ := sides_pos ha hb hc h
  have hv' : 0 < v := hv.symm ▸ mul_pos hr hp
  have hw' : 0 < w := hw.symm ▸ mul_pos hr hq
  have he : sin a ^ 2 = sin b ^ 2 + sin c ^ 2 - 2 * sin b * sin c * cos a := by
    rw [show a = π-(b+c) by linarith, sin_pi_sub, cos_pi_sub, sin_add, cos_add]
    linear_combination sin c ^ 2 * sin_sq_add_cos_sq b + sin b ^ 2 * sin_sq_add_cos_sq c
  rw [eq_div_iff (by positivity : 2*v*w ≠ 0),hu,hv,hw]
  linear_combination r^2 * he

theorem recover_angle {a b c r u v w : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h : a+b+c=π)
    (hr : 0 < r) (hu : u=r*sin a) (hv : v=r*sin b) (hw : w=r*sin c) :
    a = arccos ((v^2+w^2-u^2)/(2*v*w)) := by
  rw [← recover_cos ha hb hc h hr hu hv hw,arccos_cos ha.le (by linarith)]

end EP634.Fan
