Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761150;
	b=P35q2TZTgqNoAXAZkvbDbyZHBBbXUednzw1h+dTORkaLvFRlz2oQpKMKRrB9sasJwI9W
	 4WeoEYAj7HM6k+vJvV804p8G08VlTBeFiIOBvU/ufBg9fQMA/nHV4JCpoUos/Y/297qgL
	 8P5CFQK9j5bNsl8AUv4moSCR4QxAii13FCWRZ5wd6ub6nLVLmewGbjCLXF0OQvV5/7X/W
	 hYlFkhDx3mFCqcmz3dK2v/kC3jBaTvYHrJb5crluqqjWuMmk0XswtTwc/VOEv4OLMXHMV
	 i0QheUnubDnJiO83+/1pvKx8oIO28zcW92ggBgOVuj6278Z8uIX/GcALReakZO5kR1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761150;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BdE5h+kVFtW65wJiCno7JcsauZXpzVE38nZiR4NDj9g=;
	b=sGKzpTxUcwnWQuGCVjslklxWmg4ie0cnJqy05eC41DHEJg4drfI5xnmoGG4ATExGXE+2
	 hWPx+7O4dL43Y5qYCbCcIcgWxT///etITiH4KmtwkQ7Ew8uieC3cMxue5z6pLLEfngEd9
	 A3fi5z3OAU85uufI+YPUBZlvn2OFJ2r7a/oDkYSdzVHXJoqnc9sz1dAO5bdXcH85osOTv
	 Ur5DZkTU9+iWlVFoIg4Lqlra/l9AwEQNMtQpS7FQoKKWsGXH2WgiiClhhzE2BkR+1BgNn
	 kJ+E6giR099pFS8+k06LOREbkUZduF+omofd88OM7CY43zChil4MATvsmfVEMVQybQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjTqL1ip;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E490606A338;
	Sun, 20 Dec 2026 10:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjTqL1ip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD9AD1F000E7;
	Sun, 20 Dec 2026 10:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761150;
	bh=BdE5h+kVFtW65wJiCno7JcsauZXpzVE38nZiR4NDj9g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GjTqL1ipvEXUfxcpIMf9alKbydffV3OZOEC2joDpvS40yUkfiMyrC/MOGONOX1fnI
	 WdqVevg41qCJwzVYyr+SWbUIv1K0XIs2I3M0asLN7RyVZ/Vn/HU2YnJQ+abQdEaUFn
	 SbK79Q1wa82PaHgCezp8ffkzzm5BV9xTy+IMq0NKWlRF84OO3oOzZKB1ZmTyZe16qD
	 /ZTUsKK3x5tVOfcSzjaDSIa+ps203QzwRVRBYQsmkDpetmRAQnytNW/j1GOiNEKIQV
	 DKWjNYz7Q9gNbi4fW8gt6fDy8o/gwwBJ9kelBh0d/3V/leqt0FJ3VF5pPCEIjuMOjb
	 D6yrt2vE8Fvtg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:10 +0100
