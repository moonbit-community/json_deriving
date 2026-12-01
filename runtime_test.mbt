///|
test "round-trip a JSON array with optional values" {
  let values : Array[Int32?] = [Some(42), None, Some(-1)]
  let decoded : Array[Int32?] = @json_deriving.decode(
    @json_deriving.encode(values),
  )
  assert_eq(decoded, values)
}
