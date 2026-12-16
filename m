Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385090;
	b=11natpyP/8hNWXcsyFZxEM2wGbu40cp9cWXPa00LjJDG9Lj3SmIMFYyqh7KHNgSD8piU
	 fo+Qcz8sxr4+52eE5in6xeBiZH9yLHTYOPxAj6TXja+/7fX0FAPANUbMI/ipn7lKH5u+b
	 i3dbCuXTSK63VHL6gKVifpj32tNmMyR5DMOO7Uj41ieUlbCIf3mgHi6QibqFnVHx8BoOp
	 Y89JHjhzIyYH9XnVPw1Qko0lRV1jycmOJrmdhY2750eSWxa9k4z+pdOYCLkzwVx9zfTAW
	 0Yxf4VKMiyBg2QmAxqJ2JW5tBDJFtyR+JC06v64p3SSyklrpjlKDmppRT78a4D7hF+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rlVvsbOMFIzqUq/yWWegVC5H1aG7ct2XEX4MYUnfie8=;
	b=ZEZZs43Gg+eN44hWuaISGzSikbOy8/cN7hT/LOMxE8pWmU5wMEne2nVfZObEM/HZH0wb
	 6Ug6DxDxHN8axLaSwC3PA2xCroWrXH3aPjDjQG0FLDN/yscQaVaIb+hCbgzCG2qkQhR7Z
	 INZI3BnbmFKgJLUrnAzIoCq0cr8JAco98VDXksn3v88DpKwNwrkq48xIaLukruWukAiYf
	 QA/wqbcz/FToy/zwRJzJX2CmqZH5+kk3V84QJCYF3L5fLbiaKVltbx5ODiQ0n85S3/Y7q
	 ozTqJ+sxp21SNV8CsP10noOvcTn3E9t6hvLhIIxtakRhLQ9dclvybvHBn+Xj82T7T2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUokLY2O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28E5606A31D;
	Wed, 16 Dec 2026 01:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUokLY2O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E77D1F01569;
	Wed, 16 Dec 2026 01:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385089;
	bh=rlVvsbOMFIzqUq/yWWegVC5H1aG7ct2XEX4MYUnfie8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eUokLY2O2kY8ck46dHmjCASAlmnfQjSUj4R+8JabGqHrV56DsZa+DNMoz9Mzfo+8m
	 X4IQ9IROqE82rcFQ9DazcrqZR+v1d0WrM+cT0kVAcssh+jpbyCFDlHqO4AcqcYx6cc
	 gwuT4N2vszUd13rH5bQh9+96+AFl3qENfyRyp+bwTnaXx7Os6bn1N7HGMs8l0LE5PI
	 ju7BDxfYy8MUarDdNcA6qUAKjXPJpcudPiOWk15ckbc9KjOcnW91d386KFnDXgECvz
	 t88tMoGH959SCMWJV5LakVvPnbxEMYVqMX9T5I/Qj3WH76T2gtI8oUp5LJOdk6mEB3
	 nzgAd+iV/uHpA==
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
Subject: [PATCH 08/10] rust: miscdevice: allow drivers to specify a parent device
Date: Wed, 16 Dec 2026 02:37:06 +0100
Message-ID: <20261216013713.2909410-9-dakr@kernel.org>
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

Allow drivers to specify a parent device via MiscDeviceOptions and tie
the lifetime of the registration to the driver's binding to the parent
bus device.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/miscdevice.rs        | 81 ++++++++++++++++++++------------
 samples/rust/rust_misc_device.rs | 13 +++--
 2 files changed, 60 insertions(+), 34 deletions(-)

