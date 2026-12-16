Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385049;
	b=SBObuL3uYCxe0y9f80gqrNQs+cuhZ+5TGoBupIwmdluyXSIbkgvtBeZW1qkamZEiG4pz
	 p+G25Hoz/4EWDFdhqGf43t+84VNgfyi47kw9SNgnf3OMpG2J/Esh8Xp5DApEC6DRFprFj
	 D/3m+HB0JO3sSpFh9oMEVDxrr+rqHBrws/oCKwMrJH7slaHKMHZcNq2l2ZhtCU+6adUsN
	 Ry+VULSSU/Q/RXlZq5Vqv6F4zqcTRIILHmies4ImgfUOJJBKb/yHbE1MSouTRMFxUVs0S
	 r++XCFh8SqVV8z9VxLd8aD7tU8oa6NWOLJ5pdLqq15+ycZ6OF+CbVNLZ1ViJafDX+PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dZQPRSt7qn5sHez1MTFum9jR7iAVgzIQcFd7HqlMUqM=;
	b=rOH0v1fHVFx721amZzwQDFTaXeM96lwzRAQnXmSYy5+7aXZ5J852xzKNN60LHWBDUdzp
	 97fgZDVgbpRJUFz7t+f8Ez4Ri4a/ZgT+MzabOoAAnY7rtgByKVB2sBqQhastlxU1rMQQ/
	 SMYThcSyzH65eFu6yn5MssXAoGBlfn5g6xpQyD+oQLERC7X2HFoJX5ct9OPl5C5xUhWYQ
	 pnM6/Gc2sX/ba8LfQWkL6gh4dfO8HMU4PlGvN/QdyQurG4k52WCE4IIDu4anKJCTeYRVX
	 yGshnQihvccqKwPHntqm9Lw31WYDY7aSqXKyTMsuFgqe6cRgIaXm17LAQvdKvGpWNRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAXxu8Yf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB5F606A321;
	Wed, 16 Dec 2026 01:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAXxu8Yf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0BC1F01565;
	Wed, 16 Dec 2026 01:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385049;
	bh=dZQPRSt7qn5sHez1MTFum9jR7iAVgzIQcFd7HqlMUqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BAXxu8Yf3VZ9+92dbpfCDKDlZ6dLytMSfpth/u63crHM8mPrVAdPAG8oFhTBETyoJ
	 pDpmkh9z3vK5IOhLIfWUJ/nZbtQE5s1fFWsJ3DdML3f8Hw1kLeX44FamiKg7rA/FYM
	 cE2dhjZSUWpIXeEvDt1+TG9+Mjs5FQoME2t00qZvp2i6DiDjIKm1X2H1bupLDd8x3O
	 r2KJGgX9JyjrYshiX5Yb/WdVMOiT8LMU5txPHPJdSTgksW9fpd6mbbafx4miSpRNXt
	 1MJttgxnQe8PsaIj7NutgwWZdoJwkx83JDfedilKDNAkYhbmqXBalqhFYa2X+7075y
	 A3NHM55T0AThA==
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
Subject: [PATCH 01/10] char: misc: add {read,write}_iter, mmap, show_fdinfo to misc_ops
Date: Wed, 16 Dec 2026 02:36:59 +0100
Message-ID: <20261216013713.2909410-2-dakr@kernel.org>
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

In preparation for converting the Rust misc device abstraction to
struct misc_ops, allow drivers implementing read_iter(), write_iter(),
mmap() and show_fdinfo() to make use of the synchronization provided by
the misc core.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
I'm not entirely sure we want to install the read_iter, write_iter and mmap
wrappers unconditionally in misc_file_fops. Having the wrappers return early if
the driver doesn't implement the corresponding misc_ops callback isn't always
equivalent to leaving the method unset.

For instance, zero-length readv() and writev() calls succeed instead of
returning -EINVAL, and a failing mmap() with MAP_FIXED may unmap an existing
mapping before the wrapper returns -ENODEV.

OTOH, other subsystems install these wrappers unconditionally as well.
---
 drivers/char/misc.c        | 55 ++++++++++++++++++++++++++++++++++++++
 include/linux/miscdevice.h | 31 +++++++++++++++++----
 2 files changed, 81 insertions(+), 5 deletions(-)

diff --git a/drivers/char/misc.c b/drivers/char/misc.c
index 4939cc7db55c..2225c42bc01b 100644
--- a/drivers/char/misc.c
+++ b/drivers/char/misc.c
@@ -192,6 +192,30 @@ static int misc_release(struct inode *inode, struct file *file)
 	return 0;
 }
 
+static ssize_t misc_read_iter(struct kiocb *iocb, struct iov_iter *to)
+{
+	struct misc_file *mfile = iocb->ki_filp->private_data;
+	struct miscdevice *misc;
+
+	revocable_try_access_or_return(&mfile->mdev->revocable, misc);
+	if (!misc->ops->read_iter)
+		return -EINVAL;
+
+	return misc->ops->read_iter(misc, mfile, iocb, to);
+}
+
+static ssize_t misc_write_iter(struct kiocb *iocb, struct iov_iter *from)
+{
+	struct misc_file *mfile = iocb->ki_filp->private_data;
+	struct miscdevice *misc;
+
+	revocable_try_access_or_return(&mfile->mdev->revocable, misc);
+	if (!misc->ops->write_iter)
+		return -EINVAL;
+
+	return misc->ops->write_iter(misc, mfile, iocb, from);
+}
+
 static long misc_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct misc_file *mfile = file->private_data;
@@ -241,13 +265,39 @@ static long misc_compat_ioctl(struct file *file, unsigned int cmd, unsigned long
 }
 #endif
 
