Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761116;
	b=kgHrLcAeXcmTOfPf6QUtnXFFMwB7Mqis3byNuRQMrMJRAl0dNYsiUCNuJbtvVWJ6C+tK
	 M9y+KCkFAopg6zFGbF1kyr/tnO2RBDpd0shvcLUkROJNiEspBsozbhkTjmPVU/7/ZWCwc
	 vQku00pKDSzZ7LltMF5gGsKZyHA06KI03d/Z3Ugkb3TkrIyEcDJ6kvN34XRbg0MJqcjW/
	 GgeYVvOZUXgMrmv/jVGC6Qvmv0Snspm/OctkjTZagqOhV+DFjoybfKXMJtv5NirBu1WdP
	 qNp/Y2ojCkXaatQrUN5ggs9gY8jDHzsD8jIVn3sa2itOU/80ZtRAEwhymqi3lJpk9wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761116;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7VOnVaU+BViw+MqHdGEmCXdLL2qlcZQgRjR4cZsT+IY=;
	b=iO+cRYVMKS9bgbgI1YS73qpgqjslc3BibItrEVg6OrK7tYPDbFXA4P+FzF5aRCknuqft
	 xfn57dECmziK1AnPx7eZqUdwfgVfv3fB0Fd/ZPmQtX/C79GP+uuGrRDbiKJesIe6dY1Ru
	 FpJH9Im4HlGurpKHycLbtcqnI8QzBzD1MLtu3LnHk1/SWCBtkukAzQNn9r7AAP/iu19g9
	 9Jj9rs5h55+3VqYI3KvTmZuGHvyoOatksSr9p2xLIJrYeJiYHiIHQWnpXC6uqotYHQ5o9
	 4Yp3y+4avfssE2lApu/HoZ0RfnHXh7vFrRXffsZO5VEaMChvDGj24buSE1hBlzAEqDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RF5K6s07;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD43606A333;
	Sun, 20 Dec 2026 10:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RF5K6s07
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E971F000D9;
	Sun, 20 Dec 2026 10:05:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761116;
	bh=7VOnVaU+BViw+MqHdGEmCXdLL2qlcZQgRjR4cZsT+IY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RF5K6s07GFUf5Ti0DXNZZpQFn0hf9UgXK8oThNO4yuJ/03Qw8YGgSA0iO8Uq5WqDj
	 YTUFsi48SeYW4QSE6jYb+IF7JUThT/OfJCEP4arIyHRE6Rc3q6dcy/8ZdX8msyE1ku
	 HTfVqMy5KhJZ7nbkF2074p3J/EquPsjJoPsrfMgTVagI2XqQc3Ir/6hWEGhuUOhN3s
	 8R7GUagMp/UhecAEb1bSAWOsop8f53LMCOu2xs/QVUZGVuVPDsAprM/hkc2EP1CQYd
	 RVyCM1vx15fCrGACok3MvElRNs8WUgO2ypXr7ZaDxXM4hjnvXwC46fooEcJj8cN+sV
	 hT77a7MwlCkNg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:05 +0100
Subject: [PATCH v8 4/9] rust: xarray: add `find_next` and `find_next_mut`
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
Message-Id: <20261220-xarray-entry-send-v8-4-c04255faf9f8@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6216; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=guQ3Xee5MeRxDu9ViPdrJsqquI8Qrj7vf2OdIxcm1HI=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gerMpPkRxjLOd3enl1Ct8vXztNVA7IA5uka
 tDZ4JDHdGWJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoHgAKCRD6UCkIqsW9
 0KMbD/0YqkrWvyhEKKynWEtkD7nUtq1XcliTLYP9hYib10XBntxX6mtl3Thh0doOr4c6vmOnw9A
 H0VuzJJQHq1Y6ZV2wjz5DUD87CaREYy65xjC5nzBrZZ/6zZ/XKSyxrzLEDsztPrF1cwBMjYsnvm
 yMc+aJbm7WpPuJerBVMqY4oM0L8Go0GqzBfcq6yObDbO7hH8Dfj8akTgyuu73h+uwtt1f2f3lkw
 eCcjsUhbeiJqn1resSC6M/TGvJ5bPXGdYLoNmP05nlJFDQlk9JrW1P/7HLRyBDoHI+9WYDoV80w
 LCj6PZ3bi1jkxcDP3/FjYkJuVgHuxyrzI0ezDj8HF0j7Uqd6lFPb4TXvAoJwarWqvkPINdHrRRw
 7WQ/rcXKv77WWWQaztXDSu31CMfOXWw3IQTykGhIktRhd1h5M4dT+WcVy57rHRZ5+v2q/HuZAv1
 2sd2qowWhUZeki9sCkmDz1TiWST1d9yvaPgSoNCqg1Zy6VP6yHUJGBo5bD0+wkhot9XQcE5mu8W
 pDliNF4+O7AdtZf4+fexc6LGDFWo8slvsr3BooJWUirqSv8TxgKi5grWbYLsDdMuFpJRws0DS9g
 A99zkpg/6Xdjs77zIC7ptyexIAZwSe3bFcRR0pWnvkS+GU6YfK0s8y1X5KQQzaKbwa7/C9gDOeE
 qttRwlTPCLxIBsw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

