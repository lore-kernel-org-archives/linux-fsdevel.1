Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761109;
	b=uZAKI6Adnj9F3/+zq2l9XL49Cy0AXtp6ShSeAMsnCxBfcbPGCYMLv4nWJYIktmMsZ/ZP
	 YdgerUVb4ONFMouTvzx2jfrHXbCUypNSC0Vfh2D6biYVPUrdNxpUK5cFNQf+N8wX2HOSr
	 brAX7u07HrO3F6c8YA7FzvQl9uVXmfWhyB+ykSMERGfTtDF+nbcXPWSMEaE7KGSEZARN0
	 ThIzvDqVoLqSL2HkEcVwZ4pW7+zaLJwxSXhSkh3j7KdXPOvEZhrpVDcpDJl73gHVCYP8N
	 rLm/LF4cLH4xxIE5DyZLjW4tvhyE6qSBsm6hcBANr9xQ5v/HfZd7RDE0xrYbbRXyGeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761109;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ljlJzMdKe1RBPu8LmBQpUQY6u5VYMUjoZZoR7poDpdE=;
	b=BWiBne+f6rrbdHSUebr2jby8tB0DJHdq2QeVwGykJ6GtY2J0VJ8hOIgkE8y/L9+2LXDF
	 p1byWFs8sOVph/tbCC/sTr/c0CJI4/T5DfZM/JdJJWSH2XoMXxhj159OXFmKz7AatRpoC
	 T/qAo0ckmjc1lRgkWdql+RwyAT+pQWMzQW2nq0fXtCUIdLq7in3SSdusTbRZerd0sgA93
	 oER9ZVZnKHbkL/s5i8RzFvMx7euToPgKMQFOd3KgXTVv63Jfzjvd29yPidFPPJE5SjnWn
	 XHZllkQzJZV4scDKMrVk1sCCFHzlUxx7TM7AqVQ9crZcu67PS68FipFqJ82U9BhqwWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JfrDUt/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964DF606A31A;
	Sun, 20 Dec 2026 10:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfrDUt/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1FF01F000D9;
	Sun, 20 Dec 2026 10:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761109;
	bh=ljlJzMdKe1RBPu8LmBQpUQY6u5VYMUjoZZoR7poDpdE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JfrDUt/vz7t+Cxn+N71hW/i2NwydbkajeMUWxh+9N8Crk5RQNWjxrIWs8cE1JYE00
	 fDlhlauBSuUoKfv2J0jnavkoN+StCKRHQQU679Sbx26PUtZlTKjlNafFSNmNK72gmP
	 p5vhLtcZWW2660NV9++zLfNWTUZJkBc+u2egOAG/jSaWkedqhezgf6MRTNDM7R4ev/
	 kR/GSYEAtcBK8u1uR4GocgbT8fCd1apg73zE7ztG4RWr/VV/SKPM6SWHRNZVWKhq2I
	 BCeaRjGWZs00B7/Zsnv7OWWKJnoXpm0gYKCcMEzeUBaFN7fSiRY0kyMg4Fq4KAf9Yi
	 pminonlYoB8rA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:04 +0100
Subject: [PATCH v8 3/9] rust: xarray: simplify `Guard::load`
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
Message-Id: <20261220-xarray-entry-send-v8-3-c04255faf9f8@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2477; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=61oB4NH+s/wMAhuRTAJJERGSJDapqpCP2A3chxzS7ac=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gdh2LpOSk3LBoM9YrtqWgKL0b1XcugV83US
 E2BeaWHhVCJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoHQAKCRD6UCkIqsW9
 0NQWD/0Rlg8CWTGRwVlcx78xztvWXAgT/Mdbs3/lLPP7UFgm9e8BaxliCI3kViOiY5NVKROmpDv
 JxnKYBIMsbpm4QiGwxBDAjLg6HltQCFYiSeRP7RzmsNYh0IOogbTnmGLKqaWrl2s2Tfn7ePQ4BU
 nRFGv1zLk1Dwh105yeWjuGD1qocouJ8JycAj2qjmcrNOQ+ey0y0g+xaqt9UiMUl1tLpx1rOco2B
 yhVDOTM8+e/Zs+CKk+QtO68+NpQKur+gJiQa8zfwBSXMfClh3K8n7jfl3wK0EVNFv5jbSj8/f/H
 wyXgXeV5MvQmIC+HG/ipekBndr0wWgVEQ8GzMgq/Lm4XbTCG7QcT31xXdbkY0hgd7Vw4bNTq+SU
 3oUlX7TDmBWrQ19Tz42cqH3NAPxSB3iyp3e8u/5NM9Cb/Y23S0ztG6sOTs4qpbg6SEFC0oCzX6L
 c5HRST5N5F0zn39AYqsi7xUE11z33S4Sd49vtsJbCqDWN8+aCYM+qzLVpaaUOWNRyltdtRQcwfB
 MbdYRv7lVCHM9dtoCBWF0NwJ/FLW9rskqRwo5bkn69ulBBxI+JRGU2wRXOMGUaC8/LJhW8uWCgs
 eoafTH//P6ur8bJIkqIr+hZC0Ucn737pj4Cl6yiGYoAbzrRCDR4z+gkhI8Dg/P9vLUUOS9VzRiz
 lPb/mVJRaZEdS/w==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

Simplify the implementation by removing the closure-based API from
`Guard::load` in favor of returning `Option<NonNull<c_void>>` directly.

The closure-based API existed to avoid passing around untyped
pointers. The following patches add find and entry operations that
need to store the returned pointer in entry objects and pass it
between internal functions, where the closure style does not scale.
Change `load` to return the pointer directly, establishing the style
used for the rest of the series. Pointers are still only converted to
references at the public API boundary.

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/xarray.rs | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index 1db3ed3d2fc3..92483c4469e9 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -236,28 +236,25 @@ fn from(value: StoreError<T>) -> Self {
 }
 
 impl<'a, T: ForeignOwnable> Guard<'a, T> {
-    fn load<F, U>(&self, index: usize, f: F) -> Option<U>
-    where
-        F: FnOnce(NonNull<c_void>) -> U,
-    {
-        let mut state = XArrayState::new(self, index);
-        Some(f(state.load()?))
+    #[inline]
+    fn load(&self, index: usize) -> Option<NonNull<c_void>> {
+        XArrayState::new(self, index).load()
     }
 
     /// Provides a reference to the element at the given index.
+    #[inline]
     pub fn get(&self, index: usize) -> Option<T::Borrowed<'_>> {
-        self.load(index, |ptr| {
-            // SAFETY: `ptr` came from `T::into_foreign`.
-            unsafe { T::borrow(ptr.as_ptr()) }
-        })
+        let ptr = self.load(index)?;
+        // SAFETY: `ptr` came from `T::into_foreign`.
+        Some(unsafe { T::borrow(ptr.as_ptr()) })
     }
 
     /// Provides a mutable reference to the element at the given index.
+    #[inline]
     pub fn get_mut(&mut self, index: usize) -> Option<T::BorrowedMut<'_>> {
-        self.load(index, |ptr| {
-            // SAFETY: `ptr` came from `T::into_foreign`.
-            unsafe { T::borrow_mut(ptr.as_ptr()) }
-        })
+        let ptr = self.load(index)?;
+        // SAFETY: `ptr` came from `T::into_foreign`.
+        Some(unsafe { T::borrow_mut(ptr.as_ptr()) })
     }
 
     /// Removes and returns the element at the given index.

-- 
2.54.0


