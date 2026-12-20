Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761123;
	b=2vDADTs08povPJ64cIwnqF9+X2vv1Xp7ycja3Fqw0W4AU5ZsFf6FjED6Dv7Jbf1XL2FS
	 gEfGj+zv+/ewJrYYYzktd8acQ1NQI5kTzMMbWUbXf7qSfZPKovmRsGcxg7+CqUIyWy+if
	 o5Xd0/3q5eKDSGCe3GvmiCSsFV/RIrQYqX1ZJf9c8yWDHeCa9hB5KMMIAhUo9baDtY0Q7
	 qKBZiD7gwTUVxbePudfm6dsiNOY1smjbHVfuRjxhC/ncFuNVc1tFJ0sI22jSrbB6EOiTR
	 IoMlMJEx//BR9tocwOCABqX6+xHwgLeLTQgjZTzC92cZNEm7+nmRtP+RuqazIiqYlfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761123;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9Tt6yRfpDt4Cau1QHLU7qgbfQwRJIakYXCm2LR87goQ=;
	b=qNekxDBslVPgLU8pB1TL8YJLdJJ5vVv9oIUg3RQo3rFIHHa50NZWKj4OOkikVkUdlSfJ
	 xXv6484YC5qQVOz3KMi7LjsbTl5AJEVtvVcw+GVSQfLH+zAjoWcBSVwyU0TdaVa4bdpOW
	 LUOE1aEOgDR+eqzeGIlusFNygMuU5gdrTRX1gNkaZyiShrZFI8sq5bmIPa6VWku858L8a
	 1pJ36TS6U6lY1soN2SVbFMEofM6I8uTjCEbY2L3jm9K65O9hDBZpzKd2RnSEatCbXDBwk
	 9/FafjFS6DLkpNNm8Ogm9MJA7NmajVtVusJBMlEcYskElFnzlq1kmokh58yOrejmW0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTsT91LD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A65606A33D;
	Sun, 20 Dec 2026 10:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTsT91LD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908E71F000D9;
	Sun, 20 Dec 2026 10:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761122;
	bh=9Tt6yRfpDt4Cau1QHLU7qgbfQwRJIakYXCm2LR87goQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LTsT91LDCeeo1mah1EjQsZp7UbJAy0wv/YEQhRLFs53nN7WxeYFGLaInjYs0KE1Vn
	 ZRhcwOJ24XqAGMcaUUCooQXF3cjRC5z71rSO5wgBCR4T+u+dTIlBNjRm1/OTgfh8Xw
	 AHpe5wATpwLGsQP89Skr1HgJTfz1gRzsPhB1qz3yiksS3GL4nPtQV0d9hRDyS5OyUh
	 pbr9fqf9C3URn86TdsA9SjRLlsYiwTwA0i9zNWIdDKAdFIQ5aRuaPSjlsHFAAcMMA3
	 bc8fIh2LaCo0UU/ApShffI0QagNWUj7PL2dSbjAYa3GARxqykhVfo8+DXxpXlgPa33
	 +63hufUjfdrFg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:06 +0100
