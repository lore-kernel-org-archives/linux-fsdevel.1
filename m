Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654574;
	b=lj3sjvqf/vXWTWrd1aUa65pMhGTezER21Zutwy9zVMgr2pAUuTg6cnrwjyvPqmNMbmhr
	 RLDcLZZ5GfJwQGP1efY9XQmjbN6k2QPjJ9roPG3JMej/81PNmk7qDgvDDZEikF4WgTnuP
	 F7giV1wVqZ2qQp3yIjDMBmTnmiqa7zC7xnkd/Wo4/R6aHA/IS0lsFYZAz/vJ5rzgvlUqt
	 L+ryvi1tD4aeUA+tYzh7Q62CyeM50pDthXo1LVe6xn0bvg2GlHsDlc7AIZC4Xc0n2HNLd
	 zmTAqWrOkSVP/WcEAivMFbKFeBBzu7y4e60n3uBZlntNlKSVCSDXbNpzOVILhLfzE2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654574;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RYgyej6VJXinG0j5H4snx6qlnpQUrb+pN+lnCP9m9ew=;
	b=y7hRCGP8EiO+K5F6PtXDXFwjtl9jgi64iO9JQd0PSpmJH4XktpfZQG8rnNq8+n+HExkB
	 Ah5qvZzbhHcWWKhOQyRDzmxAvnpOGFj7YO4SnqVk5jhZgFVyrx+Jw/At7Lrl168KCZu6+
	 tdFSCndFKx6QqIS9Qzz8bfAnXH3C+O4yePgY6M1XLbpze7cRm4phdECSv+ybNjCZeZfww
	 BmEV88fscNM8dEhzVD+jl0Lv+9bLl5mc4A8KRqTWZcOAPi1l7+XMkk5ZbSV2LETV/XN3b
	 VSra6f46QFKfJwKG+XTiUzpe0RyGmXH39YfptsvCy8Qr4HZ/EioQDEga9TGFk/yrM0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LK3kp45+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A787606A324;
	Mon,  7 Dec 2026 14:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LK3kp45+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117B11F00A13;
	Mon,  7 Dec 2026 14:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654573;
	bh=RYgyej6VJXinG0j5H4snx6qlnpQUrb+pN+lnCP9m9ew=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LK3kp45+Qu0NLvuJ0FbVeFvdTGbjXXC6SB5YrC1BXy0Ggb4Qgt8E2Ys9lX6EqJHyz
	 n5y8H5dCyz/l35em8jg8hr/eGcmhSJSBOS0rDlMcbThhgIRjWGO/njXUgEBYMMz6hb
	 Jo8Tvu1zFetOSjqTsbzQ11UuLWIldp9CQKUpjeIvnWvaH+KMnjSKx1NMbq3wTxjdel
	 RD7fZpwxpjvXIUdy1XZWxMWHWXZrudhQ/dpMcDh0qdieboY/TdXgPlVmYr7SwI7jEf
	 4QUo/mUw7F6zoxE4rq7Jw8OKIr9eUed43Zi6uifzce0NpYk0O5t0JNIXlDn+IYkvMa
	 MsY6y+23xVTaA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Mon, 07 Dec 2026 15:40:56 +0100
Subject: [PATCH v7 03/10] rust: xarray: simplify `Guard::load`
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
Message-Id: <20261207-xarray-entry-send-v7-3-a49dd24aa827@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2477; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=OAZ7sXzDc6Yv3oax6CA/0PNUhaMNYIu/ecWoMy7OYhY=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrFsWqT/k6CuziG1PwQTAfZl/KmacnolRHGhnC0
 erkOiLJYvCJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxbFqgAKCRD6UCkIqsW9
 0C2CEACJtLFG47NBx93nhyXoI7TDKxlP1nL7h1BBTg4OblLZ9o8u4MPBGqzibplNaluDWV0GmP3
 l89C+ECtR2PVsHVsFS3dKOo1tjnY5wXbXGbdBokPstEQZOvY4RM7ChYD9huzaO0QDxigFNA/+QA
 cRdTOokGTtg0Zhf1kh3ZzNQSZM2TOJsy0Lq72hNP88SYMMnMxVxwTw9ZW4mWnkR6S/RvDsiaS/H
 +aKRXD3HZLXXTJbcJdhjxZ4WApt4MIeuPzs4FItWUwJtUAZjpl/Ko+gUYO7ISxTql2itEbVtjHo
 F7yLGZifuoZRt9lc46fwAC9zqFeagMjCne5svJ3Ege+zziUi3up8KScmEPy92t2OwhN31ivKQ5F
 gdLxrb9xezr0iwd4SDPoS1kEqd2VlhdWbz2SILmHEfQEo7a62SpmNub+Js2d/QJBW3o7I/ueJ/2
 ui7T1Y+A3qhrYYSpKgcWfyvB0aYNccKdu0MFaO4nZOY93mOwP9SWwIRH2daoQuYyz7AfymkejjG
 XzFoDX5BWZUAjCqYjNPV+8e1VnOojXAIcYKs96YtsITs5kbji+dqKUizggim2j3gEE2r78LTcWh
 1MfYqWHK7QKldhpvZ1wIm0q8x88+LekbPoNYRMHgyptilqckeUlpKEBYV7xkrHkE9PU+17iOtV5
 Aqk4lJNVhAVVySw==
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
index 2e00f080c6cd..d205fad67694 100644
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


