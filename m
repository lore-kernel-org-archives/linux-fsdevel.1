Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385079;
	b=jwAdfF+LjNx+zP2ulmwRMrz47i/+7fQtCwxLc9ZwBKVB0SfWaYuymn1UQUVPvDF3sNUb
	 vhlCe3qWnhe4q0dJoNJ79uf3fafdBtZiYfbpWPtlCCy4as0efObrl5/GrUUIQ6lp3LDYV
	 nN3i3pUZXpJcx8n1Ly9d30iBCatssWF856yPgpugS3cV32SDUdi/kXVPTXiseznQAdpjY
	 zP8j26CqbazSyC3GqpJoHtWyJ1GfPsUJcFCYlWSzIgDfWWifAuOamN9xX6HX27p6PNt5N
	 upw8n14GaoQN3b6FVIZxeDpJP7XarLZSV0Lhle5YGFR3aPHZGup+1LUxYPPo2q9nozA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T0nl3Lj531GR967t0wvE+pz70/noyprAGsYbkPnaJLI=;
	b=5PuzshDXmsBaN5LKDnwXIPYNq5deJ3ZQ3oPmB6yHA8yU1Sh2k4CF8WEnDmvEeAYkqrAO
	 krVJbWCQxznaZy7w0U+t/kCPAJfp523nnW+zNrlY/7Aspy1Unl1RqMjn77/Pn245EPCEE
	 O7jxuN7BbL7IT31uiuWSyPLpTc3f3NgQ1+CzdWZzRbmHCezV4P2ENKrCi3BNAu+H4LX16
	 I00s2+xn3AauQS2KUd5G6Keebzl4TdiQwNucPf3b5EcnLb1P/ubzdgn+M40/GI3Gsc0ZA
	 bUKmlY0LbI+YuBwWfdgUymyOuU6xTHM+KOksI5Z3vGYG/foKdd1EaBv2FCEN26c5CyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ENY/HLG/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A328606A334;
	Wed, 16 Dec 2026 01:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENY/HLG/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622061F00936;
	Wed, 16 Dec 2026 01:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385079;
	bh=T0nl3Lj531GR967t0wvE+pz70/noyprAGsYbkPnaJLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ENY/HLG//MJgJu8hXC2MGj3fIWlZFeqZNomxn473DOxBapxWFe26mUOi/Q76loUN2
	 i7FLzjQfVvBlHzSLz4mBV8dlDdWmhXDY6ZyVEEATheQg/bTv21xwQ7nBinsJSo5yg7
	 avSwikXflUMxqQSiyAVC/AGHbcJ1CU7sENDDy9paLcJRp0ejsinZPaZjo+KdInqR7R
	 MPuIRfXRL4Ola1Hf40U2GdOlCu5W7DVDgA84BjGDTgHDnZzSQkmVRGLbFbUvBVBe92
	 YDFEkGv2dlJAG2faKzA3bdAo4VGPh+RKFAg+/r9ZQ7ymvwfRYc4ew5BYcFet+P/6WC
	 1hfXDzMqPU68Q==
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
Subject: [PATCH 06/10] rust: miscdevice: allow file data to borrow from the registration
Date: Wed, 16 Dec 2026 02:37:04 +0100
Message-ID: <20261216013713.2909410-7-dakr@kernel.org>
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

Currently, MiscDevice::File is required to be 'static, which prevents
drivers from borrowing registration data for the lifetime of an open
file.

Since misc_deregister() releases the file data of all open files before
the registration data is dropped, we can allow the file data returned by
MiscDevice::open() to borrow from the registration.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/miscdevice.rs        | 81 ++++++++++++++++++++++----------
 samples/rust/rust_misc_device.rs | 29 ++++++++----
 2 files changed, 74 insertions(+), 36 deletions(-)

diff --git a/rust/kernel/miscdevice.rs b/rust/kernel/miscdevice.rs
index 1554e760b278..b435f2ba1367 100644
--- a/rust/kernel/miscdevice.rs
+++ b/rust/kernel/miscdevice.rs
@@ -69,6 +69,7 @@ pub struct MiscDeviceRegistration<T> {
     #[pin]
     inner: Opaque<bindings::miscdevice>,
     #[pin]
+    #[borrowed]
     data: T,
 }
 
@@ -114,12 +115,13 @@ pub unsafe fn register<'a>(
         })
     }
 
-    /// Borrows the registration for the duration of a misc device callback.
+    /// Borrows the registration from a misc device callback.
     ///
     /// # Safety
     ///
     /// `reg_desc` must be the registration descriptor passed to a `misc_ops` callback for
