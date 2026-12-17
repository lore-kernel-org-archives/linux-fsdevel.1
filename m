Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797468825;
	b=nB/aIT0RrJgX2egLZfKrtZWS/tC/kpkBPpZw42usDjTfS33TJmd/8L9bAyUEmmY8F2eH
	 sfQUAzYknGw01JKEfGf8zvVX0gwVrJNMKEOkhZhwWCS+576uUC1fzY2yb3CN9jouKhJj/
	 aYz14XOHbEfQpAW1wV2dISgt7YPpf9NTZwJpl8cqCT3Ekqb+TN0TM/FZBXXn/GpcQKrhH
	 skhzz5wzqXqsDKPAfe5Zedas1XjjVo/5PJYCt23L0k0sbyUThsEJ+sj4jls8G7NHuwRGn
	 qH3530UdSmYPtoyT/tYc0xEjhnKReSldvDRfrdOZ59kOgNYGfIMBR2DQmQ0K3L0vrsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468825;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0qyqQ2t9VF+wO6Nugv+3qrhev3OfGyoXvx26LWSbv+E=;
	b=0kyniAfMW+52ByXKC3oaW5yx2kIlmKEymayUBNDlBOMUY5O0TkC35yOBoJec5MWemBOD
	 w+kOIXSi6eiejF44APTJfhSP9qRF2ZeenXrvdxuu9/bqjoJLdFIurclQ8hNJELmUwE9vI
	 GuBhgH3pjFkrqBIZKxtLmZ2tkLD98ZwFAYBHoj91f7XooXElVjMjwOV/ozSq/lo2A26g1
	 XBP5KjQSj/HfpgNYAA+HzSRLjXc2OPZQoolq8tvhyg181w1yoien8XZUxrQ51yftktD7f
	 h34ziyc8Lxz95YWzaOuyo4QBgQ3s79y/jSn5QlC4JDgHF9gmxzLLPxTyVOTgN15mFQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZiFwFMp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8C4606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 00:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZiFwFMp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797468824;
	b=aMA6ASteKlESbrU/hANd4VEec2oCR5aCTEYsjHC+3iqhUoXIXdumzC3m0aQLdUEWs5K/
	 lm7OdksmViW9aZoanbVwWBP0M/c1nU7+czXF/cso5JdvdAMrn4O/4PpnySX8GuOOquyTX
	 iSMDfS1d6ZlaFKJQwnuTGWTcOvelIlQspFsLlguAGFFQZiNL8nejAXtXT5NJc7Hq+WjFG
	 lHptkJ6bzmbxhE74BejsE3h2Pt0Gmz0vIHCYHB4At5zNWK/5PmMizlrwczFprlAz5cHwa
	 A/e+DZvsn1y39WSzD5a4693f9zLpXLNAhRrNGEZdwK6ezLbokcpw0I9LXSc3+CMiCOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797468824;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0qyqQ2t9VF+wO6Nugv+3qrhev3OfGyoXvx26LWSbv+E=;
	b=flvt00Nf9Q6kq7s8EFkbPzgw7iOKq10VdnY+hHJeGIg5dOmDPMAyzCUJA94V1lbPuS4n
	 KCv33/w/yWvnswDGXCdHPXOAxqOzpd8a7X2U8jywqY8le2mREzKrpyK+STr1PwJNFobP9
	 7CmFsHaT32TYjeSlNSK68SQiHEQsx/TTYyk0cIQn8Xqoi8QdQnp36Bll1oNF8JaDKEqRB
	 TSTOjuFSl2c+uzk5j4Evzx+12xDh2KKI/WPdIVWgLzXNxh4rJUuFtOSW21lKG5dOqPDI/
	 q+ZQwWD64TuZ0zkfD46xj9ZAX1o+jQ8bgUH5cKabn/rBMbYenadzuKGLxb8WUvNZiSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4712D1F00936;
	Thu, 17 Dec 2026 00:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468824;
	bh=0qyqQ2t9VF+wO6Nugv+3qrhev3OfGyoXvx26LWSbv+E=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iZiFwFMpWC7awUkEVJ6LlnP7AOkzIAweMm5gbovn9HjKTfPYCHi+/qzKnHeyaor7C
	 D18b0O/1HUjSO+0a6n159W8ziOw1oU3hOT4qJZGuSXA9WnpPrj0MLaT8Mp/lrrCOUC
	 zD/Z7hRf7Bjp9FPOH7IGmjQzBLc3kuDjj5JyaQ35rLCxuXXseQKL0+bR2SRRoU/ADr
	 62dYzKOWakFNaUdDmIwkMB/Dz90pKBFftoagmNCB3zMkhA5mg6ZecEQ5VcKoLhSdsO
	 oYZGM4fR6m83lNT4ZAUDtufhri8L+tccIwAo3QA3f3Ie0rFI3pfhI6TBiUEp9Z5VDQ
	 7jgi1qL7LMYMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9641C549BE;
	Thu, 17 Dec 2026 00:53:43 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 16 Dec 2026 18:53:42 -0600
