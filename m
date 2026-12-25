Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234331;
	b=Kjwl0tZ0AcGXGuAt2McNMSFYE8Coo5sSNoNTNuDxOCTBHQIwYVkS4ZP8HtY5itZig5Rb
	 XuqOwHkiTw44cfbWP5HxzwD5+brHPqYi8dmWZGmiI0JjRyDKyUKY7BxAV5yTMfUptEF65
	 hWdTpZSNI6Mfeq+DmeHGBbi34yqVJ5Y+j5oFNZCttEp/V22H576Oe9hBIeJGCSE4be0Wg
	 gxR+UZHrC5VlynBTxx1+coJwqADFZeq3iyjFWaBhgoijh20YtacvbBlntg91mUS0Hfko9
	 0QKc+WiObv6HOhBdVv+NQhjTS6Lgz8eoZ/X8TOEySjtaajABySFqgUr9Co9RngSI/wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234331;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MycEUcUADRmJJxcv9DFcVqj/PGOLPufrz+G2X96iKIs=;
	b=TAKSkPL+ESPf6eWKKrXYhOYOO+CWS2NUFhJ0yLISNCxp0EV74WC6slcL3WEXeWXeSM/m
	 UUfMSOn2t8UTSK7uEo3K/VXrTfVJQC+sVFY9gVFrS7OFgYUBWZKYLJJ45uCw9gki6td6R
	 jZoMMmvyr2PepovZA8XaD+IPwFzWrWw2ejaT65rGplrkj6GUlWq+M/PpTjFJrLky2/+BQ
	 BJ3/1RUAQV43SZGLOG4iaHOo0BXaN2i7u66VRS+0gyVuFS7rEiu4JYRJoQpHQ/YljysJI
	 MC7vZVegqNXOJuNJVsG7Jj/FU4tNKRJZ6/p0O3gufbAokKSD9GCA67YPzwSfYx9hdlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=DDDSINOn;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67F58606A699;
	Fri, 25 Dec 2026 21:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F58606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=DDDSINOn
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 6CC84C9336; Sat, 26 Dec 2026 06:32:09 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798234329;
	bh=17i0Q/Buwmx7hosQ2E/sn5NBdif6AsaoZLGyN/8clGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DDDSINOnFZs7E3CcchDGTVugp3YQmsQOzpGA/iruJ/Rld9Tpmyt94R3Vyu5aD+Ge7
	 HSGhSzAZHRTRmamhSDmy8AH2A/Pg8eIgHiXaLgxO/Eif/qAhTlp12L/2R+0DcbvdnH
	 /byAR39EJS8kHspGcZB6gwswqsB8QCTdAQWq3rkT6U7YHeAZa0gllOHKSVGWM3JPOY
	 VwmNrZw05q3Wd4fSQRZTpunrc7MB19rcERKie2MPxO5MtNwbl/jak8lAeFpMW7+z1v
	 3G8W2ZAfnAGR3SjjqbDen96Nzh3md2nvm+GaxnTpwfZCvCnSdpV415n/qCfhbOFHpa
	 vy9yIbx05nJ3Q==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Ali Ahmet Memis <ali@iusegentoo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v3 3/6] ufs: leave fs_clean at 0 when an inode or an indirect block cannot be read
Message-ID: <20261226-ufs-suj-3-v3@snowrabbit.org>
Date: Sat, 26 Dec 2026 06:21:22 +0900
In-Reply-To: <20261226-ufs-suj-0-v3@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
	<20261223-ufs-suj-0-v2@snowrabbit.org>
	<20261226-ufs-suj-0-v3@snowrabbit.org>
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
v3: new.

 fs/ufs/inode.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ufs/inode.c b/fs/ufs/inode.c
index fec701330..8d5abd230 100644
--- a/fs/ufs/inode.c
+++ b/fs/ufs/inode.c
@@ -804,6 +804,7 @@ static int ufs_update_inode(struct inode * inode, int do_sync)
 	bh = sb_bread(sb, ufs_inotofsba(inode->i_ino));
 	if (!bh) {
 		ufs_warning (sb, "ufs_read_inode", "unable to read inode %llu\n", inode->i_ino);
+		UFS_SB(sb)->s_was_clean = false;
 		return -1;
 	}
 	if (uspi->fs_magic == UFS2_MAGIC) {
@@ -965,8 +966,11 @@ static void free_full_branch(struct inode *inode, u64 ind_block, int depth)
 	struct ufs_buffer_head *ubh = ubh_bread(sb, ind_block, uspi->s_bsize);
 	unsigned i;
 
-	if (!ubh)
+	if (!ubh) {
+		/* The blocks below stay allocated. */
+		UFS_SB(sb)->s_was_clean = false;
 		return;
+	}
 
 	if (--depth) {
 		for (i = 0; i < uspi->s_apb; i++) {
@@ -1137,6 +1141,7 @@ static void ufs_truncate_blocks(struct inode *inode)
 				break;
 			ubh[i] = ubh_bread(sb, block, uspi->s_bsize);
 			if (!ubh[i]) {
+				UFS_SB(sb)->s_was_clean = false;
 				write_seqlock(&ufsi->meta_lock);
 				ufs_data_ptr_clear(uspi, p);
 				write_sequnlock(&ufsi->meta_lock);
-- 
2.54.0 (Apple Git-157)

