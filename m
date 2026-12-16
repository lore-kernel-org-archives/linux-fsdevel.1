Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385074;
	b=vLh8MTW5m1NDF7KvCYGU6dUZ7RS26HhstVabqVmFQKt6B4xlKFDigryGULqe/JzToFcj
	 FBNs1aVdYqV9rTxF3Jb1yqCZBjvjlETutpcTO5nJ0t8PDZ2uhVcz9iRufUcKdLDX0VoJ6
	 0/IPN6MthYI/nagZbkXganIqgfgXNT7CCZq57SVAWqvGjkUiQFtjPFHgqKeClgV0djFbM
	 B1RAixvKkbN/4Y872QGODEKVC4yjRJ2QH4T1ZAWfjYEV+paP7gVAIxEJl1d8TUnMRcx4A
	 dXqOfW/BfPGmKojty77yYlA/nd3IoiFi06SmuZ1OVr3L6VTAM9e8yhZ3e57GiBlv9PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dJ3arwBMEWCvfcbCZF4eOnUP3xKY9j+1u+ac5NJ6FIA=;
	b=SwWjdopcg07ptbgGT6iAnJEd1IU7+jyqzHxRnv9iJh0JOTEsjJ9SMJJNko+sSck3cfnE
	 En80rZtNX73SUiyUbptq52CJpfyUsN672kbK/jhLJwgv2/4vO09SsMponTB7xRwAy2FPz
	 OLYZcu7LLl/Hq+573tk6DB+t+2deuyM8KTmWjTvWyfBabAvKF6SFm8+gde5mNrDlpWKup
	 Jv5SwlQimJm0QXL1KFGfyYaM1cZj+yvzuOIAEoMSXHpD0gZNcxHfJ2kPChh5DMaptm7+Y
	 DnuDf/GkIS7IIVUIt0mLxiEbPqj3etmojf6rpsz3tLJ2KLKPkM+SsDLweyqJmRYY9Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7z2WrXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAED606A31D;
	Wed, 16 Dec 2026 01:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T7z2WrXT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A33F41F01562;
	Wed, 16 Dec 2026 01:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385073;
	bh=dJ3arwBMEWCvfcbCZF4eOnUP3xKY9j+1u+ac5NJ6FIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T7z2WrXTIADKOUxDMn7uafgsd3p9rxi0OTjm/hlXw4VAHVM+IYjTwRxrLfM+iehYd
	 f1XMsJ2Jf1lV3+n9ikU45JpLxPUOLGVWRQXSjs2ghrSswMXrqKArutg5FHGWzIbPh2
	 px4w039ygNtRZ8U7+IZiyZfKkZLO+sDr4I8vZZ86d4X2rODZmS6CWPiajazaEN/nhd
	 YDyoUH44zyKtprm4GS/wQl3Iml8snHfa06dxt/3e6KeIzIJRWE8dfP5TDr3FQWNVOO
	 53C/AFA+ysl3p3UazUAw1WgSuWCYsM5kbYG3ChNa7jQ9WpV2I7eCeAO0QskCQJd+Tb
	 x0GZTzxxC37JA==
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
Subject: [PATCH 05/10] rust: miscdevice: pass the registration to all callbacks
Date: Wed, 16 Dec 2026 02:37:03 +0100
Message-ID: <20261216013713.2909410-6-dakr@kernel.org>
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

Currently, only MiscDevice::open() receives a reference to the
MiscDeviceRegistration.

Since the misc core now synchronizes file operations with
misc_deregister(), we can pass the registration to all callbacks. This
allows drivers to access the data shared by all open files without
having to keep a separate reference per file.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/miscdevice.rs        | 137 ++++++++++++++++++++-----------
 samples/rust/rust_misc_device.rs |  22 ++++-
 2 files changed, 105 insertions(+), 54 deletions(-)

