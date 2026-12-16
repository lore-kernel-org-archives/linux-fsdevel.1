Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385101;
	b=iOPrpk1bgFRDNvWaFKFlljwdG2l46NJiPcCfDl4XVz0Df+mUuZugNOoYF/RcRrz2d99y
	 mQeO2ojmJbB+BnUa8yJ5YX3VSHWjhMWdKB1ds+fLu+/wpMMxOH3FlwRi3vqU0sYzO/RKv
	 i9Wjwi9vdcmme7AxmDbGpUBOF5DCVPStQrBw5u0Q+JP98DoH0r2+Hh7NeBa2CvBhCYkpv
	 CIyKXUWV11U+NYBtoboFew35ffKGjvLER8CNvnca0GiQhO5hJjapeQEzlOqdkgaONAoTB
	 gWiVcvJK9avgR8uEE2qxiWGft/KOLVFuq489cxqzxV0HJUo2VGH6na/jzoR0ZrPb33w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dO47UAZ+ZG58klerqaLjqFBrSJduyK3D1SFl/hb69es=;
	b=4asMclh0CLtA04dIeB//v/qC11Jo9XyhmL/TAQE6GUqMxp4VEXIEUD0pzdxt+GZIiBiv
	 9P12J55ewtVA9fsYaissMJN9hpOw/spYKNw27Q2d+syz/dM4JMTrHgNRZPH8xyYd/TqoC
	 WNIf3mVzOscDsTqdOZButMfbqq4yI1fDj9nJpxbulM0ouDGsqRgvINazxmC1rDJTffQcQ
	 ydq3YciyiI51TA9Ipagdf1rKXr2vNvPBbgSVewmrbxgcQRTWYO9HjXJhXs7R7qpF4uFTi
	 XNCJViPO3/COkOonRZEZgB6lvPDlvvIrJTFxa/9mWZlkJLuJvq2ia1UWNJY2X718brg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J46m9R4v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02C1606A31F;
	Wed, 16 Dec 2026 01:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J46m9R4v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DBE41F00936;
	Wed, 16 Dec 2026 01:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385100;
	bh=dO47UAZ+ZG58klerqaLjqFBrSJduyK3D1SFl/hb69es=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J46m9R4veagsSDgX4D0VGcfn84etggEfS0LKGaRjoP7cj1k1TQavQ7deirjrDjfGl
	 i0nt1BKE4l31XaRnd+eSg3slgZ0juEXCVGBgHkcZXvOBrJen0Gi1+e/9aP+0nTzrbx
	 RWKsDTTqyvn6gqRcOGgrSALvGO6v5s/+x4L7E44HfILt2sZWNEannHiUDKp51YtmyA
	 tSt9ZLLP2IIiRdIz7C/wDuSOwUFgeartT8sisxoJjufOdDBhHLrnd1xVhmHRRw/Mmw
	 SNBdcLb8db2yJEvFrJzvjQU63yR0YCy5qUmRzBTZ9nQ8Z12+4eaPFs9rqTDW2FMa22
	 LXwhkLTxpdC7A==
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
Subject: [PATCH 10/10] char: misc: allow drivers to specify an instance ID
Date: Wed, 16 Dec 2026 02:37:08 +0100
Message-ID: <20261216013713.2909410-11-dakr@kernel.org>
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

Drivers registering a misc device per driver instance commonly append an
instance ID to the device name. Add MiscDeviceOptions::with_id() to let
the misc core append the ID at registration.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 Documentation/driver-api/misc_devices.rst |  2 +-
 MAINTAINERS                               |  1 +
 drivers/char/misc.c                       | 10 ++++++++--
 include/linux/miscdevice.h                | 19 +++++++++++++++++++
 rust/helpers/helpers.c                    |  1 +
 rust/helpers/miscdevice.c                 |  8 ++++++++
 rust/kernel/miscdevice.rs                 | 21 +++++++++++++++++++--
 7 files changed, 57 insertions(+), 5 deletions(-)
 create mode 100644 rust/helpers/miscdevice.c

diff --git a/Documentation/driver-api/misc_devices.rst b/Documentation/driver-api/misc_devices.rst
index 5da68d12c53e..b416abe60b8b 100644
--- a/Documentation/driver-api/misc_devices.rst
+++ b/Documentation/driver-api/misc_devices.rst
@@ -5,4 +5,4 @@ Miscellaneous Devices
    :export:
 
 .. kernel-doc:: include/linux/miscdevice.h
-   :identifiers: misc_file misc_ops
+   :identifiers: miscdevice_set_id misc_file misc_ops
diff --git a/MAINTAINERS b/MAINTAINERS
index 1fa07cc32152..d928a7b0ce3a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6238,6 +6238,7 @@ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git
 F:	drivers/char/
 F:	drivers/misc/
 F:	include/linux/miscdevice.h
+F:	rust/helpers/miscdevice.c
 F:	rust/kernel/miscdevice.rs
 F:	samples/rust/rust_misc_device.rs
 X:	drivers/char/agp/
