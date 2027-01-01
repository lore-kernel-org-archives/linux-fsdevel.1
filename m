Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821794;
	b=5Lh/er51a9m4yOWTF0T7Z8g1TMAA1K+B14sb/8WSFzTfMv6hYbYXp33A+mMglVkKgFl4
	 01Q9LkSwVzJYO3p3xJy6TfkrA8eGoNHKJUNBwxBVZUZ9/oKIebStagd2X0sIyKfcbgNVo
	 ZObTdfK9vxH5jNzqmIZ8BWXFt+svN7HfLtgBp0lVTXB8ilnvjFZIl0D+R347zvNxEbt0M
	 9AbBiDtU0R5EWQuvAnfMDyrPEC5mQZdgk3JHTW42JSxYo1su8qd1Xcyuq8/oExJSSCJ/7
	 qjG96KiKLOF0tWucbpAY84F+HHEln7ebvrUw/7F7qZAU1xgPLA8sQiOC17znBldR8Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W34Le+fAkKOVr+9Zyr7x8CSg4E3k34xRwuDhxjlbdAI=;
	b=gKcPMQxY/x7BR06+IgLkR7yd+h2HHqClCGM6M0kRYzg0Et+oSTWa10smaGeFjKX3rx2Z
	 uiSeCAe4OAvKbHr8R2r0t2B6ViTYJl+OxY5/dErVOCNHhib9bpocEnbnfiozlvrpLY/dK
	 sJnIpcPnsfj5L4AVmQ55yWVbE6Uq1SOoAMwW2HI114XH4VZCjCX4FHpYOx62WfhqhuBYe
	 V3obM8pRltnUBjiqUfYCMNjMPDyjXxLypRnp7UJuO4rWpysBR9qwRrxSoHgQnTy4twHdu
	 6IUCXJc8bnnGTKSf/JHRe/GWLbExiS18eAA18R9quz9NM992SUtkKeyV9FUJ9AlLUDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZE5Z2cE;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1B5606A696
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 16:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1B5606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZE5Z2cE
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so7038467f8f.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 08:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821793; x=1799426593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W34Le+fAkKOVr+9Zyr7x8CSg4E3k34xRwuDhxjlbdAI=;
        b=VZE5Z2cEz4v7MPuWt2di3YS5a9im50Q2GnMHW7n6UdDGAOgULSYT5b6IW84ZOoaiij
         MPOOwKGMxXK0dzLQeMlo6eqlzTqk80kKals6/e3LVTw6Ze8a3yltjpme1dWxV1uE3N1N
         3RTEuXb0BsUSF0LZY6udsRNZz4+tsBiy0+N36+A01txh7cqbX3yQCLhnD/mAx+HtsQ+t
         ss7n2GXXyhzfEXdOYNrNRRnkvJUehw6ZeSTftRUv97gESpkp6wTFLQZFToRI8kEB2f74
         VA/wwXAwZ7Q3i2TyXvFLN84fXVl/AfV8DwKmjHh2w5Oi7YJuZj1Ulkkd8JQgXVKPDmjX
         doBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821793; x=1799426593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W34Le+fAkKOVr+9Zyr7x8CSg4E3k34xRwuDhxjlbdAI=;
        b=Xk6zVVaZvLRagEoIGbndvsCmFGVHZV/vYClHDWMfZ/t3GPKnvjfbLbs2aYDlElUNQu
         wQwHMSdw8Tzusbv91gQRAe5+5sTSp0gpgsdHGaNH4aScGRkfrn9BKiJb3v1GGwZehP9w
         qystG0DYXhemYC5WNWKEfE2MhQAFS1eFnGDy0IGCkCennxoEOsgi4Kpe7aT6Sm8cN8TJ
         ZlOZHhzPkFyySgLZqYNk7EoqCyoA8ihe/smsEYD2aon6IqKOVgEKZ+wo6Rqr7c6g1S7X
         2h9MVtVybCgZYeD2A8sHjXQWY0ZRZPqCT2aXWETSKj7f0DGsq6MyHKekx+ODNDFHau+D
         M90Q==
