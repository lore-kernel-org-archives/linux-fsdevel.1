Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385056;
	b=0WEUS9ec0NdiRiMc5BXSt6//xxdDWTiBo278I0vxQeAnPJPPwrDPYlucypK1YLkeqSh/
	 v/cufNZkfR3+aqEeCXPVxC7MsMWIZY3P1jDQEdWyM+uX/tamq+PKFhCTi4KFcT2gKM61D
	 0RmMy0MZ9nY4wmccMozVEM0vDOMemr7tEme1SNuZN77E2i+GBWVL5SAG4RCzSetB0N7tL
	 8hP+XApNDnVskLU156ujjMS2b/cWVvBpK9VySCfvP0z0fHN+ycs3H21BTQDTCilhwwiCJ
	 OcQ/1cESddlNuyLhqltivKZHoFIHAmi0rAwK+kYKeNXVKCUq5G9swajG9UK0yDmJKFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QdwDyyx4nuFRUaYcf+z4vQIkiZ2p4726xWSESDy/EFY=;
	b=TJ7aljCFiy1ta1ldEBUveuJnkqJCGXD3FIVa9dxPitbxngYQtS3AJSd/najS+FHOwxGf
	 cPy8Y95NzqjLvYW05mCF+AAT7fQGNLsmRmgUxV1HtwmucEDjUp7YVWaF1JN9hZ2sEFdcA
	 RGy5BEXeUc9oXMB6oa3dxAIu1UYzdbZrjQ8pxQ+9+72lrONg2aeU5QH8dRY37teXJkOvG
	 Be+rXEycHYVRM0JxQDHV65vpXHu7jVM7SwaY1m4d3iI4quxmCdICI5wtcEVrLdcCKLZLP
	 dChuKsCjSt3PrZe0quzLqWptRkMjhyaVrUwL7sRvv10OVONh8brSOgQDv3iHHxO714A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGp3kuKV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CFA606A329;
	Wed, 16 Dec 2026 01:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGp3kuKV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C34691F00936;
	Wed, 16 Dec 2026 01:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385056;
	bh=QdwDyyx4nuFRUaYcf+z4vQIkiZ2p4726xWSESDy/EFY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FGp3kuKVsw5+3kUOiNP6rn+QMtJfkfvY8ZGuXlUEggVDGawSxa3+SqwyxeneJulKv
	 dlY17n6fMOBv5sqTxLdddd0ypoHbkDyLkoo+TqPr3skfvwWyKc69NhJ87sZCJbVpPf
	 AO+s/Ya4+DC8XGK1i50d0IzXXeGXhUKGvv4cFa2X2z5oqg8tsypQkEuIlPHody2J1C
	 UO21NNNLyiSc2mDnjT3dsK+XWsMhljgEh1SNywu9cVC7cqRMvpJt8PIeCJ4CK1Mjsx
	 u1E7z4dWqGzpRPzws6hmwkMPo4M6W92Eqgf6PdtAgizLP7Djsens6HmpntRQMeY8qu
	 CoR8/mGG3ZztQ==
From: Danilo Krummrich <dakr@kernel.org>
To: arnd@arndb.de,
	gregkh@linuxfoundation.org,
	aliceryhl@google.com,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	tmgross@umich.edu,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz
Cc: linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 02/10] rust: fs: decouple Kiocb from file data storage
Date: Wed, 16 Dec 2026 02:37:00 +0100
Message-ID: <20261216013713.2909410-3-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216013713.2909410-1-dakr@kernel.org>
References: <20261216013713.2909410-1-dakr@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Currently, Kiocb::file() assumes that the file data is stored directly
in file->private_data.

For misc devices using struct misc_ops, however, file->private_data
points to a struct misc_file which in turn stores the file data in
driver_priv.

More in general, how a subsystem stores its file data is an
implementation detail that Kiocb, as a generic filesystem abstraction,
should be unaware of.

Thus, let the subsystem pass the file data to Kiocb::from_raw().

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/fs/kiocb.rs   | 51 +++++++++++++++++++++++++--------------
 rust/kernel/miscdevice.rs | 24 ++++++++++--------
 2 files changed, 47 insertions(+), 28 deletions(-)

diff --git a/rust/kernel/fs/kiocb.rs b/rust/kernel/fs/kiocb.rs
index 84c936cd69b0..ca40def690d3 100644
--- a/rust/kernel/fs/kiocb.rs
+++ b/rust/kernel/fs/kiocb.rs
@@ -8,35 +8,53 @@
 
 use core::marker::PhantomData;
 use core::ptr::NonNull;
-use kernel::types::ForeignOwnable;
+
+use kernel::{
+    prelude::*,
+    types::ForeignOwnable, //
+};
+
+struct FileData<'a, T> {
+    ptr: NonNull<c_void>,
+    _p: PhantomData<&'a T>,
+}
 
 /// Wrapper for the kernel's `struct kiocb`.
 ///
-/// Currently this abstractions is incomplete and is essentially just a tuple containing a
-/// reference to a file and a file position.
-///
-/// The type `T` represents the filesystem or driver specific data associated with the file.
+/// This pairs the request's file position with the filesystem or driver-specific data `T`
+/// associated with the same open file.
 ///
 /// # Invariants
 ///
-/// `inner` points at a valid `struct kiocb` whose file has the type `T` as its private data.
+/// * `inner` points to a valid `struct kiocb` and this wrapper has exclusive access to `ki_pos`.
+/// * `data.ptr` satisfies the safety requirements of [`ForeignOwnable::borrow`] for `T` and `'a`.
 pub struct Kiocb<'a, T> {
     inner: NonNull<bindings::kiocb>,
