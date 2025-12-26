// SPDX-License-Identifier: MPL-2.0

// Frees resources associated with a [[map]].
export fn finish(m: *map) void = {
	for (let i = 0z; i < len(m.items); i += 1) {
		free(m.items[i].0);
	};
	free(m.items);
	free(m);
};