Subject: [PATCH v8 9/9] rust: xarray: document `Guard` lock drop semantics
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
Message-Id: <20261220-xarray-entry-send-v8-9-c04255faf9f8@kernel.org>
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
 Mukesh Kumar Chaurasiya <mkchauras@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2940; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=cRDq0MkB0mc3RXSGm1OkaIQwg0n6lVqRJaWZQ95RGyo=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gjLq7Ge4MW71qbYWtqCqM9YHI5Egk27e5kW
 VDv/5N8RwqJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoIwAKCRD6UCkIqsW9
 0LHSD/4kpEzrKoSHUVguol5O6zfjUxzbYi/R9T1jhGtxg7iGzH2xweHeheO2sZ0nCNR+VPO9O/H
 d2MFaEms2bSpZ0eV1u2Now8U1qgBNO4A47PnvIVEXG8BsJ6YvItM2PC2O0TY7VnSnCRwPhujeZO
 kZZMBjCYhPOAEOdbabWO/JUfglUhGhBF13wINQwv6KvuIHIUeyaqyegx+xkBRJKKDwXyxOkTT7+
 euLj/XYoRO7vBEDc5Y2XHPVazzUZJv0EYc582KVtj/2CFVw1KVZJdtiGzJpVpznDs9aPz/+DeJK
 X0B1Gn0y5CWMRqiai/bATsjJGI9lx3zC46F4dQX3PikeRDubZs7T0m5Yh4mmAKTmGBVaKoeTeV7
 ngyW7hLHG3RXmb+5N3cthqrBYkEzMcrGx+X3KNcf8sZA49XB7d6jLJoK9/3fdezNmbEKIwKWDV0
 oSL7C06LFcy83BBQmTaOPF6wGfnKSDAyjMk4U/+mn8flF/iMO0HIQTTE4RxtqgFN3QKYHbPCJiq
 8h5tD1oxt/aRM0ILks2HzYNK72IFGMvE8GN/c588UGeR/i36DgW+tnT1xT0c6Kwp8LyC1rCaP3Z
 mXRUcWHsXElLjG5U6J+/UL7hBledj8+M91IT9wCO+2LUWsFPuYSaGdLhIGrKVSvZunVNgKhck/C
 rCEM+h+opSaRhNw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

`Guard::store` calls `__xa_store`, which drops the xarray lock to
allocate memory when called with blocking allocation flags and
reacquires it afterwards. A Rust lock guard is normally expected to
provide continuous mutual exclusion for its entire lifetime, so this
behavior can surprise users: a check-then-act sequence spanning a
blocking `store` call is not atomic.

Document the behavior on `Guard` and expand the `store` docs,
pointing to the entry API with preallocated memory as the way to
modify the array without dropping the lock.

Suggested-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/xarray.rs | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index 88953b92ccf2..1a22e62c1ff1 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -354,6 +354,21 @@ pub fn lock(&self) -> Guard<'_, T> {
 /// A lock guard.
 ///
 /// The lock is unlocked when the guard goes out of scope.
+///
+/// # Temporary lock drops
+///
+/// Unlike a typical Rust lock guard, holding a `Guard` does not guarantee
+/// continuous mutual exclusion for its entire lifetime: [`store`] may drop and
+/// reacquire the lock to allocate memory when called with blocking allocation
+/// flags. Other threads may lock and modify the array in that window, so a
+/// sequence of operations on the guard that spans such a call is not atomic.
+///
+/// To modify the array without dropping the lock, use the entry API with
+/// preallocated memory, see [`entry`] and [`insert_entry`].
+///
+/// [`store`]: Guard::store
+/// [`entry`]: Guard::entry
+/// [`insert_entry`]: Guard::insert_entry
 #[must_use = "the lock unlocks immediately when the guard is unused"]
 pub struct Guard<'a, T: ForeignOwnable> {
     xa: &'a XArray<T>,
@@ -625,7 +640,17 @@ pub fn remove(&mut self, index: usize) -> Option<T> {
 
     /// Stores an element at the given index.
     ///
-    /// May drop the lock if needed to allocate memory, and then reacquire it afterwards.
+    /// If `gfp` contains blocking allocation flags, this method may drop the
+    /// lock to allocate memory and reacquire it afterwards. Other threads may
+    /// lock and modify the array in that window, so callers must not rely on
+    /// this method being atomic with respect to other operations on the
+    /// guard.
+    ///
+    /// To store without dropping the lock, use the entry API with
+    /// preallocated memory. [`Guard::entry`] returns an [`Entry`] that can
+    /// store to a vacant index as well as to an occupied one.
+    /// [`Guard::insert_entry`] only stores to a vacant index, and fails with
+    /// [`EBUSY`] if the index is occupied.
     ///
     /// On success, returns the element which was previously at the given index.
     ///

-- 
2.54.0


