Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903853;
	b=Fz+6XbG6F3Sz/FiJOnk6zrSkFciWgBIS4trbDqhu7quaad2hliXipJy2RUQXtLfHLwiO
	 XY67fLQxpQ4KOYnKULY4qMAqhwvICZSsbGA4ocWxgEzDsG+26ri+MWNbWmIjRieeZPoJS
	 KBQ9yj+v4S1b/2m9+C+9ph5tbQ9kCqOtxOo4O36m1BkdZzL3CHEmFk/0lJIprORLibb4r
	 Cphyf8RBEIvD0aj3EXn6dC9YjS0mru41aKl/wH55kKE8GA9EcfZXnIT0p6MoYN3GD16nQ
	 Nbw4hIkf9f/IG/CQRwg12lZ6oBl4YwOXX/CIs9fGpcKYumZzUWQT7NoUUtj4RYQB78g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903853;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=cxrK1RIwic1WtTmV0Az4R+TjEELF6mt1Kj1o7YCA3yU=;
	b=WEPuFMl25j8jJkqF0O/sBvDUOw6YrjHCyTW/YBum601DIjfT3ZMfsSnPl+EW1v0MiViv
	 kFKVtIBnHcCGJCHRMkGI84S8L2CXL6yoVeno2kGs4VfhdHNFFUgBY/bOihk0aYLRRIaZc
	 1HpLgB9HTFR2iA2jk+8Y8pLnakpehkvtqQ6WdoU2zqwTUQ5aaef1aC0uJM3P6UZN/m6RW
	 WzGrLma/Low0D2uP8vpyn0VjtOtdVIf20vcHAXO8YpNyUbPL10gf5JF48oIXbyhhxXwO7
	 Em3ABHsIpTbQX7zUHNyq+qNCy9PFGdDomRDUHMABSkjdIX2vYXhDj2ONbe36b3yyZdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibdE3GpC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0C960A5BEB;
	Sat,  2 Jan 2027 15:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibdE3GpC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903853;
	b=DMK0Y/zSlkAo+sKdlMXIEcnJm4m6VLw/rJ+RqnGHcqlKjfmhzOkrHuN+nevLbgtjTCPH
	 3WinsltOybVFG6O3a72gFchixFa6SO4t0PFmQu46v+shjwh7HS18ZzqwBvIvb3ky2ydO5
	 P2y3+09OIZgxFmLSI+PpGizpi8vKCISAsHezToOehBVAMPsWwFGS/KjOW4MXYZqh6ilvC
	 zgslz/JfOWauxmSQ0nW3BCOp0TbBx7xZRe6qK5QYV9rBSDgO64WIuGWZsE2KcvKx1VHXy
	 emGYYPVYZ+sKIWhUPxUGstVcibIM0SsebP3zdsMG7a0W1zz22FJFNruoJeqIJruVFlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903853;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cxrK1RIwic1WtTmV0Az4R+TjEELF6mt1Kj1o7YCA3yU=;
	b=2xeNGp+1zvchv9Scd9Jt6kJAImVf8RZbfir53xi8+UCvv3ZNVSbFkC3gsW/za0Hk9FwX
	 tzyvig/hI7FywFyDKe8RZ82+gyOAyDxiHj991TWecAGtNG+ga0LjerjtW5lRhPbYxkrE2
	 KsXoANrcDGCZbofEl8QstY9hdiKD633VJMjfap9pf5tTgaSxWm2YwDoVO5xHQk3sP/XDD
	 7u9qUEnZQHUgu8zKii+8seKAnLcWbN+so2X6PPPDtA7Ppuhdan/e26Cv4PgvUvlSyu/+0
	 WwBe/JGqLIaJdknSG4pdIL2Ymvma8unvOInO6UJIZdh31TOWkQQ8WTVkp1JJHH7xSlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 229491F000D0;
	Sat,  2 Jan 2027 15:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903853;
	bh=cxrK1RIwic1WtTmV0Az4R+TjEELF6mt1Kj1o7YCA3yU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ibdE3GpCTJnt1G8QNId2VY5OSe0371PvbLVfMCLmjBteFV8lhlrytBpFptQXTgj23
	 UmNN4S94iLg1ru0YmKTEVv108Z1eTY8lgttJTKUTXDhjJx7KHkwahYdLb9rIy8GQGY
	 jqYQgLm6bdEPyBL/jIBXj1GxrbMcWdGRNrDRdXKxX6exG9hw4I7//d3Yz2fvhMFNMP
	 lxL3bG1xL4fCmfnhAws1BDHzBI5KlapRD2fKNHP4dn9LbK3HeCSov28pWJ/xQkrIAE
	 /w14kUa2rFSsP94wCaUKbTxnm2d5YGB9RR/yOsvpqhfWLtODU1CtFK4efY5hmuxVpd
	 3M2KVUDWlgYrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9618959634;
	Sat,  2 Jan 2027 15:30:51 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:30:52 +0000
