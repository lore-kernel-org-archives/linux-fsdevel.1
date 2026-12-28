Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458170;
	b=aQ2ahwDJr2pe52/mreqIBwHP1c3e+WZrEcwDkmBdy6FqHItHd5ToS1RctjpcmBuZHGLf
	 55OlowhJFOCV30SWTL5CKk9Pt+/W+gjFnFHiPU7DldGaLxuS5QOm3Q30bTeYg6WOB+QSu
	 r13DJ7yj2VatlR8VtmNDFRk4lGZ5pGzCa0KBryvzLKtK6Mr2Ix/2SqqYeqPd2TtVS3z8R
	 aRnOLNJDOfEvdsA0y62so10hKlmVntQ40/8HGd8qn2SJmnU9VkHd+Oo7kPIqOT/b1vN55
	 BBzoLwyj9dhYBbBEDcZIMaDeUXVvSEsXsXOPDIIZxhZaTq9Q5QZI2hLl0yynFsYfY6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458170;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Jz3C0bH4/8cPPZAs1K88YxdJAOsWYLJP8xlc+UY7xH4=;
	b=yCIfH5BrDrcOIgfuMZE7hEfAF0b/M+1nZyKjCxa6ko6dz2feJpFVMe0vQOI0fMeaMhIp
	 D5pKdY1DU2lMsHqMz8XC7iBg1I2bzKEWxOFTU9g+YJjnDc9MdoyRyxB56pc5v2yrB4uZv
	 hNkZc+PlG27C54DB8nPa7HNOvfQIwdFZvMbcGvthMs5+JEhfd3gezSxdzns63bvhBrmXb
	 KujfSMU3mSrHyQeQUKdPJ+XifV5zNdqQRpPpYb4mVD7brmd6rU+2osRayLWnOIZgjQApW
	 WIl5aBSyntpGaQpUgYcUXBtTJE7jveh18kqNMXrEhj2e0Sa2n8SIyfmsONKjvEmJNpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=YDQOXtft;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7068B606A31F;
	Mon, 28 Dec 2026 11:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7068B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=YDQOXtft
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 12C36C935B; Mon, 28 Dec 2026 20:42:48 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798458168;
	bh=q9+P2pOl7vTodiEqN1VBCAv8ip4BLTy80/vEPzb8iCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YDQOXtftFivRGSbmdA4FmI/bBHScYJELPIFy6sCV+YU5zBh/8Q38Ylzizy9nh0ywD
	 bl9pgEPSBgi87lJphN+R0fcKmYeH9D7KSzBQy1CJpYdIgDC75dbkHDhpJSgoTLY6tw
	 1YQYOrib5KUkXRdIovc4AWP9Z1fTj6WcZfmtvat4oQRxsZQFTjLfPCMCnDdUkld3oo
	 WfLgQ6HZNcJqShrmW6mLnNFLJv71OUilw/PpJZN97HJF9sGg3E6zecu6UvKi5QBEYf
	 wMowSb95kl/BGkdH8rPWUhHvw7swjTZU4j1hpAqKwPLaXpyJXof/n2mzgeJulqQq25
	 MF7MlRPQuEvVw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Ali Ahmet Memis <ali@iusegentoo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v4 3/6] ufs: leave fs_clean at 0 when an inode or an indirect block cannot be read
Date: Mon, 28 Dec 2026 20:42:42 +0900
Message-ID: <20261228-ufs-suj-3-v4@snowrabbit.org>
In-Reply-To: <20261228-ufs-suj-0-v4@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
	<20261226-ufs-suj-0-v3@snowrabbit.org>
	<20261228-ufs-suj-0-v4@snowrabbit.org>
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

When the block of an inode cannot be read, ufs_update_inode() does not
write the inode.  When an indirect block cannot be read, a truncate or
an unlink leaves the blocks below it allocated.  In both cases the
filesystem needs fsck, but nobody is told, and a 44bsd filesystem is
marked clean at unmount.

Do not mark it clean then.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
v4: WRITE_ONCE().
v3: new.

 fs/ufs/inode.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ufs/inode.c b/fs/ufs/inode.c
index fec701330..b7438fb5f 100644
--- a/fs/ufs/inode.c
+++ b/fs/ufs/inode.c
@@ -804,6 +804,7 @@ static int ufs_update_inode(struct inode * inode, int do_sync)
 	bh = sb_bread(sb, ufs_inotofsba(inode->i_ino));
 	if (!bh) {
 		ufs_warning (sb, "ufs_read_inode", "unable to read inode %llu\n", inode->i_ino);
+		WRITE_ONCE(UFS_SB(sb)->s_was_clean, false);
 		return -1;
 	}
 	if (uspi->fs_magic == UFS2_MAGIC) {
@@ -965,8 +966,11 @@ static void free_full_branch(struct inode *inode, u64 ind_block, int depth)
 	struct ufs_buffer_head *ubh = ubh_bread(sb, ind_block, uspi->s_bsize);
 	unsigned i;
 
-	if (!ubh)
+	if (!ubh) {
+		/* The blocks below stay allocated. */
+		WRITE_ONCE(UFS_SB(sb)->s_was_clean, false);
 		return;
+	}
 
 	if (--depth) {
 		for (i = 0; i < uspi->s_apb; i++) {
@@ -1137,6 +1141,7 @@ static void ufs_truncate_blocks(struct inode *inode)
 				break;
 			ubh[i] = ubh_bread(sb, block, uspi->s_bsize);
 			if (!ubh[i]) {
+				WRITE_ONCE(UFS_SB(sb)->s_was_clean, false);
 				write_seqlock(&ufsi->meta_lock);
 				ufs_data_ptr_clear(uspi, p);
 				write_sequnlock(&ufsi->meta_lock);
-- 
2.54.0 (Apple Git-157)