Subject: [PATCH v8 5/9] rust: xarray: add entry API
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-xarray-entry-send-v8-5-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
In-Reply-To: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
To: Tamir Duberstein <tamird@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Matthew Wilcox <willy@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, Daniel Gomez <da.gomez@kernel.org>, 
 Philipp Stanner <phasta@kernel.org>, 
 Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=30428;
 i=a.hindborg@kernel.org; h=from:subject:message-id;
 bh=B4vJr9Cko55LXsaSQfa+5ojKizx+W/G4YaDJqyDyxhY=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gfEd1x9VADdBdymghKhxKcJViR9TFtaQ7bF
 KaMnyYJvEmJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoHwAKCRD6UCkIqsW9
 0A5OD/wJsjKwDkUANlW5FcyjaJP30k1q16Dkvh3mnQiofQUWUeHTnisjPoR7OrPkoXY1e/9HltT
 xsM6v8EvLpxlPPAdlj5acxW1KJ4gwjr9zNQL1+LmhzRANG5S33k+gMseKsJlZODrPbXY0DE3TM8
 FIznOhi8Ty/O2yqiphmf707uf18Re11O+n2gh/3D5szHNJMUA3iAtI0juitzC+Tl4AIKqkBy37v
 xMvHb33Q6Im9rQDMKc4CGWFHKzqQqWwDf4Ov1F+MGMa7LZZ20sur7Ug0CFHSKta7uWIXAjSHiZh
 r6RH/DSUPdGYBB6HOBwcRYeZJ77jb6airSC2ZzRnA9nCBHhXoOF5QJwmgBEJkZIrqecBYEbwjKD
 kaDDMr2sStNs2yGt6qtVMiqjm91loEDNpBB//mZclilJZlK0cCc4rn275OVJMY2YHe9N0ev9eMX
 F+d4DlB9dZGRHkeuqBAXKM5lojttmB1spjP7W86kryG1D4KuUWVLvhW5o3BShKf/5NWIoKx1jE0
 fQNeix1+Nb09Xc83RQREBHk06YPeYwGFO8VAewmp1q3E9zlfYD1PldzZyqKzRJGoWKmhcvRwEyp
 Drnym5olLByJ4qx8kqOLAzhcLoeNRH2WkV5Ka1kW0p5VlS3ZJC1I/eWmPtvolUiy8kLuwGielGx
 Ug7SdA4ImSk+h2A==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

Add an Entry API for XArray that provides ergonomic access to array
slots that may be vacant or occupied. The API follows the pattern of
Rust's standard library HashMap entry API, allowing efficient
conditional insertion and modification of entries.

`Guard::entry` returns an `Entry` that is either `Vacant` or
`Occupied`. The functionality provided by the two entry types is
motivated by the needs of the Rust null block driver memory backing
implementation:

- `VacantEntry::insert` inserts a value and returns a borrow of it.
  `VacantEntry::insert_entry` inserts a value and returns an
  `OccupiedEntry` instead, for callers that need to perform further
  operations on the slot after insertion.
- `OccupiedEntry` provides access to the value through `get`,
  `get_mut` and `into_mut`, replaces the value through `insert` or
  `swap`, and removes it from the array through `remove`.
- `Entry::is_occupied` and the `index` methods support conditional
  logic and bookkeeping in callers.
- `into_guard` releases the borrow of the slot and returns the
  underlying guard, so a caller can continue operating on the array
  without dropping the lock.
- `Guard::find_next_entry` and `Guard::find_next_entry_circular`
  return an `OccupiedEntry` for the next occupied slot, the latter
  wrapping around at the end of the array.

The implementation uses the XArray state API (`xas_*` functions) for
efficient operations without requiring multiple lookups. A helper
function is added to rust/helpers/xarray.c to wrap `xas_error`, a static
inline C function that is not directly accessible from Rust.

Also update MAINTAINERS to cover the new Rust file.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 MAINTAINERS                     |   1 +
 rust/bindings/bindings_helper.h |   1 +
 rust/helpers/xarray.c           |   5 +
 rust/kernel/xarray.rs           | 207 ++++++++++++++++++-
 rust/kernel/xarray/entry.rs     | 437 ++++++++++++++++++++++++++++++++++++++++
 5 files changed, 646 insertions(+), 5 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 222b7fc2c3aa..845503be1f28 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30500,6 +30500,7 @@ B:	https://github.com/Rust-for-Linux/linux/issues
 C:	https://rust-for-linux.zulipchat.com
 T:	git https://github.com/Rust-for-Linux/linux.git xarray-next
 F:	rust/kernel/xarray.rs
+F:	rust/kernel/xarray/
 
 XBOX DVD IR REMOTE
 M:	Benjamin Valentin <benpicco@googlemail.com>
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 517c5872ad25..dd7c84b1a564 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -127,6 +127,7 @@ const blk_features_t RUST_CONST_HELPER_BLK_FEAT_ROTATIONAL = BLK_FEAT_ROTATIONAL
 const fop_flags_t RUST_CONST_HELPER_FOP_UNSIGNED_OFFSET = FOP_UNSIGNED_OFFSET;
 
 const xa_mark_t RUST_CONST_HELPER_XA_PRESENT = XA_PRESENT;