X-Forwarded-Encrypted: i=1; AL+hErEMNFqtQKxX4Rht5eyxgY8ByeHWsrFxkp62M+4oFqNyD54tUghnHqVj2iU2EJ3Co05t0NnjZN+xBZotvECa@vger.kernel.org
X-Gm-Message-State: AB4q+uEISIUZzcksDbUoGLq0MVxe2f+6ZqlZpiYA0YblIlctK/M3WMhq
	366rHa2hORCHLxjKkd5xq+p6L5Nahi5R7gHBuq+3mSgcTBEUzWQ1DDiC
X-Gm-Gg: AZFdTZdivK3ZPqQHDYuogtwguPlkAgT2K3KF/OaZR/dxg4E+11eK1g6p6OYkj/5W+JH
	+JS+UPGtdZbkO48p1FeTD7liu+CJ09SD4WwSQKBxvVyROgrKTgaB3w1OGKR/kPfTUB5p9AHh8mi
	V0kniscTEh3BWDxPSMqdT/6rt+Wb/+Lx06tc1qZ+XU0V5JrVVH7aBuD8aY9hA9yTTYbip+8xvnn
	KrIWwy2jXO/S9cY/4pant61EhPqGBVDh5Jygg0MrcGmW41+GrJgJai9eBg4uSbX8zwDxY7LDMkR
	aOzkIboRfjzbcXQqio4XKvWl2udOPC6gaRDGptsNcZQXphMDRtvawt/LkTs7bQnOEKwwFDJ58Jb
	7iAS0z1cDoDF3l5mYWF5ozZke8LrazXaSDdSVbsbTVOKiqehYjrOAmgVpJU2w4d/pbUl5QSd4Ck
	4np/Xdy+cY+narHAsXGzg0DVVJM/6eSJGanmxqLIx/9m7z/eR78dnCx9plCnAsceWYEXVUBvLBT
	7/9LxMEuz9B9gWbOeCaWeONYXzMeLaZTMszSNEDTnxaSCQK/eJoJ3Y8YURQLtOqRoqwryhdLHAf
	HFz+DYwq0dcHP1IXgvJFwpAU/zVqX6TCULkNPEWDcFhWGYRX9oJrbYmgWnY/wLI=
X-Received: by 2002:a05:6000:240f:b0:4f1:5c53:aceb with SMTP id ffacd0b85a97d-4f15c53af0cmr35294038f8f.44.1798821792663;
        Fri, 01 Jan 2027 08:43:12 -0800 (PST)
Received: from LENOVO.localdomain ([185.81.140.122])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm59811226f8f.18.2027.01.01.08.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:43:12 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Jingbo Fan <fanjingbo1@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] ext4: zero stale pagecache data over a hole when zeroing the EOF block
Date: Fri,  1 Jan 2027 18:43:04 +0200
Message-ID: <20270101164304.472307-3-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101164304.472307-1-karimjobeily@gmail.com>
References: <20270101164304.472307-1-karimjobeily@gmail.com>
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

When a file grows, ext4_block_zero_eof() zeroes the part of the old EOF
block that lies beyond EOF. If that block is a hole or a clean
unwritten block, ext4_load_tail_bh() returns NULL and nothing is done,
as there is nothing to zero on disk.

With blocksize < PAGE_SIZE the folio can still hold data in that range:
a store through a shared mapping beyond EOF can land in any block of
the folio that straddles EOF, and a later truncate can move EOF into
such a block without allocating it. pagecache_isize_extended() only
zeroes up to the new EOF, so the rest of that block keeps the stale
data. The next size extension makes it file content, and it reaches
the disk once the block is allocated:

	pwrite(fd, buf, 1000, 0);		/* 1k blocksize */
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	memset(p + 1000, 0xee, 3096);
	munmap(p, 4096);
	ftruncate(fd, 3500);
	ftruncate(fd, 8192);
	pread(fd, buf, 4096, 0);

