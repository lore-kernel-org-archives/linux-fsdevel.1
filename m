Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385068;
	b=uyuTaqnsTAfza8AOV2AhGBWybIey3J/zZIiCL8B6tWWRAfMupX7Q/1LkycG602HxWz10
	 DUIWIACPyaNWo6Y7mBK2sND0DkX5Gw8WODUvLpJwegj3AwfYpzGYvSstCGeaxC5ZV4V3h
	 Y5gEHMy54ym9/GffAe9E6OxSnNZU8APnZ2K0DD8TTuxyPnVcVMvHh0331CMYYgshz1Y5y
	 liRrU9ohLglTZj71jCjH7QMUSdDmDMY1ZaXqaFkvWtwueGOKMtC8AZj4UFBRbwwN0Zt7W
	 OmCpYKyTFREKEtP0WYocOo4LQ/mkhWumWqmNZCIcSfgAsw2uBKoybDg71Qb/qGwif7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1Ze1YbJMfg6FkWYv9D4540mPOf/Ex4cGyksjRh6FQuE=;
	b=sxdJzXk2pl6ik6TRGAx1WBMBAi3yGKMY2sb/17UwhYetL+sz/KLoLgR5GuJOqNyeB767
	 xtzkru+NGcUuQs2lYGihpwmqYS8r30GiCHyZ3qtH7HXMU96prkRuxWUVFbla1sPSscTjS
	 qzfC9ePUDHsj72/9CwrbKVYE1Jn9IpTe4bodDwcWystwSR7dE50tln3JilWg9UOwVx4bS
	 hlOJ2EQgZVYY6Dpbo4p+yHZWEynC9bn6iBXMrmg+rcgqWjIActdS/RtjJe9vD2oF8AfhH
	 a3oyWzcfBkfPDonyahWBYk3cNscYqA84a5S/+AHD+YVVAptj8O1r6YntRcMPUH9T7gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDQE7KZN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849E1606A322;
	Wed, 16 Dec 2026 01:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDQE7KZN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2666D1F01566;
	Wed, 16 Dec 2026 01:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385068;
	bh=1Ze1YbJMfg6FkWYv9D4540mPOf/Ex4cGyksjRh6FQuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gDQE7KZNXzIlB+A2iddgpamepdwOlSF6UYhedoQtqX4T/DrFvrCk/RuXgE0jNtBzR
	 PhwHhaErf1rzaNytxW4Ddn/gG6m6rx8ShyJ4WZf+zqKpme39GyMcyuZj88wDtFsxYT
	 Bv4mxsUbDlUOdX67ipbpTmq14CI/9LZe7tbgTQlI+3liCGd4EPqSdm3mbMuZ+sQhgZ
	 MNNm4b6bALMqeFJDtNe2KBK3ZpAo6ISe3+fxlxQseHyhsObMPT7vNbma9Ekzkm7TPx
	 AiRV4gLMblo1d0Qed/gl419E+04vgG3qolekeW8HSOkiB+XK2rJ0yUSsPx3pVlkSqv
	 iqgFZf/9QdtNQ==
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
Subject: [PATCH 04/10] rust: miscdevice: convert to struct misc_ops
Date: Wed, 16 Dec 2026 02:37:02 +0100
Message-ID: <20261216013713.2909410-5-dakr@kernel.org>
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

Currently, drivers can still receive file operations callbacks for open
files after the corresponding MiscDeviceRegistration has been dropped.

Use struct misc_ops to synchronize these callbacks with
misc_deregister(). This also allows the driver module to be unloaded
while userspace still holds open files.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 rust/kernel/miscdevice.rs | 205 ++++++++++++++++++--------------------
 1 file changed, 99 insertions(+), 106 deletions(-)

diff --git a/rust/kernel/miscdevice.rs b/rust/kernel/miscdevice.rs
index 2ce94c04ddff..3c179b8f9a2a 100644
--- a/rust/kernel/miscdevice.rs
+++ b/rust/kernel/miscdevice.rs
@@ -22,7 +22,6 @@
         IovIterSource, //
     },
     mm::virt::VmaNew,
-    module::this_module,
     prelude::*,
     seq_file::SeqFile,
     types::{
@@ -48,7 +47,7 @@ pub const fn into_raw<T: MiscDevice>(self) -> bindings::miscdevice {
         let mut result: bindings::miscdevice = pin_init::zeroed();
         result.minor = bindings::MISC_DYNAMIC_MINOR as ffi::c_int;
         result.name = crate::str::as_char_ptr_in_const_context(self.name);
-        result.fops = MiscdeviceVTable::<T>::build();
+        result.ops = MiscdeviceVTable::<T>::build();
         result
     }
 }