Subject: [PATCH] isofs: Unmap the zisofs output page with the address from
 kmap
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-kbug-l2571-v1-1-b206517e3085@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAJYyI2sC/yXMTQ5AMBBA4avIrDUxjbaJq4iFn1GDIC0iadxds
 fwW7wXw5Jg8FEkARyd7XpcITBNoh3qxJLiLBplJjRK1mJrDilkqg0LpHJXKDZleQww2Rz1f36y
 sfvujGand3wPc9wPT9DapbgAAAA==
X-Change-ID: 20261216-kbug-l2571-56415547e7f6
To: Jan Kara <jack@suse.cz>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 linux-fsdevel@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797468823; l=3419;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=X/iCLDxcyv4pZZ5gBMYK4RdFwZdYGG4LB6WHXIhtfJ0=;
 b=JSUVAMorrej6tn/JRowknXqsKC31dh86S2hBYbBpu8Um713hvkxfdEbCeShp+xf0vbP/HhWDF
 1aXA6ts5FYiB1+bzpWwgbT9AzrmFvvle/wEdQkyFMee8Mi1MXCCOs1O
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

zisofs_uncompress_block() keeps the kmap_local_folio() address only in
stream.next_out, which zlib advances. Once a page is full, next_out
points past the mapped page and is passed to kunmap_local(). On a
32-bit HIGHMEM kernel, kunmap_local() then warns and the mapping is not
released, so reading a zisofs file gives:

  WARNING: mm/highmem.c:623 at kunmap_local_indexed+0x124/0x160, CPU#0: init/1
  Call Trace:
   zisofs_read_folio+0x984/0xaf4
   read_pages+0x154/0x1e8
   page_cache_ra_unbounded+0xff/0x19c
   [...]
  DEBUG_LOCKS_WARN_ON(current->kmap_ctrl.idx)
  WARNING: include/linux/highmem-internal.h:17 at do_int80_syscall_32+0x2d8/0x448, CPU#0: init/1

A full sink page is also passed to kunmap_local(), though it
was never mapped.

Remember the mapped address in a local variable and unmap that. It is
NULL for the sink page, so that case needs no special check.

Found by a static analysis tool.

Fixes: 5bb6ce3aeb02 ("fs/isofs: replace kmap() with kmap_local_page()")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Boot-tested on i386 (HIGHMEM4G) in QEMU: reading a zisofs file gives the two warnings above without the patch and none with it; the file contents are identical.

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/isofs/compress.o; no
  new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/isofs/compress.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/fs/isofs/compress.c b/fs/isofs/compress.c
index 2d23abaeb874..ecd6ddc168ca 100644
--- a/fs/isofs/compress.c
+++ b/fs/isofs/compress.c
@@ -47,6 +47,7 @@ static loff_t zisofs_uncompress_block(struct inode *inode, loff_t block_start,
 	unsigned int bufshift = ISOFS_BUFFER_BITS(inode);
 	unsigned int bufmask = bufsize - 1;
 	int i, block_size = block_end - block_start;
+	void *kaddr = NULL;
 	z_stream stream = { .total_out = 0,
 			    .avail_in = 0,
 			    .avail_out = 0, };
@@ -124,7 +125,8 @@ static loff_t zisofs_uncompress_block(struct inode *inode, loff_t block_start,
 
 		if (!stream.avail_out) {
 			if (folio) {
-				stream.next_out = kmap_local_folio(folio, poffset);
+				kaddr = kmap_local_folio(folio, poffset);
+				stream.next_out = kaddr;
 				stream.avail_out = folio_size(folio) - poffset;
 				poffset = 0;
 			} else {
@@ -179,9 +181,9 @@ static loff_t zisofs_uncompress_block(struct inode *inode, loff_t block_start,
 				flush_dcache_folio(folio);
 				folio_mark_uptodate(folio);
 			}
-			if (stream.next_out != (unsigned char *)zisofs_sink_page) {
-				kunmap_local(stream.next_out);
-				stream.next_out = NULL;
+			if (kaddr) {
+				kunmap_local(kaddr);
+				kaddr = NULL;
 			}
 			curpage++;
 		}
@@ -190,8 +192,8 @@ static loff_t zisofs_uncompress_block(struct inode *inode, loff_t block_start,
 	}
 inflate_out:
 	zlib_inflateEnd(&stream);
-	if (stream.next_out && stream.next_out != (unsigned char *)zisofs_sink_page)
-		kunmap_local(stream.next_out);
+	if (kaddr)
+		kunmap_local(kaddr);
 
 z_eio:
 	mutex_unlock(&zisofs_zlib_lock);

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261216-kbug-l2571-56415547e7f6

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