+static int misc_mmap(struct file *file, struct vm_area_struct *vma)
+{
+	struct misc_file *mfile = file->private_data;
+	struct miscdevice *misc;
+
+	revocable_try_access_or_return(&mfile->mdev->revocable, misc);
+	if (!misc->ops->mmap)
+		return -ENODEV;
+
+	return misc->ops->mmap(misc, mfile, vma);
+}
+
+static void misc_show_fdinfo(struct seq_file *m, struct file *file)
+{
+	struct misc_file *mfile = file->private_data;
+	struct miscdevice *misc;
+
+	revocable_try_access_or_return_void(&mfile->mdev->revocable, misc);
+	if (misc->ops->show_fdinfo)
+		misc->ops->show_fdinfo(misc, mfile, m);
+}
+
 static const struct file_operations misc_file_fops = {
 	.owner		= THIS_MODULE,
 	.release	= misc_release,
+	.read_iter	= misc_read_iter,
+	.write_iter	= misc_write_iter,
 	.unlocked_ioctl	= misc_ioctl,
 #ifdef CONFIG_COMPAT
 	.compat_ioctl	= misc_compat_ioctl,
 #endif
+	.mmap		= misc_mmap,
+	.show_fdinfo	= misc_show_fdinfo,
 };
 
 static int __misc_open_legacy(struct inode *inode, struct file *file,
@@ -553,6 +603,11 @@ static void misc_device_revoke(struct misc_device *mdev)
  *	Open file descriptions may outlive the registration; their final
  *	release then only frees core-owned state. Drivers must keep resources
  *	used by callbacks valid until this function returns.
+ *
+ *	Mappings established by mmap() can outlive the registration.
+ *	misc_deregister() neither invalidates them nor synchronizes VMA
+ *	callbacks. Drivers must keep mapped resources valid for the lifetime
+ *	of the mappings or revoke access before releasing those resources.
  */
 void misc_deregister(struct miscdevice *misc)
 {
diff --git a/include/linux/miscdevice.h b/include/linux/miscdevice.h
index fe93b0c50709..f756e718c0fa 100644
--- a/include/linux/miscdevice.h
+++ b/include/linux/miscdevice.h
@@ -83,8 +83,12 @@
 #define MISC_DYNAMIC_MINOR	255
 
 struct file;
+struct iov_iter;
+struct kiocb;
 struct misc_device;
 struct misc_ops;
+struct seq_file;
+struct vm_area_struct;
 
 struct miscdevice {
 	int minor;
@@ -101,8 +105,8 @@ struct miscdevice {
 
 /**
  * struct misc_file - core-owned per-open context for misc_ops
- * @file: Borrowed VFS file, valid during open, ioctl and compat_ioctl.
- *	Always %NULL during close.
+ * @file: Borrowed VFS file, valid during all callbacks except close, where
+ *	it is %NULL.
  * @driver_priv: Per-open driver data, initialized by open and released by close.
  * @mdev: Core-owned reference to the misc class device.
  *
@@ -130,15 +134,24 @@ struct misc_file {
  *	@open succeeds, or if @open is omitted, on final file release or device
  *	deregistration, whichever happens first. The VFS file may already
  *	have been released.
+ * @read_iter: Optional callback to read data into an iterator.
+ * @write_iter: Optional callback to write data from an iterator.
  * @ioctl: Optional callback for native ioctl commands.
  * @compat_ioctl: Optional callback for 32-bit userspace on a 64-bit kernel.
  *	See misc_compat_ptr_ioctl() for compatible pointer arguments.
+ * @mmap: Optional callback to set up a mapping. The core synchronizes this
+ *	callback with misc_deregister(). The driver is responsible for the
+ *	lifetime of the mapping and any VMA callbacks.
+ * @show_fdinfo: Optional callback to append driver-specific information to
+ *	/proc/<pid>/fdinfo/<fd>.
  *
- * The core returns -ENOTTY for a missing ioctl callback and -ENODEV once
- * access has been revoked.
+ * @read_iter and @write_iter must complete I/O before returning. The core
+ * returns -EINVAL for a missing read or write callback, -ENOTTY for a missing
+ * ioctl callback and -ENODEV for a missing mmap callback. After revocation,
+ * these operations return -ENODEV and @show_fdinfo is skipped.
  *
  * The driver must keep the registration descriptor valid at least until
- * misc_deregister() returns. No driver callbacks run after it returns.
+ * misc_deregister() returns. No misc_ops callbacks run after it returns.
  * Module exit must deregister devices before releasing callback resources;
  * open files do not pin the driver module.
  * Callbacks may run concurrently; drivers must serialize access to shared state.
@@ -148,10 +161,18 @@ struct misc_file {
 struct misc_ops {
 	int (*open)(struct miscdevice *reg_desc, struct misc_file *file);
 	void (*close)(struct miscdevice *reg_desc, struct misc_file *file);
+	ssize_t (*read_iter)(struct miscdevice *reg_desc, struct misc_file *file,
+			     struct kiocb *iocb, struct iov_iter *to);
+	ssize_t (*write_iter)(struct miscdevice *reg_desc, struct misc_file *file,
+			      struct kiocb *iocb, struct iov_iter *from);
 	long (*ioctl)(struct miscdevice *reg_desc, struct misc_file *file,
 		      unsigned int cmd, unsigned long arg);
 	long (*compat_ioctl)(struct miscdevice *reg_desc, struct misc_file *file,
 			     unsigned int cmd, unsigned long arg);
+	int (*mmap)(struct miscdevice *reg_desc, struct misc_file *file,
+		    struct vm_area_struct *vma);
+	void (*show_fdinfo)(struct miscdevice *reg_desc, struct misc_file *file,
+			    struct seq_file *m);
 };
 
 #ifdef CONFIG_COMPAT
-- 
2.56.1