@@ -104,11 +103,9 @@ pub unsafe fn register<'a>(
                 // get unregistered before `slot` is deallocated because the memory is pinned and
                 // the caller guarantees that the destructor of this type will run.
                 //
-                // The `data` field is already initialized and is only dropped after
-                // `misc_deregister` in `PinnedDrop::drop`. Since `T: Sync` and the caller
-                // guarantees that `Drop` will run before `T` becomes invalid, it is sound for the
-                // `open` callback to access `&MiscDeviceRegistration<T>` until `misc_deregister`
-                // returns.
+                // The `data` field is already initialized and `T: Sync` permits shared access
+                // from callbacks. `misc_deregister` in `PinnedDrop::drop` ensures all callbacks
+                // have finished before `data` is dropped.
                 //
                 // INVARIANT: If this returns `Ok(())`, then the `slot` will contain a registered
                 // misc device.
@@ -164,8 +161,9 @@ pub trait MiscDevice: Sized + Sync {
     /// The returned pointer will be stored as the private data for the file.
     fn open(_file: &File, _misc: &MiscDeviceRegistration<Self>) -> Result<Self::File>;
 
-    /// Called when the misc device is released.
-    fn release(device: Self::File, _file: &File) {
+    /// Called once per successful [`Self::open`] on final file release or device deregistration,
+    /// whichever happens first. The underlying [`File`] may already have been released.
+    fn close(device: Self::File) {
         drop(device);
     }
 
@@ -209,9 +207,9 @@ fn ioctl(
     ///
     /// Used for 32-bit userspace on 64-bit platforms.
     ///
-    /// This method is optional and only needs to be provided if the ioctl relies on structures
-    /// that have different layout on 32-bit and 64-bit userspace. If no implementation is
-    /// provided, then `compat_ptr_ioctl` will be used instead.
+    /// By default, `misc_compat_ptr_ioctl` forwards commands to [`Self::ioctl`]. This is
+    /// suitable when command numbers match and each command either ignores its argument
+    /// or takes a pointer to data with the same layout in both ABIs.
     #[cfg(CONFIG_COMPAT)]
     #[optional]
     fn compat_ioctl(
@@ -230,29 +228,29 @@ fn show_fdinfo(
     );
 }
 
-/// A vtable for the file operations of a Rust miscdevice.
+/// The `struct misc_ops` callbacks for a Rust miscdevice.
 struct MiscdeviceVTable<T: MiscDevice>(PhantomData<T>);
 
 impl<T: MiscDevice> MiscdeviceVTable<T> {
     /// # Safety
     ///
-    /// `file` and `inode` must be the file and inode for a file that is undergoing initialization.
-    /// The file must be associated with a `MiscDeviceRegistration<T>`.
-    unsafe extern "C" fn open(inode: *mut bindings::inode, raw_file: *mut bindings::file) -> c_int {
-        // SAFETY: The pointers are valid and for a file being opened.
-        let ret = unsafe { bindings::generic_file_open(inode, raw_file) };
+    /// `reg_desc` must be the descriptor of a `MiscDeviceRegistration<T>` and `mfile` must
+    /// be the `struct misc_file` being opened for that registration.
+    unsafe extern "C" fn open(
+        reg_desc: *mut bindings::miscdevice,
+        mfile: *mut bindings::misc_file,
+    ) -> c_int {
+        // SAFETY: The misc core provides the file being opened and its inode.
+        let raw_file = unsafe { (*mfile).file };
+        // SAFETY: Both the file and its inode are valid for the duration of this call.
+        let ret = unsafe { bindings::generic_file_open((*raw_file).f_inode, raw_file) };
         if ret != 0 {
             return ret;
         }
 
-        // SAFETY: The open call of a file can access the private data.
-        let misc_ptr = Opaque::cast_from(unsafe { (*raw_file).private_data }.cast());
-
-        // SAFETY: This is a miscdevice, so `misc_open()` set the private data to a pointer to the
-        // associated `struct miscdevice` (which is the `inner` field of a valid
-        // `MiscDeviceRegistration<T>`) before calling into this method. Furthermore, `misc_open()`
-        // ensures that the miscdevice can't be unregistered and freed during this call to
-        // `fops_open`, and `T: Sync` allows sharing `&MiscDeviceRegistration<T>` across threads.
+        let misc_ptr = Opaque::cast_from(reg_desc);
+        // SAFETY: `reg_desc` is the `inner` field of a `MiscDeviceRegistration<T>`.
+        // `misc_deregister` waits for this callback and `T: Sync` permits shared access.
         let misc = unsafe { &*container_of!(misc_ptr, MiscDeviceRegistration<T>, inner) };
 
         // SAFETY:
@@ -265,47 +263,40 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
             Err(err) => return err.to_errno(),
         };
 
-        // This overwrites the private data with the value specified by the user, changing the type
-        // of this file's private data. All future accesses to the private data is performed by
-        // other fops_* methods in this file, which all correctly cast the private data to the new
-        // type.
-        //
-        // SAFETY: The open call of a file can access the private data.
-        unsafe { (*raw_file).private_data = ptr.into_foreign() };
+        // SAFETY: We have exclusive access to `driver_priv` until `open` returns.
+        unsafe { (*mfile).driver_priv = ptr.into_foreign() };
 
         0
     }
 
     /// # Safety
     ///
-    /// `file` and `inode` must be the file and inode for a file that is being released. The file
-    /// must be associated with a `MiscDeviceRegistration<T>`.
-    unsafe extern "C" fn release(_inode: *mut bindings::inode, file: *mut bindings::file) -> c_int {
-        // SAFETY: The release call of a file owns the private data.
-        let private = unsafe { (*file).private_data };
-        // SAFETY: The release call of a file owns the private data.
-        let ptr = unsafe { <T::File as ForeignOwnable>::from_foreign(private) };
-
-        // SAFETY:
-        // * The file is valid for the duration of this call.
-        // * There is no active fdget_pos region on the file on this thread.
-        T::release(ptr, unsafe { File::from_raw_file(file) });
-
-        0
+    /// `mfile` must be a file successfully opened by `Self::open` and being closed by the
+    /// misc core.
+    unsafe extern "C" fn close(
+        _reg_desc: *mut bindings::miscdevice,
+        mfile: *mut bindings::misc_file,
+    ) {
+        // SAFETY: The misc core calls `close` exactly once after all other callbacks for this
+        // file have completed. We can reclaim the file data stored by `open`.
+        let data = unsafe { T::File::from_foreign((*mfile).driver_priv) };
+        T::close(data);
     }
 
     /// # Safety
     ///
-    /// `kiocb` must be a valid request for a file opened by `Self::open`, with exclusive
+    /// `kiocb` must be a valid request for `mfile` opened by `Self::open`, with exclusive
     /// access to `ki_pos`. `iter` must be a valid `struct iov_iter` for writing.
     unsafe extern "C" fn read_iter(
+        _reg_desc: *mut bindings::miscdevice,
+        mfile: *mut bindings::misc_file,
         kiocb: *mut bindings::kiocb,
         iter: *mut bindings::iov_iter,
     ) -> isize {
         // SAFETY: The request refers to a valid open file.
-        let data = unsafe { (*(*kiocb).ki_filp).private_data };
+        let data = unsafe { (*mfile).driver_priv };
         // SAFETY: The caller provides a valid request with exclusive access to `ki_pos`.
-        // `open` stored the result of `into_foreign` and `release` cannot run during I/O.
+        // `open` stored the result of `into_foreign` and `close` cannot run until we return.
         let kiocb = unsafe { Kiocb::from_raw(kiocb, data) };
         // SAFETY: This is a valid `struct iov_iter` for writing.
         let iov = unsafe { IovIterDest::from_raw(iter) };
@@ -318,16 +309,18 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
 
     /// # Safety
     ///
-    /// `kiocb` must be a valid request for a file opened by `Self::open`, with exclusive
+    /// `kiocb` must be a valid request for `mfile` opened by `Self::open`, with exclusive
     /// access to `ki_pos`. `iter` must be a valid `struct iov_iter` for reading.
     unsafe extern "C" fn write_iter(
+        _reg_desc: *mut bindings::miscdevice,
+        mfile: *mut bindings::misc_file,
         kiocb: *mut bindings::kiocb,
         iter: *mut bindings::iov_iter,
     ) -> isize {
         // SAFETY: The request refers to a valid open file.
-        let data = unsafe { (*(*kiocb).ki_filp).private_data };
+        let data = unsafe { (*mfile).driver_priv };
         // SAFETY: The caller provides a valid request with exclusive access to `ki_pos`.
-        // `open` stored the result of `into_foreign` and `release` cannot run during I/O.
+        // `open` stored the result of `into_foreign` and `close` cannot run until we return.
         let kiocb = unsafe { Kiocb::from_raw(kiocb, data) };
         // SAFETY: This is a valid `struct iov_iter` for reading.
         let iov = unsafe { IovIterSource::from_raw(iter) };
@@ -340,24 +333,34 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
 
     /// # Safety
     ///
-    /// `file` must be a valid file that is associated with a `MiscDeviceRegistration<T>`.
-    /// `vma` must be a vma that is currently being mmap'ed with this file.
+    /// For the duration of `'a`, `mfile` must be in a callback after a successful `Self::open`
+    /// and before `Self::close`. Any active `fdget_pos` calls on the file must hold `f_pos_lock`.
+    unsafe fn borrow_file<'a>(
+        mfile: *mut bindings::misc_file,
+    ) -> (<T::File as ForeignOwnable>::Borrowed<'a>, &'a File) {
+        // SAFETY: `open` stored the result of `into_foreign` in `driver_priv` and the misc
+        // core waits for this callback to finish before invoking `close`.
+        let data = unsafe { T::File::borrow((*mfile).driver_priv) };
+        // SAFETY: The misc core provides a live file for the duration of the callback and
+        // the caller guarantees that there are no unlocked `fdget_pos` calls.
+        let file = unsafe { File::from_raw_file((*mfile).file) };
+
+        (data, file)
+    }
+
+    /// # Safety
+    ///
+    /// `mfile` must be a file opened by `Self::open` and `vma` must be a VMA being initialized
+    /// for that file.
     unsafe extern "C" fn mmap(
-        file: *mut bindings::file,
+        _reg_desc: *mut bindings::miscdevice,
+        mfile: *mut bindings::misc_file,
         vma: *mut bindings::vm_area_struct,
     ) -> c_int {
-        // SAFETY: The mmap call of a file can access the private data.
-        let private = unsafe { (*file).private_data };
-        // SAFETY: This is a Rust Miscdevice, so we call `into_foreign` in `open` and
-        // `from_foreign` in `release`, and `fops_mmap` is guaranteed to be called between those
-        // two operations.
-        let device = unsafe { <T::File as ForeignOwnable>::borrow(private) };
+        // SAFETY: `mmap` runs between `open` and `close` and does not use `fdget_pos`.
+        let (device, file) = unsafe { Self::borrow_file(mfile) };
         // SAFETY: The caller provides a vma that is undergoing initial VMA setup.
         let area = unsafe { VmaNew::from_raw(vma) };
-        // SAFETY:
-        // * The file is valid for the duration of this call.
-        // * There is no active fdget_pos region on the file on this thread.
-        let file = unsafe { File::from_raw_file(file) };
 
         match T::mmap(device, file, area) {
             Ok(()) => 0,
@@ -367,17 +370,15 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
 
     /// # Safety
     ///
-    /// `file` must be a valid file that is associated with a `MiscDeviceRegistration<T>`.
-    unsafe extern "C" fn ioctl(file: *mut bindings::file, cmd: c_uint, arg: c_ulong) -> c_long {
-        // SAFETY: The ioctl call of a file can access the private data.
-        let private = unsafe { (*file).private_data };
-        // SAFETY: Ioctl calls can borrow the private data of the file.
-        let device = unsafe { <T::File as ForeignOwnable>::borrow(private) };
-
-        // SAFETY:
-        // * The file is valid for the duration of this call.
-        // * There is no active fdget_pos region on the file on this thread.
-        let file = unsafe { File::from_raw_file(file) };
+    /// `mfile` must be a valid file opened by `Self::open`.
+    unsafe extern "C" fn ioctl(
+        _reg_desc: *mut bindings::miscdevice,
+        mfile: *mut bindings::misc_file,
+        cmd: c_uint,
+        arg: c_ulong,
+    ) -> c_long {
+        // SAFETY: `ioctl` runs between `open` and `close` and does not use `fdget_pos`.
+        let (device, file) = unsafe { Self::borrow_file(mfile) };
 
         match T::ioctl(device, file, cmd, arg) {
             Ok(ret) => ret as c_long,
@@ -387,22 +388,16 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
 
     /// # Safety
     ///
-    /// `file` must be a valid file that is associated with a `MiscDeviceRegistration<T>`.
+    /// `mfile` must be a valid file opened by `Self::open`.
     #[cfg(CONFIG_COMPAT)]
     unsafe extern "C" fn compat_ioctl(
-        file: *mut bindings::file,
+        _reg_desc: *mut bindings::miscdevice,
+        mfile: *mut bindings::misc_file,
         cmd: c_uint,
         arg: c_ulong,
     ) -> c_long {
-        // SAFETY: The compat ioctl call of a file can access the private data.
-        let private = unsafe { (*file).private_data };
-        // SAFETY: Ioctl calls can borrow the private data of the file.
-        let device = unsafe { <T::File as ForeignOwnable>::borrow(private) };
-
-        // SAFETY:
-        // * The file is valid for the duration of this call.
-        // * There is no active fdget_pos region on the file on this thread.
-        let file = unsafe { File::from_raw_file(file) };
+        // SAFETY: `compat_ioctl` runs between `open` and `close` and does not use `fdget_pos`.
+        let (device, file) = unsafe { Self::borrow_file(mfile) };
 
         match T::compat_ioctl(device, file, cmd, arg) {
             Ok(ret) => ret as c_long,
@@ -412,17 +407,15 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
 
     /// # Safety
     ///
-    /// - `file` must be a valid file that is associated with a `MiscDeviceRegistration<T>`.
+    /// - `mfile` must be a valid file opened by `Self::open`.
     /// - `seq_file` must be a valid `struct seq_file` that we can write to.
-    unsafe extern "C" fn show_fdinfo(seq_file: *mut bindings::seq_file, file: *mut bindings::file) {
-        // SAFETY: The release call of a file owns the private data.
-        let private = unsafe { (*file).private_data };
-        // SAFETY: Ioctl calls can borrow the private data of the file.
-        let device = unsafe { <T::File as ForeignOwnable>::borrow(private) };
-        // SAFETY:
-        // * The file is valid for the duration of this call.
-        // * There is no active fdget_pos region on the file on this thread.
-        let file = unsafe { File::from_raw_file(file) };
+    unsafe extern "C" fn show_fdinfo(
+        _reg_desc: *mut bindings::miscdevice,
+        mfile: *mut bindings::misc_file,
+        seq_file: *mut bindings::seq_file,
+    ) {
+        // SAFETY: `show_fdinfo` runs between `open` and `close` and does not use `fdget_pos`.
+        let (device, file) = unsafe { Self::borrow_file(mfile) };
         // SAFETY: The caller ensures that the pointer is valid and exclusive for the duration in
         // which this method is called.
         let m = unsafe { SeqFile::from_raw(seq_file) };
@@ -430,10 +423,9 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
         T::show_fdinfo(device, m, file);
     }
 
-    const VTABLE: bindings::file_operations = bindings::file_operations {
+    const VTABLE: bindings::misc_ops = bindings::misc_ops {
         open: Some(Self::open),
-        release: Some(Self::release),
-        mmap: if T::HAS_MMAP { Some(Self::mmap) } else { None },
+        close: Some(Self::close),
         read_iter: if T::HAS_READ_ITER {
             Some(Self::read_iter)
         } else {
@@ -444,7 +436,7 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
         } else {
             None
         },
-        unlocked_ioctl: if T::HAS_IOCTL {
+        ioctl: if T::HAS_IOCTL {
             Some(Self::ioctl)
         } else {
             None
@@ -453,20 +445,21 @@ impl<T: MiscDevice> MiscdeviceVTable<T> {
         compat_ioctl: if T::HAS_COMPAT_IOCTL {
             Some(Self::compat_ioctl)
         } else if T::HAS_IOCTL {
-            bindings::compat_ptr_ioctl
+            Some(bindings::misc_compat_ptr_ioctl)
         } else {
             None
         },
+        #[cfg(not(CONFIG_COMPAT))]
+        compat_ioctl: None,
+        mmap: if T::HAS_MMAP { Some(Self::mmap) } else { None },
         show_fdinfo: if T::HAS_SHOW_FDINFO {
             Some(Self::show_fdinfo)
         } else {
             None
         },
-        owner: this_module::<T::OwnerModule>().as_ptr(),
-        ..pin_init::zeroed()
     };
 
-    const fn build() -> &'static bindings::file_operations {
+    const fn build() -> &'static bindings::misc_ops {
         &Self::VTABLE
     }
 }
-- 
2.56.1

