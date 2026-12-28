Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475489;
	b=eukq5ABfS24EJcZvqXTC3XVAKS0rNKbrPLs6l29RbXT/+z0iqacrnyjHck4Gubc5SUx9
	 tr9fQqo/Sh3QZPf20t5CxMx5GQqnV6+yUl00OxrGMD3yABk9MMC2bNSxGeDDBlqqJa1Zh
	 7UKIahGV0zr91Uu96uatEvXsZqNXUwqdLtUGVXK/MRkUWHyCwNeAQrmNd58dnVTD37+yT
	 Mifw4mRAKehXCL2Mq8OJID26/oCYWbmN+OUH1N0pC7pUANKZDqn+Z5sZH88wALZWrIPQg
	 HpdXaVNYVmTxeOx1JE2F+9JHaf7u2Ui1hzfnJCmE1WmFy+s72qnc40JwtaQ8Kx5UT8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475489;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RkwMqhCUyU5rRBkBNtyFpUPFzqIIZb4iGG4q8g8R1BY=;
	b=e7FmqxBAOlMrUVZj9j1nICZLLxLq5n9hzJ1qKgNCftge6/d20D57XhAFrdv3ub94/Zd6
	 FOtmQ9gipr5kk8qyi/9cQclTAjPUGCQoRsHkQE759HQzap8+pNB6AHrhB6l7R+qjyV2t7
	 CzwNcFNU0RVD4bgb5lJWCXKzz5vJa2jJfnBA55Cpkf2tQE34qOfDY5fHXFOM+eLwV2zSR
	 LBjKRuywbb40StqS2GIuAWMWFSKrs6Ekw7x85cdAUw2vi0nB8Yvl73SFPGFIYnclPKLOl
	 D4vlIbv9JRm9aV1aFzmCtYf5w0qR10lxZpnhutUshb00vS63WAOI1chCxWxf38PA6xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=L88Ee8HJ;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12FCA606A695;
	Mon, 28 Dec 2026 16:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FCA606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=L88Ee8HJ
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id BA2FAC92FC; Tue, 29 Dec 2026 01:31:27 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475487;
	bh=fTmnxCy0q0Y0grKPe7wH3ZMP2jNIyK/PE12gTON3NJM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=L88Ee8HJKrQGz/ff7oB6JyN1E5yBeHeVHtgai2XCImMKnhzJzsr6d59spbP+YfkwL
	 nDt8FYTvsuJQSpC4GVybii9iDV3tt5Qsmf+i/9BT5eDLo67nqbDMvqWW9xjsF0DAl0
	 DyI0GzWAeN5VPWSJlMbph5aoETNQXoLKkXfOsb5Bk0taGGMzFtFPxNutYRjXmnozt9
	 FAxZLev+K1fQjY3MMilrgnGJnGuj31DFIJ13vLvj65gMkWvtNuztzqj9dOev9rkByA
	 H90o1G3Ok45UTc34HKsvkwczbXcMkuUyEqpKj9ZtqjmpHiZJMqGd/BOXoJTLT9sWJV
	 vhf2gDI2P9WAA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 09/13] fs/ntfs3: do not decode the file handle of a stream to its file
Date: Tue, 29 Dec 2026 01:30:57 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-9@snowrabbit.org>
In-Reply-To: <20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
	<20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

The inode of a stream has the inode number and the generation of its
base inode, so generic_encode_ino32_fh() makes the same handle for "f"
and for "f:s", and it is always decoded to "f". On an NFS mount, reading
"f:s" returns the data of "f", and writing to "f:s" overwrites "f". With
overlayfs and index=on, after a change of "f", "f:s" shows the data of
"f" too.

A handle that finds the stream is not possible: the id of an attribute
can change, and the name does not fit. Give the handle of a stream a type
of its own, and 128 bits of the SHA-256 of the name to tell it from the
other streams of the file. generic_fh_to_dentry() does not know the type,
so decoding it gives ESTALE.

