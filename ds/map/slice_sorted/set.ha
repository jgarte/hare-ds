use sort;

fn dup_u8(src: []u8) ([]u8 | nomem) = {
	return match (alloc(src, len(src))) {
	case let b: []u8 => yield b;
	case nomem => return nomem;
	};
};

// Sets an item in a [[map]], replacing any existing item with the same key.
export fn set(m: *map, key: []u8, value: *opaque) (void | nomem) = {
	let dummy = 0;
	let probe = (key, (&dummy: *opaque));

	match (sort::search((m.items: []const opaque),
		size(([]u8, *opaque)),
		(&probe: const *opaque), &cmp_kv)) {
	case let idx: size =>
		m.items[idx].1 = value;
	case void =>
		let ins = sort::lbisect((m.items: []const opaque),
			size(([]u8, *opaque)),
			(&probe: const *opaque), &cmp_kv);
		let kb = match (dup_u8(key)) {
		case let b: []u8 => yield b;
		case nomem => return nomem;
		};
		insert(m.items[ins], (kb, value))?;
	};
};