diff --git a/drivers/char/misc.c b/drivers/char/misc.c
index 2225c42bc01b..3c7880f027b3 100644
--- a/drivers/char/misc.c
+++ b/drivers/char/misc.c
@@ -122,7 +122,10 @@ static int misc_seq_show(struct seq_file *seq, void *v)
 {
 	const struct miscdevice *p = list_entry(v, struct miscdevice, list);
 
-	seq_printf(seq, "%3i %s\n", p->minor, p->name ? p->name : "");
+	seq_printf(seq, "%3i %s", p->minor, p->name ? p->name : "");
+	if (p->id.present)
+		seq_printf(seq, "%u", p->id.value);
+	seq_putc(seq, '\n');
 	return 0;
 }
 
@@ -474,7 +477,10 @@ static struct device *misc_device_create(struct miscdevice *misc)
 	mdev->dev.release = misc->ops ? misc_device_release : misc_device_release_legacy;
 	dev_set_drvdata(&mdev->dev, misc);
 
-	err = dev_set_name(&mdev->dev, "%s", misc->name);
+	if (misc->id.present)
+		err = dev_set_name(&mdev->dev, "%s%u", misc->name, misc->id.value);
+	else
+		err = dev_set_name(&mdev->dev, "%s", misc->name);
 	if (err)
 		goto err_put_device;
 
diff --git a/include/linux/miscdevice.h b/include/linux/miscdevice.h
index f756e718c0fa..67b9f3045991 100644
--- a/include/linux/miscdevice.h
+++ b/include/linux/miscdevice.h
@@ -100,9 +100,28 @@ struct miscdevice {
 	const struct attribute_group **groups;
 	const char *nodename;
 	umode_t mode;
+	struct {
+		bool present;
+		u32 value;
+	} id;
 	const struct misc_ops *ops;
 };
 
+/**
+ * miscdevice_set_id - set the instance ID of a misc device
+ * @misc: registration descriptor
+ * @id: driver-assigned instance ID
+ *
+ * Call before misc_register() to append @id in decimal to the device name.
+ * The ID is independent of the minor number. An explicit nodename is
+ * unaffected.
+ */
+static inline void miscdevice_set_id(struct miscdevice *misc, u32 id)
+{
+	misc->id.value = id;
+	misc->id.present = true;
+}
+
 /**
  * struct misc_file - core-owned per-open context for misc_ops
  * @file: Borrowed VFS file, valid during all callbacks except close, where
diff --git a/rust/helpers/helpers.c b/rust/helpers/helpers.c
index 787dd8ff8c6c..a29eb6e1ef8e 100644
--- a/rust/helpers/helpers.c
+++ b/rust/helpers/helpers.c
@@ -75,6 +75,7 @@
 #include "list.c"
 #include "maple_tree.c"
 #include "math.c"
+#include "miscdevice.c"
 #include "mm.c"
 #include "mutex.c"
 #include "net/genetlink.c"
diff --git a/rust/helpers/miscdevice.c b/rust/helpers/miscdevice.c
new file mode 100644
index 000000000000..d779613af2b1
--- /dev/null
+++ b/rust/helpers/miscdevice.c
@@ -0,0 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/miscdevice.h>
+
+__rust_helper void rust_helper_miscdevice_set_id(struct miscdevice *misc, u32 id)
+{
+	miscdevice_set_id(misc, id);
+}
diff --git a/rust/kernel/miscdevice.rs b/rust/kernel/miscdevice.rs
index 31428fbf2075..2713a52583e9 100644
--- a/rust/kernel/miscdevice.rs
+++ b/rust/kernel/miscdevice.rs
@@ -44,22 +44,35 @@ pub struct MiscDeviceOptions<'a> {
     name: &'static CStr,
     /// The parent device, if any.
     parent: Option<&'a Device<Bound>>,
+    /// Optional instance ID appended to the device name.
+    id: Option<u32>,
 }
 
 impl<'a> MiscDeviceOptions<'a> {
     /// Create options for a misc device without a parent.
     pub const fn new(name: &'static CStr) -> Self {
-        Self { name, parent: None }
+        Self {
+            name,
+            parent: None,
+            id: None,
+        }
     }
 
     /// Create options for a misc device with the given parent.
     pub fn new_with_parent(name: &'static CStr, parent: &'a Device<Bound>) -> Self {
         Self {
-            name,
             parent: Some(parent),
+            ..Self::new(name)
         }
     }
 
+    /// Append the decimal instance ID to the device name at registration.
+    #[must_use]
+    pub const fn with_id(mut self, id: u32) -> Self {
+        self.id = Some(id);
+        self
+    }
+
     /// Create a raw `struct miscdev` ready for registration.
     ///
     /// This does not take a reference to the parent device.
@@ -71,6 +84,10 @@ pub fn into_raw<T: MiscDevice>(self) -> bindings::miscdevice {
         if let Some(parent) = self.parent {
             result.parent = parent.as_raw();
         }
+        if let Some(id) = self.id {
+            // SAFETY: `result` is a valid, unregistered misc device exclusively owned here.
+            unsafe { bindings::miscdevice_set_id(&mut result, id) };
+        }
         result
     }
 }
-- 
2.56.1