+const xa_mark_t RUST_CONST_HELPER_XA_FREE_MARK = XA_FREE_MARK;
 
 const gfp_t RUST_CONST_HELPER_XA_FLAGS_ALLOC = XA_FLAGS_ALLOC;
 const gfp_t RUST_CONST_HELPER_XA_FLAGS_ALLOC1 = XA_FLAGS_ALLOC1;
diff --git a/rust/helpers/xarray.c b/rust/helpers/xarray.c
index 473d7bd47a74..c8413d0f809b 100644
--- a/rust/helpers/xarray.c
+++ b/rust/helpers/xarray.c
@@ -44,3 +44,8 @@ __rust_helper void *rust_helper_xa_zero_to_null(void *entry)
 {
 	return xa_zero_to_null(entry);
 }
+
+__rust_helper int rust_helper_xas_error(const struct xa_state *xas)
+{
+	return xas_error(xas);
+}
diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index 189ff34047f5..bfa717ac89e7 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -13,11 +13,17 @@
         NonNull, //
     },
 };
+pub use entry::{
+    Entry,
+    OccupiedEntry,
+    VacantEntry, //
+};
 use kernel::{
     alloc,
     bindings,
     build_assert::build_assert,
     error::{
+        to_result,
         Error,
         Result, //
     },
@@ -209,7 +215,7 @@ fn drop(&mut self) {
     }
 }
 
-/// The error returned by [`store`](Guard::store).
+/// The error returned when a value could not be stored in an [`XArray`].
 ///
 /// Contains the underlying error and the value that was not stored.
 pub struct StoreError<T> {
@@ -273,6 +279,42 @@ pub fn get_mut(&mut self, index: usize) -> Option<T::BorrowedMut<'_>> {
         Some(unsafe { T::borrow_mut(ptr.as_ptr()) })
     }
 