Subject: [PATCH 7.3.y 07/11] exfat: don't map EXFAT_EOF_CLUSTER as a
 physical cluster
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
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-exfat-data-loss-7-3-y-v1-7-8acfe1496b50@gmail.com>
References: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
In-Reply-To: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
To: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Sasha Levin <sashal@kernel.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Chi Zhiling <chizhiling@kylinos.cn>, 
 Youling Tang <tangyouling@kylinos.cn>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Christian Brauner <brauner@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, exfat@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903848; l=3627;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=vv5RmM38nmot/WFegzRDr3xaHLhEjwPgN710A8FBWU4=;
 b=k7R0nSGevdAKcC7AXnJBd6kmiIaBZVxLwo7S1kHGuHkEIdrt4nugp5lYDIX8WjPp3ffJ2s+E0
 jiBT9cqH0bDDlOU6MYmuGWHcy5TfNOPWWe7m9YE7JpvFdJ6lgf6j+jP
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Youling Tang <tangyouling@kylinos.cn>

commit cce7ec5667c54fa043cb4bb93b529c94d9c3e521 upstream.

exfat_map_cluster() reports a hole by returning success with
*clu == EXFAT_EOF_CLUSTER for !create.  __exfat_iomap_begin() does not
check that sentinel and converts it into a physical address far beyond
the device.  A writeback that races with the i_size/i_blocks window in
exfat_cont_expand() can hit this: the writeback submits a bio past the
end of the device, and fsync() or msync() returns -EIO.  If the
resulting iomap length is zero, iomap_add_to_ioend() can loop on a
zero-length bio and hang a concurrent truncate.

When a range starts before the end of the cluster chain but extends past
it, exfat_map_cluster() returns the sentinel for the whole range.  Make
it map the valid prefix in that case, and return the sentinel only if
the whole range is beyond the chain:

    offset         chain end       offset+len
      |--- prefix ----|--- tail ---|
      |== allocated ==|
            MAPPED         HOLE

Reporting the whole straddling range as a hole instead would skip
valid dirty data.

Report the remaining range as a hole instead of turning the sentinel
into an address, matching the old exfat_get_block() behavior.

Fixes: 82a81a7352bc ("exfat: add iomap buffered I/O support")
Cc: stable@vger.kernel.org
Signed-off-by: Youling Tang <tangyouling@kylinos.cn>
Reviewed-by: Chi Zhiling <chizhiling@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/inode.c | 15 ++++++++++++---
 fs/exfat/iomap.c | 12 ++++++++++++
 2 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/fs/exfat/inode.c b/fs/exfat/inode.c
index 87aed329c..8011c08e1 100644
--- a/fs/exfat/inode.c
+++ b/fs/exfat/inode.c
@@ -135,6 +135,9 @@ void exfat_sync_inode(struct inode *inode)
  * Input: inode, (logical) clu_offset, target allocation area
  * Output: errcode, cluster number
  * *clu = (~0), if it's unable to allocate a new cluster
+ *
+ * For !create, *count is limited to the part of the range backed by the
+ * cluster chain; the caller reports the remainder as a hole.
  */
 int exfat_map_cluster(struct inode *inode, unsigned int clu_offset,
 		unsigned int *clu, unsigned int *count, int create,
@@ -154,9 +157,15 @@ int exfat_map_cluster(struct inode *inode, unsigned int clu_offset,
 	    *count > num_clusters - clu_offset)
 		num_to_be_allocated = clu_offset + *count - num_clusters;
 
-	if (!create && (num_to_be_allocated > 0)) {
-		*clu = EXFAT_EOF_CLUSTER;
-		return 0;
+	if (!create && num_to_be_allocated > 0) {
+		if (clu_offset >= num_clusters) {
+			*clu = EXFAT_EOF_CLUSTER;
+			return 0;
+		}
+
+		/* Range straddles the chain end: map the valid prefix only. */
+		*count = num_clusters - clu_offset;
+		num_to_be_allocated = 0;
 	}
 
 	*clu = last_clu = ei->start_clu;
diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
index 55d6819e2..66c9d89eb 100644
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@ -90,6 +90,18 @@ static int __exfat_iomap_begin(struct inode *inode, loff_t offset, loff_t length
 	if (err)
 		goto out;
 
+	/*
+	 * exfat_map_cluster() can return EXFAT_EOF_CLUSTER when racing with
+	 * exfat_cont_expand().  Report it as a hole.
+	 */
+	if (!may_alloc && cluster == EXFAT_EOF_CLUSTER) {
+		iomap->type = IOMAP_HOLE;
+		iomap->addr = IOMAP_NULL_ADDR;
+		iomap->offset = offset;
+		iomap->length = length;
+		goto out;
+	}
+
 	cluster_offset = exfat_cluster_offset(sbi, offset);
 	cluster_length = exfat_cluster_to_bytes(sbi, num_clusters);
 

-- 
2.98.0


