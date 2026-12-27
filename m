Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348844;
	b=V9P0Ik94+tgxT/6w5FalW392o/2QRtO7GF1h95v7aBzVboOywBRj0LJLyT0Njzth4prs
	 K/gm5E4N6ZSstVj9FfV0T8mZa0s122Une9bEQsFWnbAQsH/gqHB/LE5lLmXTgHBH6eOn1
	 23WSd2IlJDefLi39MXlCnkKgUMik2eeNlTzqlkyfZi1oCnPqk68BRYT3etQNl/778pzTp
	 0bIRWt2MLwfNjBHgEZNCOc6Ya1vi4YNKAFrr8UDN5cE8Aa2tJCJjbqTdPuwow0skCh4G/
	 pplIsMX0ki6a1OUzqY0K0MqLXtndHjNFy70BP9oV8pZydcyDLG5lRLaAY07dXGxLD0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348844;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ubKLK70rY3n0uDHtSsRp+SK/X9/ggqLkmhr6c1nb+tE=;
	b=jE/S0/wuH93ZVnTpsaR1TIdFdFF364O2zfLdCB5YO4Nwy78MJY5reCbZPE8oHf7QIcpZ
	 FoXBDcxR3QXWu1xfRVuTglwnOZiaXvwJIiqmzn5g06OcKwJbN8v7k2RWHfdfjteFLUkUf
	 sRMzVp+Pz0KybdoJtJyAe5rcXJS+yMpea+L/vy46tGKEuceYCiT/hv4jHr85257ylu+KG
	 5wjiV9bovTcfa0nFxBVnJML6Wv1So3x5yrGa++a41L61W6TkOTMTFSUit8Gu9wVBH3e6E
	 Ygkw26NAOkLbuZjxPULxnIF77HV+gw0TJxAA6vRq2aCuWPGRsFEts3kD6hDJDE6nCmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=W6iC1VJY;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DE5B60A260E;
	Sun, 27 Dec 2026 05:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DE5B60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=W6iC1VJY
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 31ECDC9313; Sun, 27 Dec 2026 14:20:43 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348843;
	bh=z2kcrvzajF7a8ugiMZ98dmWw2NU1TtQwk/ZMnBLL2xI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=W6iC1VJYsHXdBFW1i/7MS30osggZ35TSaOE/Xh4Wub+Z6OsWDhHzh+6qIP+4AZAeF
	 +XQRz59eiMYV4erdN8vxx5n7rtEk5zXzHMu+29dqataxMEBfQnoYPBhidey4o9IoCX
	 hB421WlQo3b2XRwwyCqCuwz9wqFFA2YecP8Ki7Zn3hUn4Ms+0Iue6bYpRkHv4ojeGM
	 01stUkIOt8/ZDuPXtPa2LPaQ6CyOSIKdLazX11dhvZ5cWkJV40DHmSxcJIHrltPm+o
	 MG2jn1fFKLAtsA3/2Sg9Q0Nnxp9bi9MUn6wOVW7E3aI6zEZCDgQNcWXeiacJ2w0Jrk
	 D6By3x5AIpIrg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 07/11] fs/ntfs3: do not decode the file handle of a stream to its file
Message-ID: <20261227-ntfs3-stream-names-7@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:33 +0900
In-Reply-To: <20261227-ntfs3-stream-names-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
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
can change, and the name does not fit. Give the stream a generation of
its own, made from the name and marked with bit 31, and return ESTALE
when such a handle is decoded.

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

The generation has 31 bits of a hash, so two streams of one file can
still have the same handle. Among 400000 names of six characters I found
38 such pairs. Both handles give ESTALE, so no data is mixed up. Only a
program that compares handles without opening them can take one stream for
the other.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/inode.c   | 5 ++++-
 fs/ntfs3/ntfs_fs.h | 8 ++++++++
 fs/ntfs3/super.c   | 4 ++++
 3 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 9ef2c96672f..f60f437788d 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -7,6 +7,7 @@
 
 #include <linux/buffer_head.h>
 #include <linux/fs.h>
+#include <linux/jhash.h>
 #include <linux/mpage.h>
 #include <linux/namei.h>
 #include <linux/nls.h>
@@ -635,7 +636,9 @@ ok:
 	inode->i_mode = nb->vfs_inode.i_mode;
 	inode->i_uid = nb->vfs_inode.i_uid;
 	inode->i_gid = nb->vfs_inode.i_gid;
-	inode->i_generation = nb->vfs_inode.i_generation;
+	inode->i_generation = NTFS_ADS_GENERATION |
+			      jhash(ni->file.ads.name, ads_len * sizeof(u16),
+				    nb->vfs_inode.i_generation);
 
 	spin_lock(&nb->vfs_inode.i_lock);
 	list_add(&ni->ads_list, &nb->ads_list);
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index ab87979d871..a9d75a4e625 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -471,6 +471,14 @@ enum REPARSE_SIGN {
 	REPARSE_LINK = 3
 };
 
+/*
+ * Set in i_generation of an ADS inode, and never in the one of a base inode,
+ * which is the 16 bit sequence number of the MFT record. A file handle has
+ * only the inode number and the generation. The other bits are a hash of the
+ * name, so that the handles of two ADS of a file differ.
+ */
+#define NTFS_ADS_GENERATION BIT(31)
+
 static inline bool is_ni_base(const struct ntfs_inode *ni)
 {
 	return ni == ni->base;
diff --git a/fs/ntfs3/super.c b/fs/ntfs3/super.c
index 685462176dd..ecf01ca78bf 100644
--- a/fs/ntfs3/super.c
+++ b/fs/ntfs3/super.c
@@ -926,6 +926,10 @@ static struct inode *ntfs_export_get_inode(struct super_block *sb, u64 ino,
 	struct MFT_REF ref;
 	struct inode *inode;
 
+	/* The handle of an ADS. The ADS cannot be found by it. */
+	if (generation & NTFS_ADS_GENERATION)
+		return ERR_PTR(-ESTALE);
+
 	ref.low = cpu_to_le32(ino);
 #ifdef CONFIG_NTFS3_64BIT_CLUSTER
 	ref.high = cpu_to_le16(ino >> 32);
-- 
2.54.0 (Apple Git-157)