-    _phantom: PhantomData<&'a T>,
+    data: FileData<'a, T>,
 }
 
 impl<'a, T: ForeignOwnable> Kiocb<'a, T> {
-    /// Create a `Kiocb` from a raw pointer.
+    /// Create a `Kiocb` from an I/O request and its associated file data.
     ///
     /// # Safety
     ///
-    /// The pointer must reference a valid `struct kiocb` for the duration of `'a`. The private
-    /// data of the file must be `T`.
-    pub unsafe fn from_raw(kiocb: *mut bindings::kiocb) -> Self {
+    /// For the duration of `'a`, `kiocb` must point to a valid `struct kiocb` and its
+    /// `ki_pos` field must only be accessed through the returned `Kiocb`.
+    ///
+    /// `data` must have been returned by `T::into_foreign` for this file. The file data
+    /// must remain foreign-owned and must not be mutably borrowed for the duration of `'a`.
+    pub unsafe fn from_raw(kiocb: *mut bindings::kiocb, data: *mut c_void) -> Self {
+        // INVARIANT: The caller guarantees that `kiocb` is valid, that we have
+        // exclusive access to `ki_pos`, and that `data` can be borrowed with
+        // `T::borrow` for `'a`.
         Self {
             // SAFETY: If a pointer is valid it is not null.
             inner: unsafe { NonNull::new_unchecked(kiocb) },
-            _phantom: PhantomData,
+            data: FileData {
+                // SAFETY: `data` comes from `T::into_foreign`, which never returns null.
+                ptr: unsafe { NonNull::new_unchecked(data) },
+                _p: PhantomData,
+            },
         }
     }
 
@@ -47,11 +65,8 @@ pub fn as_raw(&self) -> *mut bindings::kiocb {
 
     /// Get the filesystem or driver specific data associated with the file.
     pub fn file(&self) -> <T as ForeignOwnable>::Borrowed<'a> {
-        // SAFETY: We have shared access to this kiocb and hence the underlying file, so we can
-        // read the file's private data.
-        let private = unsafe { (*(*self.as_raw()).ki_filp).private_data };
-        // SAFETY: The kiocb has shared access to the private data.
-        unsafe { <T as ForeignOwnable>::borrow(private) }
+        // SAFETY: By the type invariant, `data.ptr` can be borrowed for `'a`.
+        unsafe { T::borrow(self.data.ptr.as_ptr()) }
     }
 
     /// Gets the current value of `ki_pos`.
@@ -62,7 +77,7 @@ pub fn ki_pos(&self) -> i64 {
 
     /// Gets a mutable reference to the `ki_pos` field.
     pub fn ki_pos_mut(&mut self) -> &mut i64 {
-        // SAFETY: We have exclusive access to the kiocb, so we can write to `ki_pos`.
+        // SAFETY: We have exclusive access to `ki_pos` by the type invariant.
         unsafe { &mut (*self.as_raw()).ki_pos }
     }
 }
diff --git a/rust/kernel/miscdevice.rs b/rust/kernel/miscdevice.rs
index 900676ea6bbc..2ce94c04ddff 100644
--- a/rust/kernel/miscdevice.rs
+++ b/rust/kernel/miscdevice.rs
@@ -296,15 +296,17 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
 
     /// # Safety
     ///
-    /// `kiocb` must be correspond to a valid file that is associated with a
-    /// `MiscDeviceRegistration<T>`. `iter` must be a valid `struct iov_iter` for writing.
+    /// `kiocb` must be a valid request for a file opened by `Self::open`, with exclusive
+    /// access to `ki_pos`. `iter` must be a valid `struct iov_iter` for writing.
     unsafe extern "C" fn read_iter(
         kiocb: *mut bindings::kiocb,
         iter: *mut bindings::iov_iter,
     ) -> isize {
-        // SAFETY: The caller provides a valid `struct kiocb` associated with a
-        // `MiscDeviceRegistration<T>` file.
-        let kiocb = unsafe { Kiocb::from_raw(kiocb) };
+        // SAFETY: The request refers to a valid open file.
+        let data = unsafe { (*(*kiocb).ki_filp).private_data };
+        // SAFETY: The caller provides a valid request with exclusive access to `ki_pos`.
+        // `open` stored the result of `into_foreign` and `release` cannot run during I/O.
+        let kiocb = unsafe { Kiocb::from_raw(kiocb, data) };
         // SAFETY: This is a valid `struct iov_iter` for writing.
         let iov = unsafe { IovIterDest::from_raw(iter) };
 
@@ -316,15 +318,17 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
 
     /// # Safety
     ///
-    /// `kiocb` must be correspond to a valid file that is associated with a
-    /// `MiscDeviceRegistration<T>`. `iter` must be a valid `struct iov_iter` for reading.
+    /// `kiocb` must be a valid request for a file opened by `Self::open`, with exclusive
+    /// access to `ki_pos`. `iter` must be a valid `struct iov_iter` for reading.
     unsafe extern "C" fn write_iter(
         kiocb: *mut bindings::kiocb,
         iter: *mut bindings::iov_iter,
     ) -> isize {
-        // SAFETY: The caller provides a valid `struct kiocb` associated with a
-        // `MiscDeviceRegistration<T>` file.
-        let kiocb = unsafe { Kiocb::from_raw(kiocb) };
+        // SAFETY: The request refers to a valid open file.
+        let data = unsafe { (*(*kiocb).ki_filp).private_data };
+        // SAFETY: The caller provides a valid request with exclusive access to `ki_pos`.
+        // `open` stored the result of `into_foreign` and `release` cannot run during I/O.
+        let kiocb = unsafe { Kiocb::from_raw(kiocb, data) };
         // SAFETY: This is a valid `struct iov_iter` for reading.
         let iov = unsafe { IovIterSource::from_raw(iter) };
 
-- 
2.56.1