A shorter hash is not enough. With nfs_export=on, overlayfs finds the
inode of a lower file by its handle, so two streams with the same handle
would become one file there.

Refusing in ->encode_fh() is not as good. With FILEID_INVALID,
name_to_handle_at() fails with EOVERFLOW, and a program that then tries
again with a larger buffer never ends. exportfs_encode_inode_fh() does
not expect a negative value there and warns. In both cases overlayfs
cannot copy up a stream from a lower ntfs3 any more, and fanotify with
FAN_REPORT_FID logs a warning and reports the event without an
identifier.

Reading or writing a stream over NFS now fails with ESTALE. Creating one
there leaves an empty stream behind, because the server makes it before
the client uses the handle.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v2: use a handle type of its own with 128 bits of SHA-256, instead of a
31-bit hash in the place of the generation.

 fs/ntfs3/Kconfig |  1 +
 fs/ntfs3/super.c | 46 +++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/Kconfig b/fs/ntfs3/Kconfig
index 876dbc61..b6aa1f02 100644
--- a/fs/ntfs3/Kconfig
+++ b/fs/ntfs3/Kconfig
@@ -3,6 +3,7 @@ config NTFS3_FS
 	tristate "NTFS Read-Write file system support"
 	depends on !NTFS_FS || m
 	select BUFFER_HEAD
+	select CRYPTO_LIB_SHA256
 	select NLS
 	select LEGACY_DIRECT_IO
 	help
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 68546217..6ebb65cb 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -71,6 +71,8 @@
 #include <linux/seq_file.h>
 #include <linux/statfs.h>
 
+#include <crypto/sha2.h>
+
 #include "debug.h"
 #include "ntfs.h"
 #include "ntfs_fs.h"
@@ -920,6 +922,48 @@ static const struct super_operations ntfs_sops = {
 	.write_inode = ntfs3_write_inode,
 };
 
+/*
+ * File handle of an ADS. The ADS cannot be found by it, so this type is not
+ * known to generic_fh_to_dentry(), and decoding it gives ESTALE.
+ */
+#define NTFS_FILEID_ADS 0xa1
+
+struct ntfs_ads_fid {
+	u32 ino;
+	u32 generation;
+	u8 name_hash[16]; /* first half of the SHA-256 of the name */
+};
+
+/*
+ * ntfs_encode_fh - export_operations::encode_fh
+ */
+static int ntfs_encode_fh(struct inode *inode, u32 *fh, int *max_len,
+			  struct inode *parent)
+{
+	const struct ntfs_inode *ni = ntfs_i(inode);
+	struct ntfs_ads_fid *fid = (struct ntfs_ads_fid *)fh;
+	const int len = sizeof(*fid) / sizeof(u32);
+	u8 hash[SHA256_DIGEST_SIZE];
+
+	if (is_ni_base(ni))
+		return generic_encode_ino32_fh(inode, fh, max_len, parent);
+
+	if (*max_len < len) {
+		*max_len = len;
+		return FILEID_INVALID;
+	}
+
+	sha256((const u8 *)ni->file.ads.name, ni->file.ads.len * sizeof(u16),
+	       hash);
+
+	fid->ino = inode->i_ino;
+	fid->generation = inode->i_generation;
+	memcpy(fid->name_hash, hash, sizeof(fid->name_hash));
+	*max_len = len;
+
+	return NTFS_FILEID_ADS;
+}
+
 static struct inode *ntfs_export_get_inode(struct super_block *sb, u64 ino,
 					   u32 generation)
 {
@@ -964,7 +1008,7 @@ static int ntfs_nfs_commit_metadata(struct inode *inode)
 }
 
 static const struct export_operations ntfs_export_ops = {
-	.encode_fh = generic_encode_ino32_fh,
+	.encode_fh = ntfs_encode_fh,
 	.fh_to_dentry = ntfs_fh_to_dentry,
 	.fh_to_parent = ntfs_fh_to_parent,
 	.get_parent = ntfs3_get_parent,
-- 
2.54.0 (Apple Git-157)