-    /// `T`, and `'a` must not outlive that callback.
+    /// `T`. The borrow must end when the callback returns, except that `open` may let the
+    /// file data borrow the registration until the corresponding `close` returns.
     unsafe fn from_raw<'a>(reg_desc: *mut bindings::miscdevice) -> &'a Self {
         let ptr = Opaque::cast_from(reg_desc);
         // SAFETY: `reg_desc` points to the pinned `inner` field of `Self`. The misc core
@@ -166,17 +168,26 @@ pub trait MiscDevice: Sized + Sync {
     ///
     /// This type must be pointer-sized, so it will usually be a [`KBox`] or [`Arc`].
     ///
+    /// The file data may borrow from the registration for `'a`. The misc core calls
+    /// [`Self::close`] before the registration data is dropped, even if the file
+    /// remains open during deregistration.
+    ///
     /// [`Arc`]: crate::sync::Arc
-    type File: ForeignOwnable + Send + Sync + 'static;
+    type File<'a>: ForeignOwnable + Send + Sync + 'a
+    where
+        Self: 'a;
 
     /// Called when the misc device is opened.
     ///
     /// The returned pointer will be stored as the private data for the file.
-    fn open(_misc: &MiscDeviceRegistration<Self>, _file: &File) -> Result<Self::File>;
+    fn open<'a>(_misc: &'a MiscDeviceRegistration<Self>, _file: &File) -> Result<Self::File<'a>>;
 
     /// Called once per successful [`Self::open`] on final file release or device deregistration,
     /// whichever happens first. The underlying [`File`] may already have been released.
-    fn close(_misc: &MiscDeviceRegistration<Self>, data: Self::File) {
+    fn close<'a>(_misc: &MiscDeviceRegistration<Self>, data: Self::File<'a>)
+    where
+        Self: 'a,
+    {
         drop(data);
     }
 
@@ -189,28 +200,34 @@ fn close(_misc: &MiscDeviceRegistration<Self>, data: Self::File) {
     /// error, the kernel will complete initialization of the VMA according to the properties of
     /// `vma`.
     #[optional]
-    fn mmap(
+    fn mmap<'a>(
         _misc: &MiscDeviceRegistration<Self>,
-        _data: <Self::File as ForeignOwnable>::Borrowed<'_>,
+        _data: <Self::File<'a> as ForeignOwnable>::Borrowed<'_>,
         _file: &File,
         _vma: &VmaNew,
-    ) -> Result;
+    ) -> Result
+    where
+        Self: 'a;
 
     /// Read from this miscdevice.
     #[optional]
-    fn read_iter(
+    fn read_iter<'a>(
         _misc: &MiscDeviceRegistration<Self>,
-        _kiocb: Kiocb<'_, Self::File>,
+        _kiocb: Kiocb<'_, Self::File<'a>>,
         _iov: &mut IovIterDest<'_>,
-    ) -> Result<usize>;
+    ) -> Result<usize>
+    where
+        Self: 'a;
 
     /// Write to this miscdevice.
     #[optional]
-    fn write_iter(
+    fn write_iter<'a>(
         _misc: &MiscDeviceRegistration<Self>,
-        _kiocb: Kiocb<'_, Self::File>,
+        _kiocb: Kiocb<'_, Self::File<'a>>,
         _iov: &mut IovIterSource<'_>,
-    ) -> Result<usize>;
+    ) -> Result<usize>
+    where
+        Self: 'a;
 
     /// Handler for ioctls.
     ///
@@ -218,13 +235,15 @@ fn write_iter(
     ///
     /// [`kernel::ioctl`]: mod@crate::ioctl
     #[optional]
-    fn ioctl(
+    fn ioctl<'a>(
         _misc: &MiscDeviceRegistration<Self>,
-        _data: <Self::File as ForeignOwnable>::Borrowed<'_>,
+        _data: <Self::File<'a> as ForeignOwnable>::Borrowed<'_>,
         _file: &File,
         _cmd: u32,
         _arg: usize,
-    ) -> Result<isize>;
+    ) -> Result<isize>
+    where
+        Self: 'a;
 
     /// Handler for ioctls.
     ///
@@ -235,22 +254,25 @@ fn ioctl(
     /// or takes a pointer to data with the same layout in both ABIs.
     #[cfg(CONFIG_COMPAT)]
     #[optional]
-    fn compat_ioctl(
+    fn compat_ioctl<'a>(
         _misc: &MiscDeviceRegistration<Self>,
-        _data: <Self::File as ForeignOwnable>::Borrowed<'_>,
+        _data: <Self::File<'a> as ForeignOwnable>::Borrowed<'_>,
         _file: &File,
         _cmd: u32,
         _arg: usize,
-    ) -> Result<isize>;
+    ) -> Result<isize>
+    where
+        Self: 'a;
 
     /// Show info for this fd.
     #[optional]