+    /// Gets an entry for the specified index, which can be vacant or occupied.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, Entry}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// assert!(guard.get(42).is_none());
+    ///
+    /// match guard.entry(42) {
+    ///     Entry::Vacant(entry) => {
+    ///         entry.insert(KBox::new(0x1337u32, GFP_ATOMIC)?)?;
+    ///     }
+    ///     Entry::Occupied(_) => unreachable!("We did not insert an entry yet"),
+    /// }
+    ///
+    /// assert_eq!(guard.get(42), Some(&0x1337));
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn entry<'b>(&'b mut self, index: usize) -> Entry<'a, 'b, T> {
+        // Keep the walked state in the entry, so that operations on the entry
+        // do not walk the tree again.
+        let mut state = XArrayState::new(self, index);
+        match state.load() {
+            None => Entry::Vacant(VacantEntry::new(state)),
+            // SAFETY: `load` found `ptr` in the slot at the index of `state`. It does not return
+            // zero entries, so `ptr` came from `T::into_foreign` by the type invariant of
+            // `XArray`.
+            Some(ptr) => Entry::Occupied(unsafe { OccupiedEntry::new(state, ptr) }),
+        }
+    }
+
     #[inline]
     fn load_next(&self, index: usize) -> Option<(usize, NonNull<c_void>)> {
         XArrayState::new(self, index).load_next(usize::MAX)
@@ -342,6 +384,78 @@ pub fn find_next_mut(&mut self, index: usize) -> Option<(usize, T::BorrowedMut<'
             .map(move |(index, ptr)| (index, unsafe { T::borrow_mut(ptr.as_ptr()) }))
     }
 
+    /// Finds the next occupied entry starting from the given index.
+    ///
+    /// The search includes `index`. If the entry at `index` is occupied, it
+    /// is the entry that is returned.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(10, KBox::new(10u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    /// guard.store(20, KBox::new(20u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    ///
+    /// if let Some(entry) = guard.find_next_entry(5) {
+    ///     assert_eq!(entry.index(), 10);
+    ///     let value = entry.remove();
+    ///     assert_eq!(*value, 10);
+    /// }
+    ///
+    /// assert_eq!(guard.get(10), None);
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn find_next_entry<'b>(&'b mut self, index: usize) -> Option<OccupiedEntry<'a, 'b, T>> {
+        let mut state = XArrayState::new(self, index);
+        let (_, ptr) = state.load_next(usize::MAX)?;
+
+        // SAFETY: `load_next` found `ptr` in a slot and left `state` at the index of that slot.
+        // It does not return zero entries, so `ptr` came from `T::into_foreign` by the type
+        // invariant of `XArray`.
+        Some(unsafe { OccupiedEntry::new(state, ptr) })
+    }
+
+    /// Finds the next occupied entry starting at the given index, wrapping around.
+    ///
+    /// Searches for an entry starting at `index` up to the maximum index. If no entry
+    /// is found, wraps around and searches from index 0 up to `index`.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(100, KBox::new(42u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    /// let entry = guard.find_next_entry_circular(101);
+    /// assert_eq!(entry.map(|e| e.index()), Some(100));
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn find_next_entry_circular<'b>(
+        &'b mut self,
+        index: usize,
+    ) -> Option<OccupiedEntry<'a, 'b, T>> {
+        let mut state = XArrayState::new(self, index);
+
+        let (_, ptr) = state.load_next(usize::MAX).or_else(|| {
+            state.restart_at(0);
+            state.load_next(index)
+        })?;
+
+        // SAFETY: `load_next` found `ptr` in a slot and left `state` at the index of that slot.
+        // It does not return zero entries, so `ptr` came from `T::into_foreign` by the type
+        // invariant of `XArray`.
+        Some(unsafe { OccupiedEntry::new(state, ptr) })
+    }
+
     /// Removes and returns the element at the given index.
     pub fn remove(&mut self, index: usize) -> Option<T> {
         // SAFETY:
@@ -409,16 +523,14 @@ pub fn store(
 /// Internal state for XArray iteration and entry operations.
 ///
 /// `R` is the borrow held on the guard: either `&Guard` for read-only callers
-/// or `&mut Guard` for callers that modify the array.
+/// or `&mut Guard` for entry-style APIs that need to surrender the borrow back
+/// via [`XArrayState::into_guard`].
 ///
 /// # Invariants
 ///
 /// - `state` is always a valid `bindings::xa_state`.
 /// - `state.xa` aliases the xarray reachable through `guard`.
 pub(crate) struct XArrayState<R> {
-    // The borrow is held to guarantee exclusive access to the array. Nothing
-    // reads it yet, so silence the dead code warning.
-    #[expect(dead_code)]
     guard: R,
     state: bindings::xa_state,
 }
@@ -490,8 +602,93 @@ fn load_next(&mut self, max: usize) -> Option<(usize, NonNull<c_void>)> {
             }
         }
     }
+
+    #[inline]
+    fn status(&self) -> Result {
+        // SAFETY: `self.state` is a valid `xa_state` by the type invariant.
+        to_result(unsafe { bindings::xas_error(&self.state) })
+    }
+
+    /// Resets the state so the next operation walks the tree from the root,
+    /// starting at `index`.
+    #[inline]
+    fn restart_at(&mut self, index: usize) {
+        self.state.xa_index = index;
+        self.state.xa_node = bindings::XAS_RESTART as *mut bindings::xa_node;
+    }
 }
 
