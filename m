Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654580;
	b=Hg3nn2cGom1MPCU7vVDd9jErAF2W8mJXmynX7PRdtJhnxIJZ1KPWutKtnT7i9gqcsctg
	 sATbfr9MUXSDyLo9l6ugas8KB2TMaaD5q1keTVZHuSetl5JUoIqzHYUC4/uFeLCwY4nqP
	 0DneP4WXdsRYIzsdDePHrLSVMqPmCTiGA3Y6Aipd5EB29uIQI+WcWDtOCBDAD8aXyv8Tx
	 9+pDMNX62oUeh5sPH6CWaIF5lzwApMTjfYm4TcOatuPHlQclBifon3X3wjzC5rF/wVGEo
	 xZ0joGmTi8K80TmFggBSQpaHrIPK6lYJLSZJX9GmGIUhd5LI1vAtQNq8U6+8Dbv5N8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654580;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=90sP2pyB95RIzrmZyEmDqzF5kJUhl7LqD5blZC1GBQE=;
	b=es/2JAliHad9rdZzfN2TwiRq87JTCMhWkjMSUkvopQB8vAl9qbK+zNoqNuHIWeLR4PLe
	 VK3POcu220TVGHXEjR5B/uS+XdDe/+4ETHQZSPiDJ8uiJcv6BMIRnVuqVlwMOmtURt9mY
	 WWCpKh4wE7tXpSlQ5MnqxGahHKEBGJ4bo1+YYXTSEhyFoT0x1RLoYDlx5x4hRwga5VE5c
	 NIs+1RnOd4Lf8Vin8z8kxwpoXHOkZZz8pfG/DT2DWmc2WHTiqlfyEogI25xuFTDqs5uhu
	 z+yPSiNq2cY3uBMmbItji5ACi5PNoY19/PVZgnvjEwzRrPUTYWffwQLOfUoCi3VAgGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RuEFsJdi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C94A606A330;
	Mon,  7 Dec 2026 14:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RuEFsJdi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FD51F00A13;
	Mon,  7 Dec 2026 14:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654579;
	bh=90sP2pyB95RIzrmZyEmDqzF5kJUhl7LqD5blZC1GBQE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RuEFsJdicpcYgF9i2IMH5oLtJdp4skGJLEPXh/AEb9s/D8h74JIpFYFcjHizefldv
	 WiGf/0Vcf6w/Xi07GojC9cH3nqcOLEVLmdyWPorplPgS7qIk+RAtTL8MHw9hmOEXKL
	 MK9XpXZ78oOapAYJQitj3s7Brr183Vuu+cwZonsKs8S3XgEOnu7lrZ1BJJaFAUHSsR
	 wKPBAq7d+VFiadnVgPtEMM0IHUv+hSUPLm8xvahO4Or/CBAb2FAu/JKK+DGIchCnh0
	 FqVsZfYiLqhAzyzQrR+nm2v4rKY7iabzCJ73HNqmjePvEGWEkYfbyriK00/Nplelg/
	 HeRmaQfpM6/mg==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:40:57 +0100
Subject: [PATCH v7 04/10] rust: xarray: add `find_next` and `find_next_mut`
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
Message-Id: <20261207-xarray-entry-send-v7-4-a49dd24aa827@kernel.org>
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
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5965; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=j+cwy6pvFlLcWutIQpg+uhMLM+IwMoR04lsaZXrVrmk=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWrNNKr+0qFJiIhbLDewnwrGCLGnk9sbUCTm
 ABgIBBFzCaJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFqwAKCRD6UCkIqsW9
 0BWED/9BVS+HtUdiAP1Pk7bZ40Rbe88grO0Y0SSD48lv3892hKUstqKLE7NGCLQA3mvfZL6VdRx
 p5pL2BBEtpLHGC5swvPqzwO1tYt51Xo4MDLFsR6Q1otgegmgetJRNGfV6QjSzW3tqbS8nEmca+u
 VeZ4Q0giQNHNdHx+9YGU2Sx2iKvYZ8munbjMVWjJSGhiYs5xXaRX5jnhlzarxlPX0QzxrG2KSfY
 K23Lz8fPR8MT8PducMSDm5JAHdcqGCCtubCKPmdV0Yfyr5qJcEgSFTGcvVHm0OBK59Ybrc8qTE5
 Eh+EuWlh4voaYTJg1sMO99aEhRaRzmnBwS79qJMIyqIXwFJ3843F7UJjeRKALRmllJZSVak4Vr7
 3kZ3lkA3FYRAb82/btzS8nreKqPLFBN2oVKwYAoyJn7hgzNx3e2AdeEOeUWmuSV/f4aznUkwowU
 /bc+ONyM1AkufiCbCbsALy6LmG5Hvwnl8ZzG/fG2AwV1zQcMivPIsn80BVNVpMo2H5LwDh5P+XJ
 gCO6YtDhhg8nU5q8Z8pPHaE6f5Ib5atOSaYCXyeXmlvSTKBbIvgoCVmfXXtWRI9sVoH6LXrMexs
 JgIc3APHSluYsUx1VuY9wwq3BwQWTZdVmruUnE4jDexRqLLhMs40zxD8Fqos4fmUj/ip0a8jpr/
 a0fp7gOL2Muu+jQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

Add methods to find the next element in an XArray starting from a
given index. The methods return a tuple containing the index where the
element was found and a reference to the element.

The implementation uses the XArray state API via `xas_find` to avoid taking
the rcu lock as an exclusive lock is already held by `Guard`.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/xarray.rs | 104 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/rust/kernel/xarray.rs b/rust/kernel/xarray.rs
index d205fad67694..414be00e0914 100644
--- a/rust/kernel/xarray.rs
+++ b/rust/kernel/xarray.rs
@@ -242,6 +242,22 @@ fn load(&self, index: usize) -> Option<NonNull<c_void>> {
     }
 
     /// Provides a reference to the element at the given index.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, XArray}};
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
@@ -257,6 +273,70 @@ pub fn get_mut(&mut self, index: usize) -> Option<T::BorrowedMut<'_>> {
         Some(unsafe { T::borrow_mut(ptr.as_ptr()) })
     }
 
+    #[inline]
+    fn load_next(&self, index: usize) -> Option<(usize, NonNull<c_void>)> {
+        XArrayState::new(self, index).load_next(usize::MAX)
+    }
+
+    /// Finds the next element starting from the given index.
+    ///
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, XArray}};
+    /// let mut xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
+    /// let mut guard = xa.lock();
+    ///
+    /// guard.store(10, KBox::new(10u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    /// guard.store(20, KBox::new(20u32, GFP_ATOMIC)?, GFP_ATOMIC)?;
+    ///
+    /// if let Some((found_index, value)) = guard.find_next(11) {
+    ///     assert_eq!(found_index, 20);
+    ///     assert_eq!(*value, 20);
+    /// }
+    ///
+    /// if let Some((found_index, value)) = guard.find_next(5) {
+    ///     assert_eq!(found_index, 10);
+    ///     assert_eq!(*value, 10);
+    /// }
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
+    /// # Examples
+    ///
+    /// ```
+    /// # use kernel::{prelude::*, xarray::{new_xarray, AllocKind, XArray}};
+    /// let mut xa = KBox::pin_init(new_xarray!(AllocKind::Alloc), GFP_KERNEL)?;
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
@@ -383,6 +463,30 @@ fn load(&mut self) -> Option<NonNull<c_void>> {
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