diff --git a/rust/kernel/miscdevice.rs b/rust/kernel/miscdevice.rs
index 3c179b8f9a2a..1554e760b278 100644
--- a/rust/kernel/miscdevice.rs
+++ b/rust/kernel/miscdevice.rs
@@ -58,8 +58,8 @@ pub const fn into_raw<T: MiscDevice>(self) -> bindings::miscdevice {
 ///
 /// - `inner` contains a `struct miscdevice` that is registered using
 ///   `misc_register()`.
-/// - This registration remains valid for the entire lifetime of the
-///   [`MiscDeviceRegistration`] instance.
+/// - The registration data and class device remain valid throughout all callbacks,
+///   including calls to [`MiscDevice::close`] during deregistration.
 /// - Deregistration occurs exactly once in [`Drop`] via `misc_deregister()`.
 /// - `inner` wraps a valid, pinned `miscdevice` created using
 ///   [`MiscDeviceOptions::into_raw`].
@@ -114,6 +114,19 @@ pub unsafe fn register<'a>(
         })
     }
 
+    /// Borrows the registration for the duration of a misc device callback.
+    ///
+    /// # Safety
+    ///
+    /// `reg_desc` must be the registration descriptor passed to a `misc_ops` callback for
+    /// `T`, and `'a` must not outlive that callback.
+    unsafe fn from_raw<'a>(reg_desc: *mut bindings::miscdevice) -> &'a Self {
+        let ptr = Opaque::cast_from(reg_desc);
+        // SAFETY: `reg_desc` points to the pinned `inner` field of `Self`. The misc core
+        // finishes all callbacks before `data` is dropped and `T: Sync` permits shared access.
+        unsafe { &*container_of!(ptr, Self, inner) }
+    }
+
     /// Returns a raw pointer to the misc device.
     pub fn as_raw(&self) -> *mut bindings::miscdevice {
         self.inner.get()
@@ -121,11 +134,8 @@ pub fn as_raw(&self) -> *mut bindings::miscdevice {
 
     /// Access the `this_device` field.
     pub fn device(&self) -> &Device {
-        // SAFETY: This can only be called after a successful register(), which always
-        // initialises `this_device` with a valid device. Furthermore, the signature of this
-        // function tells the borrow-checker that the `&Device` reference must not outlive the
-        // `&MiscDeviceRegistration<T>` used to obtain it, so the last use of the reference must be
-        // before the underlying `struct miscdevice` is destroyed.
+        // SAFETY: The misc core initializes `this_device` before publishing the registration
+        // and drops its reference only after all callbacks, including `close`, have returned.
         unsafe { Device::from_raw((*self.as_raw()).this_device) }
     }
 }
@@ -147,6 +157,9 @@ fn drop(self: Pin<&mut Self>) {
 }
 
 /// Trait implemented by the data stored in a [`MiscDeviceRegistration`].
+///
+/// Each callback can access the data shared by all open files by dereferencing the
+/// registration, and the class device via [`MiscDeviceRegistration::device`].
 #[vtable]
 pub trait MiscDevice: Sized + Sync {
     /// The type of the data stored in each file for this miscdevice.
@@ -159,12 +172,12 @@ pub trait MiscDevice: Sized + Sync {
     /// Called when the misc device is opened.
     ///
     /// The returned pointer will be stored as the private data for the file.
-    fn open(_file: &File, _misc: &MiscDeviceRegistration<Self>) -> Result<Self::File>;
+    fn open(_misc: &MiscDeviceRegistration<Self>, _file: &File) -> Result<Self::File>;
 
     /// Called once per successful [`Self::open`] on final file release or device deregistration,
     /// whichever happens first. The underlying [`File`] may already have been released.
-    fn close(device: Self::File) {
-        drop(device);
+    fn close(_misc: &MiscDeviceRegistration<Self>, data: Self::File) {
+        drop(data);
     }
 
     /// Handle for mmap.
@@ -177,18 +190,27 @@ fn close(device: Self::File) {
     /// `vma`.
     #[optional]
     fn mmap(
-        _device: <Self::File as ForeignOwnable>::Borrowed<'_>,
+        _misc: &MiscDeviceRegistration<Self>,
+        _data: <Self::File as ForeignOwnable>::Borrowed<'_>,
         _file: &File,
         _vma: &VmaNew,
     ) -> Result;
 
     /// Read from this miscdevice.
     #[optional]
-    fn read_iter(_kiocb: Kiocb<'_, Self::File>, _iov: &mut IovIterDest<'_>) -> Result<usize>;
+    fn read_iter(
+        _misc: &MiscDeviceRegistration<Self>,
+        _kiocb: Kiocb<'_, Self::File>,
+        _iov: &mut IovIterDest<'_>,
+    ) -> Result<usize>;
 
     /// Write to this miscdevice.
     #[optional]
-    fn write_iter(_kiocb: Kiocb<'_, Self::File>, _iov: &mut IovIterSource<'_>) -> Result<usize>;
+    fn write_iter(
+        _misc: &MiscDeviceRegistration<Self>,
+        _kiocb: Kiocb<'_, Self::File>,
+        _iov: &mut IovIterSource<'_>,
+    ) -> Result<usize>;
 
     /// Handler for ioctls.
     ///
@@ -197,7 +219,8 @@ fn mmap(
     /// [`kernel::ioctl`]: mod@crate::ioctl
     #[optional]
     fn ioctl(
-        _device: <Self::File as ForeignOwnable>::Borrowed<'_>,
+        _misc: &MiscDeviceRegistration<Self>,
+        _data: <Self::File as ForeignOwnable>::Borrowed<'_>,
         _file: &File,
         _cmd: u32,
         _arg: usize,
@@ -213,7 +236,8 @@ fn ioctl(
     #[cfg(CONFIG_COMPAT)]
     #[optional]
     fn compat_ioctl(
-        _device: <Self::File as ForeignOwnable>::Borrowed<'_>,
+        _misc: &MiscDeviceRegistration<Self>,
+        _data: <Self::File as ForeignOwnable>::Borrowed<'_>,
         _file: &File,
         _cmd: u32,
         _arg: usize,
@@ -222,7 +246,8 @@ fn compat_ioctl(
     /// Show info for this fd.
     #[optional]
     fn show_fdinfo(
-        _device: <Self::File as ForeignOwnable>::Borrowed<'_>,
+        _misc: &MiscDeviceRegistration<Self>,
+        _data: <Self::File as ForeignOwnable>::Borrowed<'_>,
         _m: &SeqFile,
         _file: &File,
     );
@@ -248,17 +273,15 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
             return ret;
         }
 
-        let misc_ptr = Opaque::cast_from(reg_desc);
-        // SAFETY: `reg_desc` is the `inner` field of a `MiscDeviceRegistration<T>`.
-        // `misc_deregister` waits for this callback and `T: Sync` permits shared access.
-        let misc = unsafe { &*container_of!(misc_ptr, MiscDeviceRegistration<T>, inner) };
+        // SAFETY: The misc core keeps the registration alive for this callback.
+        let misc = unsafe { MiscDeviceRegistration::from_raw(reg_desc) };
 
         // SAFETY:
         // * This underlying file is valid for (much longer than) the duration of `T::open`.
         // * There is no active fdget_pos region on the file on this thread.
         let file = unsafe { File::from_raw_file(raw_file) };
 
-        let ptr = match T::open(file, misc) {
+        let ptr = match T::open(misc, file) {
             Ok(ptr) => ptr,
             Err(err) => return err.to_errno(),
         };
@@ -271,28 +294,32 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
 
     /// # Safety
     ///
-    /// `mfile` must be a file successfully opened by `Self::open` and being closed by the
-    /// misc core.
+    /// `mfile` must be a file successfully opened by `Self::open` for `reg_desc` and being
+    /// closed by the misc core.
     unsafe extern "C" fn close(
-        _reg_desc: *mut bindings::miscdevice,
+        reg_desc: *mut bindings::miscdevice,
         mfile: *mut bindings::misc_file,
     ) {
+        // SAFETY: The registration remains valid even when `misc_deregister` calls `close`.
+        let misc = unsafe { MiscDeviceRegistration::from_raw(reg_desc) };
         // SAFETY: The misc core calls `close` exactly once after all other callbacks for this
         // file have completed. We can reclaim the file data stored by `open`.
         let data = unsafe { T::File::from_foreign((*mfile).driver_priv) };
-        T::close(data);
+        T::close(misc, data);
     }
 
     /// # Safety
     ///
-    /// `kiocb` must be a valid request for `mfile` opened by `Self::open`, with exclusive
-    /// access to `ki_pos`. `iter` must be a valid `struct iov_iter` for writing.
+    /// `kiocb` must be a valid request for `mfile` opened by `Self::open` for `reg_desc`,
+    /// with exclusive access to `ki_pos`. `iter` must be a valid `struct iov_iter` for writing.
     unsafe extern "C" fn read_iter(
-        _reg_desc: *mut bindings::miscdevice,
+        reg_desc: *mut bindings::miscdevice,
         mfile: *mut bindings::misc_file,
         kiocb: *mut bindings::kiocb,
         iter: *mut bindings::iov_iter,
     ) -> isize {
+        // SAFETY: The misc core keeps the registration alive for this callback.
+        let misc = unsafe { MiscDeviceRegistration::from_raw(reg_desc) };
         // SAFETY: The request refers to a valid open file.
         let data = unsafe { (*mfile).driver_priv };
         // SAFETY: The caller provides a valid request with exclusive access to `ki_pos`.
@@ -301,7 +328,7 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
         // SAFETY: This is a valid `struct iov_iter` for writing.
         let iov = unsafe { IovIterDest::from_raw(iter) };
 
-        match T::read_iter(kiocb, iov) {
+        match T::read_iter(misc, kiocb, iov) {
             Ok(res) => res as isize,
             Err(err) => err.to_errno() as isize,
         }
@@ -309,14 +336,16 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
 
     /// # Safety
     ///
-    /// `kiocb` must be a valid request for `mfile` opened by `Self::open`, with exclusive
-    /// access to `ki_pos`. `iter` must be a valid `struct iov_iter` for reading.
+    /// `kiocb` must be a valid request for `mfile` opened by `Self::open` for `reg_desc`,
+    /// with exclusive access to `ki_pos`. `iter` must be a valid `struct iov_iter` for reading.
     unsafe extern "C" fn write_iter(
-        _reg_desc: *mut bindings::miscdevice,
+        reg_desc: *mut bindings::miscdevice,
         mfile: *mut bindings::misc_file,
         kiocb: *mut bindings::kiocb,
         iter: *mut bindings::iov_iter,
     ) -> isize {
+        // SAFETY: The misc core keeps the registration alive for this callback.
+        let misc = unsafe { MiscDeviceRegistration::from_raw(reg_desc) };
         // SAFETY: The request refers to a valid open file.
         let data = unsafe { (*mfile).driver_priv };
         // SAFETY: The caller provides a valid request with exclusive access to `ki_pos`.
@@ -325,7 +354,7 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
         // SAFETY: This is a valid `struct iov_iter` for reading.
         let iov = unsafe { IovIterSource::from_raw(iter) };
 
-        match T::write_iter(kiocb, iov) {
+        match T::write_iter(misc, kiocb, iov) {
             Ok(res) => res as isize,
             Err(err) => err.to_errno() as isize,
         }
@@ -350,19 +379,21 @@ unsafe fn borrow_file<'a>(
 
     /// # Safety
     ///
-    /// `mfile` must be a file opened by `Self::open` and `vma` must be a VMA being initialized
-    /// for that file.
+    /// `mfile` must be a file opened by `Self::open` for `reg_desc` and `vma` must be a VMA
+    /// being initialized for that file.
     unsafe extern "C" fn mmap(
-        _reg_desc: *mut bindings::miscdevice,
+        reg_desc: *mut bindings::miscdevice,
         mfile: *mut bindings::misc_file,
         vma: *mut bindings::vm_area_struct,
     ) -> c_int {
+        // SAFETY: The misc core keeps the registration alive for this callback.
+        let misc = unsafe { MiscDeviceRegistration::from_raw(reg_desc) };
         // SAFETY: `mmap` runs between `open` and `close` and does not use `fdget_pos`.
-        let (device, file) = unsafe { Self::borrow_file(mfile) };
+        let (data, file) = unsafe { Self::borrow_file(mfile) };
         // SAFETY: The caller provides a vma that is undergoing initial VMA setup.
         let area = unsafe { VmaNew::from_raw(vma) };
 
-        match T::mmap(device, file, area) {
+        match T::mmap(misc, data, file, area) {
             Ok(()) => 0,
             Err(err) => err.to_errno(),
         }
@@ -370,17 +401,19 @@ unsafe fn borrow_file<'a>(
 
     /// # Safety
     ///
-    /// `mfile` must be a valid file opened by `Self::open`.
+    /// `mfile` must be a valid file opened by `Self::open` for `reg_desc`.
     unsafe extern "C" fn ioctl(
-        _reg_desc: *mut bindings::miscdevice,
+        reg_desc: *mut bindings::miscdevice,
         mfile: *mut bindings::misc_file,
         cmd: c_uint,
         arg: c_ulong,
     ) -> c_long {
+        // SAFETY: The misc core keeps the registration alive for this callback.
+        let misc = unsafe { MiscDeviceRegistration::from_raw(reg_desc) };
         // SAFETY: `ioctl` runs between `open` and `close` and does not use `fdget_pos`.
-        let (device, file) = unsafe { Self::borrow_file(mfile) };
+        let (data, file) = unsafe { Self::borrow_file(mfile) };
 
-        match T::ioctl(device, file, cmd, arg) {
+        match T::ioctl(misc, data, file, cmd, arg) {
             Ok(ret) => ret as c_long,
             Err(err) => err.to_errno() as c_long,
         }
@@ -388,18 +421,20 @@ unsafe fn borrow_file<'a>(
 
     /// # Safety
     ///
-    /// `mfile` must be a valid file opened by `Self::open`.
+    /// `mfile` must be a valid file opened by `Self::open` for `reg_desc`.
     #[cfg(CONFIG_COMPAT)]
     unsafe extern "C" fn compat_ioctl(
-        _reg_desc: *mut bindings::miscdevice,
+        reg_desc: *mut bindings::miscdevice,
         mfile: *mut bindings::misc_file,
         cmd: c_uint,
         arg: c_ulong,
     ) -> c_long {
+        // SAFETY: The misc core keeps the registration alive for this callback.
+        let misc = unsafe { MiscDeviceRegistration::from_raw(reg_desc) };
         // SAFETY: `compat_ioctl` runs between `open` and `close` and does not use `fdget_pos`.
-        let (device, file) = unsafe { Self::borrow_file(mfile) };
+        let (data, file) = unsafe { Self::borrow_file(mfile) };
 
-        match T::compat_ioctl(device, file, cmd, arg) {
+        match T::compat_ioctl(misc, data, file, cmd, arg) {
             Ok(ret) => ret as c_long,
             Err(err) => err.to_errno() as c_long,
         }
@@ -407,20 +442,22 @@ unsafe fn borrow_file<'a>(
 
     /// # Safety
     ///
-    /// - `mfile` must be a valid file opened by `Self::open`.
+    /// - `mfile` must be a valid file opened by `Self::open` for `reg_desc`.
     /// - `seq_file` must be a valid `struct seq_file` that we can write to.
     unsafe extern "C" fn show_fdinfo(
-        _reg_desc: *mut bindings::miscdevice,
+        reg_desc: *mut bindings::miscdevice,
         mfile: *mut bindings::misc_file,
         seq_file: *mut bindings::seq_file,
     ) {
+        // SAFETY: The misc core keeps the registration alive for this callback.
+        let misc = unsafe { MiscDeviceRegistration::from_raw(reg_desc) };
         // SAFETY: `show_fdinfo` runs between `open` and `close` and does not use `fdget_pos`.
-        let (device, file) = unsafe { Self::borrow_file(mfile) };
+        let (data, file) = unsafe { Self::borrow_file(mfile) };
         // SAFETY: The caller ensures that the pointer is valid and exclusive for the duration in
         // which this method is called.
         let m = unsafe { SeqFile::from_raw(seq_file) };
 
-        T::show_fdinfo(device, m, file);
+        T::show_fdinfo(misc, data, m, file);
     }
 
     const VTABLE: bindings::misc_ops = bindings::misc_ops {
diff --git a/samples/rust/rust_misc_device.rs b/samples/rust/rust_misc_device.rs
index f5b2b00b933a..c514daee188f 100644
--- a/samples/rust/rust_misc_device.rs
+++ b/samples/rust/rust_misc_device.rs
@@ -186,7 +186,7 @@ struct RustMiscDeviceFile {
 impl MiscDevice for RustMiscDevice {
     type File = Pin<KBox<RustMiscDeviceFile>>;
 
-    fn open(_file: &File, misc: &MiscDeviceRegistration<Self>) -> Result<Self::File> {
+    fn open(misc: &MiscDeviceRegistration<Self>, _file: &File) -> Result<Self::File> {
         let dev = ARef::from(misc.device());
 
         dev_info!(dev, "Opening Rust Misc Device Sample\n");
@@ -205,7 +205,11 @@ fn open(_file: &File, misc: &MiscDeviceRegistration<Self>) -> Result<Self::File>
         )
     }
 
-    fn read_iter(mut kiocb: Kiocb<'_, Self::File>, iov: &mut IovIterDest<'_>) -> Result<usize> {
+    fn read_iter(
+        _misc: &MiscDeviceRegistration<Self>,
+        mut kiocb: Kiocb<'_, Self::File>,
+        iov: &mut IovIterDest<'_>,
+    ) -> Result<usize> {
         let me = kiocb.file();
         dev_info!(me.dev, "Reading from Rust Misc Device Sample\n");
 
@@ -216,7 +220,11 @@ fn read_iter(mut kiocb: Kiocb<'_, Self::File>, iov: &mut IovIterDest<'_>) -> Res
         Ok(read)
     }
 
-    fn write_iter(mut kiocb: Kiocb<'_, Self::File>, iov: &mut IovIterSource<'_>) -> Result<usize> {
+    fn write_iter(
+        _misc: &MiscDeviceRegistration<Self>,
+        mut kiocb: Kiocb<'_, Self::File>,
+        iov: &mut IovIterSource<'_>,
+    ) -> Result<usize> {
         let me = kiocb.file();
         dev_info!(me.dev, "Writing to Rust Misc Device Sample\n");
 
@@ -232,7 +240,13 @@ fn write_iter(mut kiocb: Kiocb<'_, Self::File>, iov: &mut IovIterSource<'_>) ->
         Ok(len)
     }
 
-    fn ioctl(me: Pin<&RustMiscDeviceFile>, _file: &File, cmd: u32, arg: usize) -> Result<isize> {
+    fn ioctl(
+        _misc: &MiscDeviceRegistration<Self>,
+        me: Pin<&RustMiscDeviceFile>,
+        _file: &File,
+        cmd: u32,
+        arg: usize,
+    ) -> Result<isize> {
         dev_info!(me.dev, "IOCTLing Rust Misc Device Sample\n");
 
         // Treat the ioctl argument as a user pointer.
-- 
2.56.1