Add methods to find the next element in an XArray starting from a
given index. The methods return a tuple containing the index where the
element was found and a reference to the element.

The implementation uses the XArray state API via `xas_find` to avoid taking
the RCU lock, as an exclusive lock is already held by `Guard`.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/xarray.rs | 109 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 109 insertions(+)

diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index 92483c4469e9..189ff34047f5 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -242,6 +242,22 @@ fn load(&self, index: usize) -> Option<NonNull<c_void>> {
     }
 
     /// Provides a reference to the element at the given index.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind}};
+    /// let xa = KBox::pin_init(new_xarray!(AllocKind::Alloc1), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// // Expanding an empty `Alloc1` array stores an internal zero entry at
+    /// // index 0. It must not be visible through the API.
+    /// guard.store(5, KBox::new(0xcafeu32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    /// assert_eq!(guard.get(0), None);
+    /// assert_eq!(guard.find_next(0).map(|(i, v)| (i, *v)), Some((5, 0xcafe)));
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
     #[inline]
     pub fn get(&self, index: usize) -> Option<T::Borrowed<'_>> {
         let ptr = self.load(index)?;
@@ -257,6 +273,75 @@ pub fn get_mut(&mut self, index: usize) -> Option<T::BorrowedMut<'_>> {
         Some(unsafe { T::borrow_mut(ptr.as_ptr()) })
     }
 
+    #[inline]
+    fn load_next(&self, index: usize) -> Option<(usize, NonNull<c_void>)> {
+        XArrayState::new(self, index).load_next(usize::MAX)
+    }
+
+    /// Finds the next element starting from the given index.
+    ///
+    /// The search includes `index`. If there is an element at `index`, it is
+    /// the element that is returned.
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
+    /// assert_eq!(guard.find_next(5), Some((10, &10)));
+    /// assert_eq!(guard.find_next(11), Some((20, &20)));
+    ///
+    /// // The search includes the given index.
+    /// assert_eq!(guard.find_next(10), Some((10, &10)));
+    ///
+    /// // There is no element at or after index 21.
+    /// assert_eq!(guard.find_next(21), None);
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn find_next(&self, index: usize) -> Option<(usize, T::Borrowed<'_>)> {
+        self.load_next(index)
+            // SAFETY: `ptr` came from `T::into_foreign`.
+            .map(|(index, ptr)| (index, unsafe { T::borrow(ptr.as_ptr()) }))
+    }
+
+    /// Finds the next element starting from the given index, returning a mutable reference.
+    ///
+    /// The search includes `index`. If there is an element at `index`, it is
+    /// the element that is returned.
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
+    /// if let Some((found_index, mut_value)) = guard.find_next_mut(5) {
+    ///     assert_eq!(found_index, 10);
+    ///     *mut_value = 0x99;
+    /// }
+    ///
+    /// assert_eq!(guard.get(10).copied(), Some(0x99));
+    ///
+    /// # Ok::<(), kernel::error::Error>(())
+    /// ```
+    #[inline]
+    pub fn find_next_mut(&mut self, index: usize) -> Option<(usize, T::BorrowedMut<'_>)> {
+        self.load_next(index)
+            // SAFETY: `ptr` came from `T::into_foreign`.
+            .map(move |(index, ptr)| (index, unsafe { T::borrow_mut(ptr.as_ptr()) }))
+    }
+
     /// Removes and returns the element at the given index.
     pub fn remove(&mut self, index: usize) -> Option<T> {
         // SAFETY:
@@ -381,6 +466,30 @@ fn load(&mut self) -> Option<NonNull<c_void>> {
         // SAFETY: `xa_zero_to_null` only inspects the value of `ptr`.
         NonNull::new(unsafe { bindings::xa_zero_to_null(ptr) }.cast())
     }
+
+    fn load_next(&mut self, max: usize) -> Option<(usize, NonNull<c_void>)> {
+        loop {
+            // SAFETY: `self.state` is a valid `xa_state` by the type invariant. By the same
+            // invariant, `self.state.xa` aliases the xarray reachable through `self.guard`,
+            // whose lock we hold.
+            let ptr = unsafe { bindings::xas_find(&raw mut self.state, max) };
+            if ptr.is_null() {
+                break None;
+            }
+
+            // Unlike the normal API, `xas_find` does not filter out internal entries. Arrays
+            // created with [`AllocKind::Alloc1`] store `XA_ZERO_ENTRY` at index 0 when they
+            // are expanded from empty. Skip zero entries and continue the search, like the
+            // `xas_retry` loop in `xa_find` does. Retry entries cannot be observed here
+            // because they require concurrent modification of the array, and we hold the
+            // lock.
+            //
+            // SAFETY: `xa_zero_to_null` only inspects the value of `ptr`.
+            if let Some(ptr) = NonNull::new(unsafe { bindings::xa_zero_to_null(ptr) }) {
+                break Some((self.state.xa_index, ptr));
+            }
+        }
+    }
 }
 
 // SAFETY: `XArray<T>` has no shared mutable state so it is `Send` iff `T` is `Send`.

-- 
2.54.0