diff --git a/rust/kernel/miscdevice.rs b/rust/kernel/miscdevice.rs
index b4ac0724e87b..9020de2d37a4 100644
--- a/rust/kernel/miscdevice.rs
+++ b/rust/kernel/miscdevice.rs
@@ -11,7 +11,10 @@
 use crate::{
     bindings,
     container_of,
-    device::Device,
+    device::{
+        Bound,
+        Device, //
+    },
     error::to_result,
     fs::{
         File,
@@ -36,29 +39,46 @@
 
 /// Options for creating a misc device.
 #[derive(Copy, Clone)]
-pub struct MiscDeviceOptions {
+pub struct MiscDeviceOptions<'a> {
     /// The name of the miscdevice.
     name: &'static CStr,
+    /// The parent device, if any.
+    parent: Option<&'a Device<Bound>>,
 }
 
-impl MiscDeviceOptions {
-    /// Create options for a misc device with the given name.
+impl<'a> MiscDeviceOptions<'a> {
+    /// Create options for a misc device without a parent.
     pub const fn new(name: &'static CStr) -> Self {
-        Self { name }
+        Self { name, parent: None }
+    }
+
+    /// Create options for a misc device with the given parent.
+    pub fn new_with_parent(name: &'static CStr, parent: &'a Device<Bound>) -> Self {
+        Self {
+            name,
+            parent: Some(parent),
+        }
     }
 
     /// Create a raw `struct miscdev` ready for registration.
-    pub const fn into_raw<T: MiscDevice>(self) -> bindings::miscdevice {
+    ///
+    /// This does not take a reference to the parent device.
+    pub fn into_raw<T: MiscDevice>(self) -> bindings::miscdevice {
         let mut result: bindings::miscdevice = pin_init::zeroed();
         result.minor = bindings::MISC_DYNAMIC_MINOR as ffi::c_int;
-        result.name = crate::str::as_char_ptr_in_const_context(self.name);
+        result.name = self.name.as_char_ptr();
         result.ops = MiscdeviceVTable::<T>::build();
+        if let Some(parent) = self.parent {
+            result.parent = parent.as_raw();
+        }
         result
     }
 }
 
 /// A registration of a miscdevice.
 ///
+/// If the misc device has a parent, `'a` ties the registration to the parent's driver binding.
+///
 /// # Invariants
 ///
 /// - `inner` contains a `struct miscdevice` that is registered using
@@ -70,37 +90,36 @@ pub const fn into_raw<T: MiscDevice>(self) -> bindings::miscdevice {
 ///   [`MiscDeviceOptions::into_raw`].
 #[repr(C)]
 #[pin_data(PinnedDrop)]
-pub struct MiscDeviceRegistration<T> {
+pub struct MiscDeviceRegistration<'a, T> {
     #[pin]
     inner: Opaque<bindings::miscdevice>,
     #[pin]
     #[borrowed]
     data: T,
+    _parent: PhantomData<&'a Device<Bound>>,
 }
 
 // SAFETY: It is allowed to call `misc_deregister` on a different thread from where you called
 // `misc_register`, and `T` is `Send`.
-unsafe impl<T: Send> Send for MiscDeviceRegistration<T> {}
+unsafe impl<T: Send> Send for MiscDeviceRegistration<'_, T> {}
 // SAFETY: All `&self` methods on this type are written to ensure that it is safe to call them in
 // parallel, and `T` is `Sync`.
-unsafe impl<T: Sync> Sync for MiscDeviceRegistration<T> {}
+unsafe impl<T: Sync> Sync for MiscDeviceRegistration<'_, T> {}
 
-impl<T: MiscDevice> MiscDeviceRegistration<T> {
+impl<'a, T: MiscDevice> MiscDeviceRegistration<'a, T> {
     /// Register a misc device.
     ///
     /// # Safety
     ///
     /// The caller must not `mem::forget()` the returned [`MiscDeviceRegistration`] or otherwise
     /// prevent its [`Drop`] implementation from running.
-    pub unsafe fn register<'a>(
-        opts: MiscDeviceOptions,
-        data: impl PinInit<T, Error> + 'a,
-    ) -> impl PinInit<Self, Error> + 'a
-    where
-        T: 'a,
-    {
+    pub unsafe fn register(
+        opts: MiscDeviceOptions<'a>,
+        data: impl PinInit<T, Error>,
+    ) -> impl PinInit<Self, Error> {
         try_pin_init!(Self {
             data <- data,
+            _parent: PhantomData,
             inner <- Opaque::try_ffi_init(move |slot: *mut bindings::miscdevice| {
                 // SAFETY: The initializer can write to the provided `slot`.
                 unsafe { slot.write(opts.into_raw::<T>()) };
@@ -108,6 +127,7 @@ pub unsafe fn register<'a>(
                 // SAFETY: We just wrote the misc device options to the slot. The miscdevice will
                 // get unregistered before `slot` is deallocated because the memory is pinned and
                 // the caller guarantees that the destructor of this type will run.
+                // `_parent` ensures that any parent stays bound until deregistration.
                 //
                 // The `data` field is already initialized and `T: Sync` permits shared access
                 // from callbacks. `misc_deregister` in `PinnedDrop::drop` ensures all callbacks
@@ -127,7 +147,7 @@ pub unsafe fn register<'a>(
     /// `reg_desc` must be the registration descriptor passed to a `misc_ops` callback for
     /// `T`. The borrow must end when the callback returns, except that `open` may let the
     /// file data borrow the registration until the corresponding `close` returns.
-    unsafe fn from_raw<'a>(reg_desc: *mut bindings::miscdevice) -> &'a Self {
+    unsafe fn from_raw(reg_desc: *mut bindings::miscdevice) -> &'a Self {
         let ptr = Opaque::cast_from(reg_desc);
         // SAFETY: `reg_desc` points to the pinned `inner` field of `Self`. The misc core
         // finishes all callbacks before `data` is dropped and `T: Sync` permits shared access.
@@ -147,7 +167,7 @@ pub fn device(&self) -> &Device {
     }
 }
 
-impl<T> Deref for MiscDeviceRegistration<T> {
+impl<T> Deref for MiscDeviceRegistration<'_, T> {
     type Target = T;
     #[inline]
     fn deref(&self) -> &T {
@@ -156,7 +176,7 @@ fn deref(&self) -> &T {
 }
 
 #[pinned_drop]
-impl<T> PinnedDrop for MiscDeviceRegistration<T> {
+impl<T> PinnedDrop for MiscDeviceRegistration<'_, T> {
     fn drop(self: Pin<&mut Self>) {
         // SAFETY: We know that the device is registered by the type invariants.
         unsafe { bindings::misc_deregister(self.inner.get()) };
@@ -185,11 +205,14 @@ pub trait MiscDevice: Sized + Sync {
     /// Called when the misc device is opened.
     ///
     /// The returned pointer will be stored as the private data for the file.
-    fn open<'a>(_misc: &'a MiscDeviceRegistration<Self>, _file: &File) -> Result<Self::File<'a>>;
+    fn open<'a>(
+        _misc: &'a MiscDeviceRegistration<'_, Self>,
+        _file: &File,
+    ) -> Result<Self::File<'a>>;
 
     /// Called once per successful [`Self::open`] on final file release or device deregistration,
     /// whichever happens first. The underlying [`File`] may already have been released.
-    fn close<'a>(_misc: &MiscDeviceRegistration<Self>, data: Self::File<'a>)
+    fn close<'a>(_misc: &MiscDeviceRegistration<'_, Self>, data: Self::File<'a>)
     where
         Self: 'a,
     {
@@ -206,7 +229,7 @@ fn close<'a>(_misc: &MiscDeviceRegistration<Self>, data: Self::File<'a>)
     /// `vma`.
     #[optional]
     fn mmap<'a>(
-        _misc: &MiscDeviceRegistration<Self>,
+        _misc: &MiscDeviceRegistration<'_, Self>,
         _data: <Self::File<'a> as ForeignOwnable>::Borrowed<'_>,
         _file: &File,
         _vma: &VmaNew,
@@ -217,7 +240,7 @@ fn mmap<'a>(
     /// Read from this miscdevice.
     #[optional]
     fn read_iter<'a>(
-        _misc: &MiscDeviceRegistration<Self>,
+        _misc: &MiscDeviceRegistration<'_, Self>,
         _kiocb: Kiocb<'_, Self::File<'a>>,
         _iov: &mut IovIterDest<'_>,
     ) -> Result<usize>
@@ -227,7 +250,7 @@ fn read_iter<'a>(
     /// Write to this miscdevice.
     #[optional]
     fn write_iter<'a>(
-        _misc: &MiscDeviceRegistration<Self>,
+        _misc: &MiscDeviceRegistration<'_, Self>,
         _kiocb: Kiocb<'_, Self::File<'a>>,
         _iov: &mut IovIterSource<'_>,
     ) -> Result<usize>
@@ -241,7 +264,7 @@ fn write_iter<'a>(
     /// [`kernel::ioctl`]: mod@crate::ioctl
     #[optional]
     fn ioctl<'a>(
-        _misc: &MiscDeviceRegistration<Self>,
+        _misc: &MiscDeviceRegistration<'_, Self>,
         _data: <Self::File<'a> as ForeignOwnable>::Borrowed<'_>,
         _file: &File,
         _cmd: u32,
@@ -260,7 +283,7 @@ fn ioctl<'a>(
     #[cfg(CONFIG_COMPAT)]
     #[optional]
     fn compat_ioctl<'a>(
-        _misc: &MiscDeviceRegistration<Self>,
+        _misc: &MiscDeviceRegistration<'_, Self>,
         _data: <Self::File<'a> as ForeignOwnable>::Borrowed<'_>,
         _file: &File,
         _cmd: u32,
@@ -272,7 +295,7 @@ fn compat_ioctl<'a>(
     /// Show info for this fd.
     #[optional]
     fn show_fdinfo<'a>(
-        _misc: &MiscDeviceRegistration<Self>,
+        _misc: &MiscDeviceRegistration<'_, Self>,
         _data: <Self::File<'a> as ForeignOwnable>::Borrowed<'_>,
         _m: &SeqFile,
         _file: &File,
diff --git a/samples/rust/rust_misc_device.rs b/samples/rust/rust_misc_device.rs
index f77fe27252b3..2a999892bd20 100644
--- a/samples/rust/rust_misc_device.rs
+++ b/samples/rust/rust_misc_device.rs
@@ -144,7 +144,7 @@
 #[pin_data]
 struct RustMiscDeviceModule {
     #[pin]
-    _miscdev: MiscDeviceRegistration<RustMiscDevice>,
+    _miscdev: MiscDeviceRegistration<'static, RustMiscDevice>,
 }
 
 impl kernel::InPlaceModule for RustMiscDeviceModule {
@@ -184,7 +184,10 @@ struct RustMiscDeviceFile {
 impl MiscDevice for RustMiscDevice {
     type File<'a> = Pin<KBox<RustMiscDeviceFile>>;
 
-    fn open<'a>(misc: &'a MiscDeviceRegistration<Self>, _file: &File) -> Result<Self::File<'a>> {
+    fn open<'a>(
+        misc: &'a MiscDeviceRegistration<'_, Self>,
+        _file: &File,
+    ) -> Result<Self::File<'a>> {
         let dev = ARef::from(misc.device());
 
         dev_info!(dev, "Opening Rust Misc Device Sample\n");
@@ -204,7 +207,7 @@ fn open<'a>(misc: &'a MiscDeviceRegistration<Self>, _file: &File) -> Result<Self
     }
 
     fn read_iter<'a>(
-        _misc: &MiscDeviceRegistration<Self>,
+        _misc: &MiscDeviceRegistration<'_, Self>,
         mut kiocb: Kiocb<'_, Self::File<'a>>,
         iov: &mut IovIterDest<'_>,
     ) -> Result<usize>
@@ -222,7 +225,7 @@ fn read_iter<'a>(
     }
 
     fn write_iter<'a>(
-        _misc: &MiscDeviceRegistration<Self>,
+        _misc: &MiscDeviceRegistration<'_, Self>,
         mut kiocb: Kiocb<'_, Self::File<'a>>,
         iov: &mut IovIterSource<'_>,
     ) -> Result<usize>
@@ -245,7 +248,7 @@ fn write_iter<'a>(
     }
 
     fn ioctl<'a>(
-        _misc: &MiscDeviceRegistration<Self>,
+        _misc: &MiscDeviceRegistration<'_, Self>,
         me: Pin<&RustMiscDeviceFile>,
         _file: &File,
         cmd: u32,
-- 
2.56.1