+// Operations that modify the array require exclusive access to the guard, so
+// they are only implemented for `XArrayState<&mut Guard>`.
+impl<'a, 'b, T: ForeignOwnable> XArrayState<&'b mut Guard<'a, T>> {
+    /// Stores `new` at the index of this state, returning the previous entry.
+    ///
+    /// The slot at the index of this state must be occupied. Storing to an
+    /// occupied slot is a simple pointer swap that cannot fail, by design of
+    /// the xarray data structure.
+    ///
+    /// The previous entry is returned as it was stored. An occupied slot
+    /// holds an entry that came from `T::into_foreign`, so the previous entry
+    /// is not a zero entry.
+    #[inline]
+    fn replace(&mut self, new: *mut c_void) -> *mut c_void {
+        // SAFETY: `self.state` is a valid `xa_state` by the type invariant. By the same
+        // invariant, `self.state.xa` aliases the xarray reachable through `self.guard`, whose
+        // lock we hold.
+        let old = unsafe { bindings::xas_store(&raw mut self.state, new) };
+
+        // NOTE: Storing to an occupied slot never fails. This is by design of
+        // the xarray data structure. If a slot is occupied, a store is a
+        // simple pointer swap.
+        debug_assert!(self.status().is_ok());
+
+        old
+    }
+
+    fn insert(&mut self, value: T) -> Result<*mut c_void, StoreError<T>> {
+        build_assert!(
+            T::FOREIGN_ALIGN >= 4,
+            "pointers stored in XArray must be 4-byte aligned"
+        );
+        let new = T::into_foreign(value).cast();
+
+        // SAFETY: `self.state` is a valid `xa_state` by the type invariant. By the same
+        // invariant, `self.state.xa` aliases the xarray reachable through `self.guard`,
+        // whose lock we hold. `new` came from `T::into_foreign`.
+        let old = unsafe { bindings::xas_store(&mut self.state, new) };
+
+        // NOTE: An insertion is only valid for a vacant slot, which holds `NULL` or a
+        // zero entry. A store to an occupied slot would overwrite the value in the slot
+        // without dropping it. A store that fails returns `NULL`.
+        //
+        // SAFETY: `xa_zero_to_null` only inspects the value of `old`.
+        debug_assert!(unsafe { bindings::xa_zero_to_null(old) }.is_null());
+
+        // All arrays created by this abstraction have `XA_FLAGS_TRACK_FREE` set, so the
+        // free mark must be cleared for a newly occupied index, as `__xa_store` does.
+        // This is a no-op if the store above failed.
+        //
+        // SAFETY: `self.state` is a valid `xa_state` by the type invariant, and we hold
+        // the lock on the xarray it refers to.
+        unsafe { bindings::xas_clear_mark(&self.state, bindings::XA_FREE_MARK) };
+
+        self.status().map(|()| new).map_err(|error| {
+            // SAFETY: `new` came from `T::into_foreign` and `xas_store` does not take
+            // ownership of the value on error.
+            let value = unsafe { T::from_foreign(new) };
+            StoreError { value, error }
+        })
+    }
+
+    /// Consumes `self` and returns the inner `&mut Guard`.
+    #[inline]
+    pub(crate) fn into_guard(self) -> &'b mut Guard<'a, T> {
+        self.guard
+    }
+}
+
+mod entry;
+
 // SAFETY: `XArray<T>` has no shared mutable state so it is `Send` iff `T` is `Send`.
 unsafe impl<T: ForeignOwnable + Send> Send for XArray<T> {}
 