Bytes 3500..4095 read back as 0xee instead of zeroes. The same happens
when the second extension is a write or fallocate() beyond EOF.

Zero the range in the folio in that case. Nothing has to be written,
so the buffer is left alone and did_zero is not set.

Found with a randomized file operation tester that compares every read
with an in-memory model and stores data beyond EOF through mmap, run
on User Mode Linux; the sequence above was reduced from its failures.
An AI coding assistant (Claude) was used to write the tester, to
analyse the failures and to prepare this patch.

Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
No Fixes tag: I could not pin this on one commit.

"[PATCH -v2 27/32] ext4: zero dirty EOF folio tail before raising i_size
in ext4_setattr()" (20261119191719.1943298-28-tytso@mit.edu) zeroes the
folio from the old to the new EOF in ext4_truncate_up(). That is the
same folio, but not this case: here the stale data lies beyond the new
EOF of the first extension, in a block that is a hole, and it is the
next extension that exposes it. The two do not conflict as far as I can
see; I have not tested them together.

Not covered: inodes on the iomap buffered path (buffered_iomap).
ext4_block_iomap_zero_range() ends in iomap_zero_range(), which skips
holes in the same way, and the sequence above still fails there. The
other place to do this would be pagecache_isize_extended(), whose
zeroing sits behind the early return for a block that ends at a page
boundary; that would cover both paths. Tell me which you prefer and I
will send it.

 fs/ext4/inode.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b001..69c2d8872 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4740,9 +4740,11 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_set_aops);
  *
  * Return the loaded bh if it actually needs zeroing - in written, dirty
  * unwritten, or delalloc state. Return NULL if it's clean (i.e., a hole or
- * a clean unwritten block).
+ * a clean unwritten block). In that case the range is zeroed here in the
+ * folio, if it is uptodate, and nothing needs to be written.
  */
-static struct buffer_head *ext4_load_tail_bh(struct inode *inode, loff_t from)
+static struct buffer_head *ext4_load_tail_bh(struct inode *inode, loff_t from,
+					     loff_t length)
 {
 	unsigned int offset, blocksize, pos;
 	ext4_lblk_t iblock;
@@ -4783,13 +4785,18 @@ static struct buffer_head *ext4_load_tail_bh(struct inode *inode, loff_t from)
 		if (err < 0)
 			goto unlock;
 		/*
-		 * It's a hole or a clean unwritten block - nothing to do.
-		 * Note that a lookup-only get_block (without
+		 * It's a hole or a clean unwritten block - nothing to do on
+		 * disk. Note that a lookup-only get_block (without
 		 * EXT4_GET_BLOCKS_CREATE) never sets BH_Mapped for clean
 		 * unwritten extents.
+		 *
+		 * The folio can still hold data in this range that was
+		 * stored through mmap beyond EOF, so zero it in memory.
 		 */
 		if (!buffer_mapped(bh)) {
 			BUFFER_TRACE(bh, "still unmapped");
+			if (folio_test_uptodate(folio))
+				folio_zero_range(folio, offset, length);
 			goto unlock;
 		}
 	}
@@ -4818,7 +4825,7 @@ static int ext4_block_do_zero_range(struct inode *inode, loff_t from,
 	struct buffer_head *bh;
 	struct folio *folio;
 
-	bh = ext4_load_tail_bh(inode, from);
+	bh = ext4_load_tail_bh(inode, from, length);
 	if (IS_ERR_OR_NULL(bh))
 		return PTR_ERR_OR_ZERO(bh);
 
@@ -4849,7 +4856,7 @@ static int ext4_block_journalled_zero_range(struct inode *inode, loff_t from,
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
 
-	bh = ext4_load_tail_bh(inode, from);
+	bh = ext4_load_tail_bh(inode, from, length);
 	if (IS_ERR_OR_NULL(bh)) {
 		err = PTR_ERR_OR_ZERO(bh);
 		goto out_handle;
-- 
2.43.0

