// SPDX-License-Identifier: MPL-2.0
// SPDX-FileCopyrightText: 2024 Drew DeVault <drew@ddevault.org>
// SPDX-FileCopyrightText: 2025 Runxi Yu <me@runxiyu.org>

use ds::map;

export type iterator = map::iterator;

export fn iter(m: *map) (*map::iterator | nomem) = {
	return map::iter(m.inner);
};
