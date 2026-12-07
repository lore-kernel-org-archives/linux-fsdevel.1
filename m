Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654592;
	b=YC2usdknaebQZ+9leKfYB6WEPSUUlX0/rcr2o1H4OMmVCh6xXD5moqP+//5zOCG7N/Tx
	 oBCoD2UdUjE/s9AdDTGznHFltcy9amLSo8fICZO+W3ClgYXlIhc5TpWWEawqPvNg4N4aD
	 5zvMm3QxhdLcHRE+eh2uDeTqxwV/56EKuqX5YsrVQJzItipvnIrDOmWTVQ+cN1S+FOEeG
	 bWw/Dei6drbFM2Ia00Ms/RfAkCJqi5r5UPV6TNPCAl2dmxm5kXuf/5pY55EvoNIo1xCDk
	 WodL9GKzdEv/xedZgCQLb7nfebhB6Fee9a/rIPFnVDhqOoZ0hcCT7l8U4kOo9oZ9vXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654592;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1DVaWNG2Pt7DYzWF+J+VrIS0kXld3kbPWNPtgh83fFE=;
	b=NaPcg0sYRS7Hs2N4B72bNEXLKvBsy9s7RUCcb7r0GwpEY55sWayaO8qnK40LAva8uonC
	 948XfDQu7W4hN60y9Q/xwuws7dGcW/tMkTpiuyJcjoM3aAU1ujMYSiFlf2SSwNW6B1IZx
	 7cH1hZ5OGfR4jBQPzoQhZckP5tqHQ9F7TMN/G2a9tfTjXULcalb01vxywW4HKbud6wvYi
	 +Rz4DkfDnITmr9IXzx58ujNLEufN/7ANIjJPVqR4aZckzMy7w5Vkn7Q6R+1a1OqCyERLu
	 kJqPQDncLQgFpVcf19gT8tnA66FIMOjGwnAEYk2heksHs+02AVIK95q8z1hoaJrAYlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvJjH9VQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD13606A333;
	Mon,  7 Dec 2026 14:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvJjH9VQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06091F00A1C;
	Mon,  7 Dec 2026 14:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654592;
	bh=1DVaWNG2Pt7DYzWF+J+VrIS0kXld3kbPWNPtgh83fFE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MvJjH9VQarV2mvKOwr2/kQFWxerNCyI4AfIYin6d89oBLjeGDzuwCTIDPKOPrI5hN
	 tY2J9GMIdDNFND4qZ8KtdhEIpiCCJqAeWmQzz03nIWWuuptmforHACXf3FXADK3w2G
	 mbuz2f03mxK7uG4urGC331cUi55sGJ5Hnp6NvEisyT6mSbMNNILsW1mxETBzVZ/BEn
	 n5HZARnE5XSLkX+DEc5beM5dBNxgb+fz9TEkyB5qMw9zy1db7oEgT05lkh//0JbHDc
	 fsbLPoTreSugCfvWo38mTJMRZbSvUSzusqYda9LQw294b1FCRM81OEbR/XnvikdFx/
	 fSrY2wY38syNA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:41:03 +0100
Subject: [PATCH v7 10/10] rust: xarray: document `Guard` lock drop
 semantics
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
Message-Id: <20261207-xarray-entry-send-v7-10-a49dd24aa827@kernel.org>
References: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
In-Reply-To: <20261207-xarray-entry-send-v7-0-a49dd24aa827@kernel.org>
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
 Uladzislau Rezki <urezki@gmail.com>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2687; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=puBYr/ZhkxJwLODNgSCcIBgBhVCrwJrzsKYSGr3JWqQ=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWwd2x234mc2NfRzdBtMa3lkY3CTA4B9t7t/
 KnZFTCTFlaJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFsAAKCRD6UCkIqsW9
 0LU1D/9nY3VQHSJQBAdOiRzqvh2X7yuydHOlGyEHc5cJzpl0tTswW4Yj0BdfVsViMAmMkwm6e2L
 nnph1EcF+XDpZ2yf63Bx0be/jT7zDfvr9KZNvi57TKYBSOWX1fnicOoPWt9k5a9/uFUYGIPdXYW
 DUXr+0CVvym7mbUgqZl2scgfr9+QmpVxNSSGKVhoX1UXimIG+RptYMUrkEURY4vr9AhYN9Rv/vN
 AEEDSZ3OhvNZDAR2G3RLE21+Wk3TgqkpMjjRR6CcnoSsZ7rqqjronsVPK6VtS5hEbGlizGRUfO0
 +y1O3e84gHZs3rdNtH/kxp6TZ5eZDgTy1xOhQFtnCH0AaIyVURklBIL434IQN3d1SlAfWYz1deh
 tT/rkxZupybauMs+mxh4k5DxCrLqAd7FyAcp59E35Hw/V9ui1mmG7jRyY+l6rR7T5TepyvRgaDh
 I5mMR+gnMJ2NCtCmpVLd0kVkJDVhec32qSH877zDk9AhEsJKiBn7yMrZgG4APIxKypVLVKObBwH
 VG46sxPCP5sMsP2dxF2A8pCsXInUxXMKjS8OSlGoTI8+NIBlkeAohxHRDL0m7jFRol1GTGF+nCa
 8oRadalQcfiEHVCOdFO8vm7MrIPY5VlcPT7exlCdHDvkp1hueq/isnyQ+iGYxQdeshItMIw7cc/
 GdINvxz3n/2EFbg==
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
 rust/kernel/xarray.rs | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index 58206d615052..032a707878bf 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -268,6 +268,21 @@ pub fn lock(&self) -> Guard<'_, T> {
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
@@ -518,7 +533,12 @@ pub fn remove(&mut self, index: usize) -> Option<T> {
 
     /// Stores an element at the given index.
     ///
-    /// May drop the lock if needed to allocate memory, and then reacquire it afterwards.
+    /// If `gfp` contains blocking allocation flags, this method may drop the
+    /// lock to allocate memory and reacquire it afterwards. Other threads may
+    /// lock and modify the array in that window, so callers must not rely on
+    /// this method being atomic with respect to other operations on the
+    /// guard. To store without dropping the lock, use [`Guard::insert_entry`]
+    /// with preallocated memory.
     ///
     /// On success, returns the element which was previously at the given index.
     ///

-- 
2.54.0