-    fn show_fdinfo(
+    fn show_fdinfo<'a>(
         _misc: &MiscDeviceRegistration<Self>,
-        _data: <Self::File as ForeignOwnable>::Borrowed<'_>,
+        _data: <Self::File<'a> as ForeignOwnable>::Borrowed<'_>,
         _m: &SeqFile,
         _file: &File,
-    );
+    ) where
+        Self: 'a;
 }
 
 /// The `struct misc_ops` callbacks for a Rust miscdevice.
@@ -273,7 +295,8 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
             return ret;
         }
 
-        // SAFETY: The misc core keeps the registration alive for this callback.
+        // SAFETY: On success, the misc core calls `close` before `misc_deregister` returns,
+        // so the file data can borrow the pinned registration until `close` returns.
         let misc = unsafe { MiscDeviceRegistration::from_raw(reg_desc) };
 
         // SAFETY:
@@ -364,9 +387,15 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
     ///
     /// For the duration of `'a`, `mfile` must be in a callback after a successful `Self::open`
     /// and before `Self::close`. Any active `fdget_pos` calls on the file must hold `f_pos_lock`.
-    unsafe fn borrow_file<'a>(
+    ///
+    /// The caller must pass the file data to a callback generic over `'reg`, since
+    /// `T::File<'reg>` may be invariant in the lifetime of the registration borrow.
+    unsafe fn borrow_file<'a, 'reg: 'a>(
         mfile: *mut bindings::misc_file,
-    ) -> (<T::File as ForeignOwnable>::Borrowed<'a>, &'a File) {
+    ) -> (<T::File<'reg> as ForeignOwnable>::Borrowed<'a>, &'a File)
+    where
+        T: 'reg,
+    {
         // SAFETY: `open` stored the result of `into_foreign` in `driver_priv` and the misc
         // core waits for this callback to finish before invoking `close`.
         let data = unsafe { T::File::borrow((*mfile).driver_priv) };
diff --git a/samples/rust/rust_misc_device.rs b/samples/rust/rust_misc_device.rs
index c514daee188f..4e802f2a8a72 100644
--- a/samples/rust/rust_misc_device.rs
+++ b/samples/rust/rust_misc_device.rs
@@ -184,9 +184,9 @@ struct RustMiscDeviceFile {
 
 #[vtable]
 impl MiscDevice for RustMiscDevice {
-    type File = Pin<KBox<RustMiscDeviceFile>>;
+    type File<'a> = Pin<KBox<RustMiscDeviceFile>>;
 
-    fn open(misc: &MiscDeviceRegistration<Self>, _file: &File) -> Result<Self::File> {
+    fn open<'a>(misc: &'a MiscDeviceRegistration<Self>, _file: &File) -> Result<Self::File<'a>> {
         let dev = ARef::from(misc.device());
 
         dev_info!(dev, "Opening Rust Misc Device Sample\n");
@@ -205,11 +205,14 @@ fn open(misc: &MiscDeviceRegistration<Self>, _file: &File) -> Result<Self::File>
         )
     }
 
-    fn read_iter(
+    fn read_iter<'a>(
         _misc: &MiscDeviceRegistration<Self>,
-        mut kiocb: Kiocb<'_, Self::File>,
+        mut kiocb: Kiocb<'_, Self::File<'a>>,
         iov: &mut IovIterDest<'_>,
-    ) -> Result<usize> {
+    ) -> Result<usize>
+    where
+        Self: 'a,
+    {
         let me = kiocb.file();
         dev_info!(me.dev, "Reading from Rust Misc Device Sample\n");
 
@@ -220,11 +223,14 @@ fn read_iter(
         Ok(read)
     }
 
-    fn write_iter(
+    fn write_iter<'a>(
         _misc: &MiscDeviceRegistration<Self>,
-        mut kiocb: Kiocb<'_, Self::File>,
+        mut kiocb: Kiocb<'_, Self::File<'a>>,
         iov: &mut IovIterSource<'_>,
-    ) -> Result<usize> {
+    ) -> Result<usize>
+    where
+        Self: 'a,
+    {
         let me = kiocb.file();
         dev_info!(me.dev, "Writing to Rust Misc Device Sample\n");
 
@@ -240,13 +246,16 @@ fn write_iter(
         Ok(len)
     }
 
-    fn ioctl(
+    fn ioctl<'a>(
         _misc: &MiscDeviceRegistration<Self>,
         me: Pin<&RustMiscDeviceFile>,
         _file: &File,
         cmd: u32,
         arg: usize,
-    ) -> Result<isize> {
+    ) -> Result<isize>
+    where
+        Self: 'a,
+    {
         dev_info!(me.dev, "IOCTLing Rust Misc Device Sample\n");
 
         // Treat the ioctl argument as a user pointer.
-- 
2.56.1