diff --git a/rust/kernel/xarray/entry.rs b/rust/kernel/xarray/entry.rs
new file mode 100644
index 000000000000..7e4568760dfc
--- /dev/null
+++ b/rust/kernel/xarray/entry.rs
@@ -0,0 +1,437 @@
+// SPDX-License-Identifier: GPL-2.0
+
+use super::{
+    Guard,
+    StoreError,
+    XArrayState, //
+};
+use core::ptr::NonNull;
+use kernel::{
+    build_assert::build_assert,
+    prelude::*,
+    types::ForeignOwnable, //
+};
+
+/// Represents either a vacant or occupied entry in an XArray.
+pub enum Entry<'a, 'b, T: ForeignOwnable> {
+    /// A vacant entry that can have a value inserted.
+    Vacant(VacantEntry<'a, 'b, T>),
+    /// An occupied entry containing a value.
+    Occupied(OccupiedEntry<'a, 'b, T>),
+}
+
+impl<T: ForeignOwnable> Entry<'_, '_, T> {
+    /// Returns `true` if this entry is occupied.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// let entry = guard.entry(42);
+    /// assert_eq!(entry.is_occupied(), false);
+    ///
+    /// guard.store(42, KBox::new(0x1337u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    /// let entry = guard.entry(42);
+    /// assert_eq!(entry.is_occupied(), true);
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn is_occupied(&self) -> bool {
+        matches!(self, Entry::Occupied(_))
+    }
+}
+
+/// A view into a vacant entry in an XArray.
+pub struct VacantEntry<'a, 'b, T: ForeignOwnable> {
+    state: XArrayState<&'b mut Guard<'a, T>>,
+}
+
+impl<'a, 'b, T> VacantEntry<'a, 'b, T>
+where
+    T: ForeignOwnable,
+{
+    /// Creates a vacant entry from `state` that was walked to an empty index.
+    ///
+    /// Passing a `state` that was walked to an occupied index is a logic error. An insertion
+    /// through the entry then overwrites the value at the index without dropping it, which leaks
+    /// the value. This is not a memory safety issue, so this function is safe. The insertion
+    /// asserts that the index is empty when debug assertions are enabled.
+    #[inline]
+    pub(crate) fn new(state: XArrayState<&'b mut Guard<'a, T>>) -> Self {
+        Self { state }
+    }
+
+    /// Consumes the entry and returns a mutable reference to the underlying
+    /// guard.
+    ///
+    /// This releases the borrow on the entry's slot but retains the lock
+    /// guard so the caller can perform further operations on the array.
+    #[inline]
+    pub fn into_guard(self) -> &'b mut Guard<'a, T> {
+        self.state.into_guard()
+    }
+
+    /// Inserts a value into this vacant entry.
+    ///
+    /// Returns a reference to the newly inserted value.
+    ///
+    /// - This method will fail if nodes on the path to the index represented
+    ///   by this entry have to be allocated and the `GFP_NOWAIT` allocation
+    ///   of a node fails.
+    /// - This method will not drop the XArray lock.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, Entry}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// assert_eq!(guard.get(42), None);
+    ///
+    /// if let Entry::Vacant(entry) = guard.entry(42) {
+    ///     let value = KBox::new(0x1337u32, GFP_ATOMIC)?;
+    ///     let borrowed = entry.insert(value)?;
+    ///     assert_eq!(*borrowed, 0x1337);
+    /// }
+    ///
+    /// assert_eq!(guard.get(42).copied(), Some(0x1337));
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn insert(mut self, value: T) -> Result<T::BorrowedMut<'b>, StoreError<T>> {
+        let new = self.state.insert(value)?;
+
+        // SAFETY: `new` came from `T::into_foreign`. The entry has exclusive
+        // ownership of `new` as it holds a mutable reference to `Guard`.
+        Ok(unsafe { T::borrow_mut(new) })
+    }
+
+    /// Inserts a value and returns an occupied entry representing the newly inserted value.
+    ///
+    /// - This method will fail if nodes on the path to the index represented
+    ///   by this entry have to be allocated and the `GFP_NOWAIT` allocation
+    ///   of a node fails.
+    /// - This method will not drop the XArray lock.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, Entry}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// assert_eq!(guard.get(42), None);
+    ///
+    /// if let Entry::Vacant(entry) = guard.entry(42) {
+    ///     let value = KBox::new(0x1337u32, GFP_ATOMIC)?;
+    ///     let occupied = entry.insert_entry(value)?;
+    ///     assert_eq!(occupied.index(), 42);
+    /// }
+    ///
+    /// assert_eq!(guard.get(42).copied(), Some(0x1337));
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn insert_entry(mut self, value: T) -> Result<OccupiedEntry<'a, 'b, T>, StoreError<T>> {
+        let new = self.state.insert(value)?;
+
+        // SAFETY: `new` came from `T::into_foreign` and is guaranteed non-null.
+        let ptr = unsafe { NonNull::new_unchecked(new) };
+
+        // SAFETY: `ptr` came from `T::into_foreign`, and `XArrayState::insert` stored it in the
+        // slot at the index of `self.state`.
+        Ok(unsafe { OccupiedEntry::new(self.state, ptr) })
+    }
+
+    /// Returns the index of this vacant entry.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, XArray, Entry}};
+    /// let xa: Pin<KBox<XArray<KBox<u32>>>> =
+    ///     KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// assert_eq!(guard.get(42), None);
+    ///
+    /// if let Entry::Vacant(entry) = guard.entry(42) {
+    ///     assert_eq!(entry.index(), 42);
+    /// }
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn index(&self) -> usize {
+        self.state.state.xa_index
+    }
+}
+
+/// A view into an occupied entry in an XArray.
+///
+/// # Invariants
+///
+/// - `ptr` came from `T::into_foreign`.
+/// - The slot of the xarray at the index of `state` holds `ptr`.
+pub struct OccupiedEntry<'a, 'b, T: ForeignOwnable> {
+    state: XArrayState<&'b mut Guard<'a, T>>,
+    ptr: NonNull<c_void>,
+}
+
+impl<'a, 'b, T> OccupiedEntry<'a, 'b, T>
+where
+    T: ForeignOwnable,
+{
+    /// Creates an occupied entry from `state` that was walked to an index whose slot holds `ptr`.
+    ///
+    /// # Safety
+    ///
+    /// - `ptr` must have come from `T::into_foreign`.
+    /// - The slot of the xarray at the index of `state` must hold `ptr`.
+    #[inline]
+    pub(super) unsafe fn new(
+        state: XArrayState<&'b mut Guard<'a, T>>,
+        ptr: NonNull<c_void>,
+    ) -> Self {
+        // INVARIANT: By the safety requirements of this function, `ptr` came from
+        // `T::into_foreign`, and the slot at the index of `state` holds it.
+        Self { state, ptr }
+    }
+
+    /// Consumes the entry and returns a mutable reference to the underlying
+    /// guard.
+    ///
+    /// This releases the borrow on the entry's slot but retains the lock
+    /// guard so the caller can perform further operations on the array.
+    #[inline]
+    pub fn into_guard(self) -> &'b mut Guard<'a, T> {
+        self.state.into_guard()
+    }
+
+    /// Removes the value from this occupied entry and returns it, consuming the entry.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, Entry}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(42, KBox::new(0x1337u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    /// assert_eq!(guard.get(42).copied(), Some(0x1337));
+    ///
+    /// if let Entry::Occupied(entry) = guard.entry(42) {
+    ///     let value = entry.remove();
+    ///     assert_eq!(*value, 0x1337);
+    /// }
+    ///
+    /// assert_eq!(guard.get(42), None);
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn remove(mut self) -> T {
+        // The slot no longer holds `self.ptr` after this. The entry is consumed, so the type
+        // invariants do not have to hold any longer.
+        let ptr = self.state.replace(core::ptr::null_mut());
+
+        // SAFETY:
+        // - `ptr` is the entry that the slot held. By the type invariants, this is `self.ptr`,
+        //   which came from `T::into_foreign`.
+        // - As this method takes self by value, the lifetimes of any [`T::Borrowed`] and
+        //   [`T::BorrowedMut`] we have created must have ended.
+        unsafe { T::from_foreign(ptr.cast()) }
+    }
+
+    /// Returns the index of this occupied entry.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, Entry}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(42, KBox::new(0x1337u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    ///
+    /// if let Entry::Occupied(entry) = guard.entry(42) {
+    ///     assert_eq!(entry.index(), 42);
+    /// }
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn index(&self) -> usize {
+        self.state.state.xa_index
+    }
+
+    /// Replaces the value in this occupied entry and returns the old value.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, Entry}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(42, KBox::new(0x1337u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    ///
+    /// if let Entry::Occupied(mut entry) = guard.entry(42) {
+    ///     let new_value = KBox::new(0x9999u32, GFP_ATOMIC)?;
+    ///     let old_value = entry.insert(new_value);
+    ///     assert_eq!(*old_value, 0x1337);
+    /// }
+    ///
+    /// assert_eq!(guard.get(42).copied(), Some(0x9999));
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn insert(&mut self, value: T) -> T {
+        build_assert!(
+            T::FOREIGN_ALIGN >= 4,
+            "pointers stored in XArray must be 4-byte aligned"
+        );
+        let new = T::into_foreign(value).cast();
+
+        let old = self.state.replace(new);
+
+        // INVARIANT: `new` came from `T::into_foreign`, and `replace` stored it in the slot at
+        // the index of `self.state`.
+        //
+        // SAFETY: `new` came from `T::into_foreign` and is guaranteed non-null.
+        self.ptr = unsafe { NonNull::new_unchecked(new) };
+
+        // SAFETY:
+        // - `old` is the entry that the slot held. By the type invariants, it came from
+        //   `T::into_foreign`.
+        // - As this method takes `self` by mutable reference, the lifetimes of any
+        //   [`T::Borrowed`] and [`T::BorrowedMut`] we have created must have ended.
+        unsafe { T::from_foreign(old) }
+    }
+
+    /// Converts this occupied entry into a mutable reference to the value in the slot represented
+    /// by the entry.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, Entry}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(42, KBox::new(0x1337u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    ///
+    /// if let Entry::Occupied(entry) = guard.entry(42) {
+    ///     let value_ref = entry.into_mut();
+    ///     *value_ref = 0x9999;
+    /// }
+    ///
+    /// assert_eq!(guard.get(42).copied(), Some(0x9999));
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn into_mut(self) -> T::BorrowedMut<'b> {
+        // SAFETY: By the type invariants, `self.ptr` came from `T::into_foreign`.
+        unsafe { T::borrow_mut(self.ptr.as_ptr()) }
+    }
+
+    /// Returns a reference to the value in the slot represented by the entry.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, Entry}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(42, KBox::new(0x1337u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    ///
+    /// if let Entry::Occupied(entry) = guard.entry(42) {
+    ///     assert_eq!(*entry.get(), 0x1337);
+    /// }
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn get(&self) -> T::Borrowed<'_> {
+        // SAFETY:
+        // - By the type invariants, `self.ptr` came from `T::into_foreign`.
+        // - The borrow lives at most as long as the shared borrow of `self`.
+        //   `T::from_foreign` is only called by methods that take `self` by
+        //   value or by mutable reference, so it cannot be called before the
+        //   borrow ends.
+        unsafe { T::borrow(self.ptr.as_ptr()) }
+    }
+
+    /// Returns a mutable reference to the value in the slot represented by the
+    /// entry.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, Entry}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(42, KBox::new(0x1337u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    ///
+    /// if let Entry::Occupied(mut entry) = guard.entry(42) {
+    ///     *entry.get_mut() = 0x9999;
+    /// }
+    ///
+    /// assert_eq!(guard.get(42).copied(), Some(0x9999));
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn get_mut(&mut self) -> T::BorrowedMut<'_> {
+        // SAFETY:
+        // - By the type invariants, `self.ptr` came from `T::into_foreign`.
+        // - The borrow lives at most as long as the mutable borrow of `self`,
+        //   so it does not overlap with any other borrow created through the
+        //   entry. `T::from_foreign` is only called by methods that take `self`
+        //   by value or by mutable reference, so it cannot be called before
+        //   the borrow ends.
+        unsafe { T::borrow_mut(self.ptr.as_ptr()) }
+    }
+
+    /// Swaps the value in this entry with the provided value.
+    ///
+    /// After the call, `other` holds the value that was in the entry, and the
+    /// entry holds the value that was in `other`.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, Entry}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(42, KBox::new(100u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    ///
+    /// if let Entry::Occupied(mut entry) = guard.entry(42) {
+    ///     let mut other = 200u32;
+    ///     entry.swap(&mut other);
+    ///     assert_eq!(other, 100);
+    ///     assert_eq!(*entry.get(), 200);
+    /// }
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn swap<'c, U: 'c>(&'c mut self, other: &mut U)
+    where
+        T: ForeignOwnable<BorrowedMut<'c> = &'c mut U>,
+    {
+        core::mem::swap(self.get_mut(), other);
+    }
+}

-- 
2.54.0


