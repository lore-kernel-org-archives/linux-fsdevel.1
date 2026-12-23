Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066304;
	b=dAyTmVdQGFrhRWdDZCS9ZJd/QAOqaS+7Sy4DlmgZlaJLRe4RmgEB8Bd39qhKarige+cY
	 QICtrFQ7XviIW31O6VHvnzihfIhPSmQr2SQG8BTkqm53LoINXlzp7vHstjuWYX+97szW4
	 IVxgyLx7vAaT6rU9BRvML0KCFgy34LD6LZ+MdRF6/86JThMSOc6H2txlW/cE9jb4+4oyy
	 OOMwIRLv2IV4YASD0Su/CXtRuVFmdvfvuJ7nLPCy5N+7vu2dn9fQi81DLxkhsIzfcNjcU
	 x57Sh1MNErNH4qKMJR6D0aCat7R9kTx7Qpf0FlWvqKuVbY48Z7UUX0BUVk8h7vm+Hbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BuubxigLNgmViMMwguEFyP/cgJ2X1lfZNOBQ/zv/h+s=;
	b=3pes8pS/zM75pr9g/YE1xgzvg5lL0sSQJrqaHzLZ1vgBvwrErp/JikrU6CFaikGQb8Xk
	 GjVKPIJe5ayjvlSlRt1XZJ64tnCtSVy/aM8zlpuTaPaSnrW4HwN+L7sOYFukBr1mEVEh6
	 jPB6l9w4yG/tzimZwlSgokrLbWSQgtIBN81YwarDv1S30UnA7/RYxaB9ashpOjX9XgzWT
	 kgVpGs4S5/nsnZHvyroXO8dUImzrW9NFdeF4b4DbTglbG6UBSWcNTpy/0UccLYoTWIF5S
	 B5/YMvJglMPgDJPp15cBLsFRa1jIMx7INDrEi2e5e6bt5Tk07eraKf7yNWVmkQP211g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+eI0IYn;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D467C606A33B
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 22:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D467C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+eI0IYn
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952e98a9400so244884385a.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066303; x=1798671103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BuubxigLNgmViMMwguEFyP/cgJ2X1lfZNOBQ/zv/h+s=;
        b=C+eI0IYndY3fhcNwKgv+wzncoVTUd6sYAKbTQMi2aQAWXGE+9izd/aivV42ZMNxKwe
         C/+2TTvoHcYBV1RFFNAdcRxgo29dZkuPo5IgHa6olj6H9YsFJzMWAiELrqE1YMDR+Z0/
         CZPZvKyav+CV7+69k/Bh/b8vZEApA17VGY2EhaNvPopoA6ICLMJiDCcv0iw55gByUWFX
         00oQUpR3Mj2W9qbRYWTm0sZqFf6fHrJMr5XtcAnhe1j/WrZLCghuyb9kXhuOJTJphF3s
         lKOg8hC63d13zHl26XVS6ejkYFthquyC6+8ijxyaHMSHFbiTWgb3y/Gt4tktrqIzVxZB
         +Gdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066303; x=1798671103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BuubxigLNgmViMMwguEFyP/cgJ2X1lfZNOBQ/zv/h+s=;
        b=hrTa9+I8RVa1e+tbQL3647lBY8J3qDH9EoLjKLku6d2Vq5KXb/nVkDIGhfXogrEaY7
         04tSUj/gs8Q96zRJDsZpJlram+TJrDPg6iIE5lwbyXZaZXdAToZu98eTb9HTr8Rp3ujO
         MAMGASXcHqXuoQ9k7ycxmRRWo+B8j5ym/4CJ8euoL/zQpkDeKyr9rQw8KFlJBbWNTCAB
         icNqPp1dowAQ/9dlxgfKK0gt+SG0XwLTYvW2SKj7e8w+nUkJ9dUtRUqFrzEzbvTVpHa8
         t6RPq2tUspdo4mQn0OP/TSnx/rsb6qkL4/TqufZ97mEFLjdfsuXJ58P3GAo5LM1Mo15q
         5S8A==
X-Forwarded-Encrypted: i=1; AL+hErFAfu+EVTcFsCgWgRaxuxiG1TOXdJshQFbyodxs/eRKwT7VNrM1eqWwq1DrJj5cR/fGMrhkyIkmKrAoEnz0@vger.kernel.org
X-Gm-Message-State: AB4q+uEhsne4taeTqWDlpGKfvdiL0bU7atJGUsU8kdqxxoPf+RdkW1is
	bZm44kyI84rHV9idwr+TvXnk/lYRT5sfSyi4uXhG+J1oDfXDTj/NrQhP
X-Gm-Gg: AZFdTZfgtq0t1nY/eQ9Cd3YsYHSjBIddmymPTvHaTxErXGSJ6Ycol+ZEEi9YIGvtvLx
	/CdsSUfRvoB0BEUkkuZ+me/zj3JXSUUxQgbWReI3uFGbtz8QuMcx7HAbpgHNowdE6DZri9qkgSt
	IJmLA3zqsyoYFeJOqzsuMkdkNjiLO0rhq0hW5IOD4TyCVDCZxaQJleeEnvhk1LMCflw0R1wz9Ti
	3oEVdn+HSBiFvgz2ZIDPN3KhPl4XwcGWtDlRNStR8IC1rpm279ybxIDzumsDaVFgQlgKo67bNg5
	NKCQLeFjXbPolgvuYrJ2/1TTRNT1jXgQbMohDbT/OJneVDABteZUo9xAXoWcpKzuL57lgO6AXJ4
	PyS4EppS8JYQH9g2Ff53APnuGKJWQkz4pSZFHKzTbMkbhUany0G+4kwmzJhjUwwOuHnFOrssuYs
	rkd5dPTRqn1owxNGHrVguXRtAfR4EtRs3EKE8aNy1ERsvL1Ehyc4GH10S+kidMgYW3MPbHExjXq
	iMg9HnFVa+JHJpDI5qQEg9QX2RUtO7DxqFl5OBkxW8PHLE9klA6agIKVpBTUhgeW0i6v673NgeJ
	JQahZ0VonxTt7vJlU6fWh4VcnhM2DmkNMwj/oK5GNElfNxfta9AR+Yn6VsTmYJGHLV6HqH3npWh
	NMVU1bPZjSPWo7Cel4ebhdDu39A==
X-Received: by 2002:a05:620a:c41:b0:93e:c12c:9dc4 with SMTP id af79cd13be357-9562c5d1a25mr1341406685a.68.1798066302776;
        Wed, 23 Dec 2026 14:51:42 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm755890785a.0.2026.12.23.14.51.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:42 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 07/10] qnx6: fix 32-bit directory page offset arithmetic
Date: Thu, 24 Dec 2026 01:51:18 +0300
Message-ID: <20261223225121.304-8-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

last_entry() stores inode->i_size in unsigned long and computes the
page offset with a 32-bit shift, so the last valid byte count truncates
once a directory reaches 4 GiB on 32-bit kernels.  qnx6_readdir() also
computes ctx->pos = (n + 1) << PAGE_SHIFT in 32-bit arithmetic.

qnx6_iget() assigns the unsigned 64-bit on-disk di_size directly to
loff_t i_size, so a crafted inode can make i_size negative.  A positive
directory size above the 32-bit page-cache limit also makes dir_pages()
truncate the page count, and the block mapper takes a sector_t logical
block number through an unsigned parameter.  Validate the tree depth
before shifting, widen qnx6_block_map() to u64, and bound directory sizes
by both MAX_LFS_FILESIZE and the block-tree capacity in qnx6_iget().

In qnx6_readdir(), check the unrounded ctx->pos against i_size before
aligning it down so a failed last-page read cannot make the next call
retry the same page.  Use u64 for the page offset, reject non-positive
directory sizes before the subtraction, and bound page_nr so the shift
cannot overflow.  Check for a non-positive size in qnx6_find_ino()
before computing dir_pages(), and clamp the readdir error position to
i_size.  Cast n to loff_t before shifting ctx->pos in qnx6_readdir().
Set s_maxbytes to MAX_LFS_FILESIZE so large directory offsets remain
seekable, and release the active superblock buffer through sbi->sb_buf
on qnx6_fill_super() error paths so a rejected root directory inode
cannot release the inactive buffer twice or leak the active one.

The oversized-name diagnostic in qnx6_dir_longfilename() printed
lf->lf_fname with an unbounded %s before validating its length; drop
the name from that debug message and keep the numeric error.

Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/qnx6/dir.c   | 25 +++++++++++++++------
 fs/qnx6/inode.c | 60 ++++++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 72 insertions(+), 13 deletions(-)

diff --git a/fs/qnx6/dir.c b/fs/qnx6/dir.c
index 56bbaffe4b44..4c3e1d15d0f5 100644
--- a/fs/qnx6/dir.c
+++ b/fs/qnx6/dir.c
@@ -38,8 +38,13 @@ static void *qnx6_get_folio(struct inode *dir, unsigned long n,
 
 static unsigned last_entry(struct inode *inode, unsigned long page_nr)
 {
-	unsigned long last_byte = inode->i_size;
-	last_byte -= page_nr << PAGE_SHIFT;
+	u64 last_byte;
+
+	if (inode->i_size <= 0)
+		return 0;
+	if (page_nr >= ((u64)inode->i_size + PAGE_SIZE - 1) >> PAGE_SHIFT)
+		return 0;
+	last_byte = (u64)inode->i_size - ((u64)page_nr << PAGE_SHIFT);
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte / QNX6_DIR_ENTRY_SIZE;
@@ -89,7 +94,6 @@ static int qnx6_dir_longfilename(struct inode *inode,
 	lf_size = fs16_to_cpu(sbi, lf->lf_size);
 
 	if (lf_size > QNX6_LONG_NAME_MAX) {
-		pr_debug("file %s\n", lf->lf_fname);
 		pr_err("Filename too long (%i)\n", lf_size);
 		folio_release_kmap(folio, lf);
 		return 0;
@@ -119,14 +123,15 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 	struct super_block *s = inode->i_sb;
 	struct qnx6_sb_info *sbi = QNX6_SB(s);
 	loff_t pos = ctx->pos & ~(QNX6_DIR_ENTRY_SIZE - 1);
-	unsigned long npages = dir_pages(inode);
+	unsigned long npages;
 	unsigned long n = pos >> PAGE_SHIFT;
 	unsigned offset = (pos & ~PAGE_MASK) / QNX6_DIR_ENTRY_SIZE;
 	bool done = false;
 
-	ctx->pos = pos;
 	if (ctx->pos >= inode->i_size)
 		return 0;
+	ctx->pos = pos;
+	npages = dir_pages(inode);
 
 	for ( ; !done && n < npages; n++, offset = 0) {
 		struct qnx6_dir_entry *de;
@@ -136,7 +141,10 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 
 		if (IS_ERR(kaddr)) {
 			pr_err("%s(): read failed\n", __func__);
-			ctx->pos = (n + 1) << PAGE_SHIFT;
+			if (n + 1 < npages)
+				ctx->pos = ((loff_t)n + 1) << PAGE_SHIFT;
+			else
+				ctx->pos = inode->i_size;
 			return PTR_ERR(kaddr);
 		}
 		de = (struct qnx6_dir_entry *)kaddr + offset;
@@ -221,11 +229,14 @@ unsigned qnx6_find_ino(int len, struct inode *dir, const char *name)
 	struct qnx6_inode_info *ei = QNX6_I(dir);
 	struct folio *folio;
 	unsigned long start, n;
-	unsigned long npages = dir_pages(dir);
+	unsigned long npages;
 	unsigned ino;
 	struct qnx6_dir_entry *de;
 	struct qnx6_long_dir_entry *lde;
 
+	if (dir->i_size <= 0)
+		return 0;
+	npages = dir_pages(dir);
 	if (npages == 0)
 		return 0;
 	start = ei->i_dir_start_lookup;
diff --git a/fs/qnx6/inode.c b/fs/qnx6/inode.c
index 7df3eed5142d..bb72d3b0064f 100644
--- a/fs/qnx6/inode.c
+++ b/fs/qnx6/inode.c
@@ -68,7 +68,7 @@ static unsigned qnx6_get_devblock(struct super_block *sb, __fs32 block)
 	return fs32_to_cpu(sbi, block) + sbi->s_blks_off;
 }
 
-static unsigned qnx6_block_map(struct inode *inode, unsigned iblock);
+static unsigned int qnx6_block_map(struct inode *inode, u64 iblock);
 
 static int qnx6_get_block(struct inode *inode, sector_t iblock,
 			struct buffer_head *bh, int create)
@@ -109,7 +109,7 @@ static void qnx6_readahead(struct readahead_control *rac)
  * returns the block number for the no-th element in the tree
  * inodebits requred as there are multiple inodes in one inode block
  */
-static unsigned qnx6_block_map(struct inode *inode, unsigned no)
+static unsigned int qnx6_block_map(struct inode *inode, u64 no)
 {
 	struct super_block *s = inode->i_sb;
 	struct qnx6_sb_info *sbi = QNX6_SB(s);
@@ -117,18 +117,26 @@ static unsigned qnx6_block_map(struct inode *inode, unsigned no)
 	unsigned block = 0;
 	struct buffer_head *bh;
 	__fs32 ptr;
-	unsigned int levelptr;
+	u64 levelptr;
 	int ptrbits = sbi->s_ptrbits;
 	int bitdelta;
-	u32 mask = (1 << ptrbits) - 1;
+	u32 mask;
 	int depth = ei->di_filelevels;
 	int i;
 
+	if (ptrbits <= 0 || ptrbits >= sizeof(u32) * BITS_PER_BYTE ||
+	    depth > QNX6_PTR_MAX_LEVELS ||
+	    ptrbits * depth >= sizeof(u64) * BITS_PER_BYTE) {
+		pr_err("bad file levels %d\n", depth);
+		return 0;
+	}
+	mask = (1U << ptrbits) - 1;
 	bitdelta = ptrbits * depth;
 	levelptr = no >> bitdelta;
 
-	if (levelptr > QNX6_NO_DIRECT_POINTERS - 1) {
-		pr_err("Requested file block number (%u) too big.", no);
+	if (levelptr >= QNX6_NO_DIRECT_POINTERS) {
+		pr_err("Requested file block number (%llu) too big.",
+		       (unsigned long long)no);
 		return 0;
 	}
 
@@ -397,15 +405,20 @@ static int qnx6_fill_super(struct super_block *s, struct fs_context *fc)
 		sbi->sb_buf = bh1;
 		sbi->sb = (struct qnx6_super_block *)bh1->b_data;
 		brelse(bh2);
+		bh1 = NULL;
+		bh2 = NULL;
 		pr_info("superblock #1 active\n");
 	} else {
 		/* superblock #2 active */
 		sbi->sb_buf = bh2;
 		sbi->sb = (struct qnx6_super_block *)bh2->b_data;
 		brelse(bh1);
+		bh1 = NULL;
+		bh2 = NULL;
 		pr_info("superblock #2 active\n");
 	}
 mmi_success:
+	sbi = QNX6_SB(s);
 	/* sanity check - limit maximum indirect pointer levels */
 	if (sb1->Inode.levels > QNX6_PTR_MAX_LEVELS) {
 		pr_err("too many inode levels (max %i, sb %i)\n",
@@ -422,6 +435,7 @@ static int qnx6_fill_super(struct super_block *s, struct fs_context *fc)
 	s->s_flags |= SB_RDONLY;        /* Yup, read-only yet */
 	s->s_time_min = 0;
 	s->s_time_max = U32_MAX;
+	s->s_maxbytes = MAX_LFS_FILESIZE;
 
 	/* ease the later tree level calculations */
 	sbi = QNX6_SB(s);
@@ -465,6 +479,8 @@ static int qnx6_fill_super(struct super_block *s, struct fs_context *fc)
 out:
 	brelse(bh1);
 	brelse(bh2);
+	brelse(sbi->sb_buf);
+	sbi->sb_buf = NULL;
 outnobh:
 	kfree(qs);
 	s->s_fs_info = NULL;
@@ -550,6 +566,33 @@ struct inode *qnx6_iget(struct super_block *sb, unsigned ino)
 	i_uid_write(inode, (uid_t)fs32_to_cpu(sbi, raw_inode->di_uid));
 	i_gid_write(inode, (gid_t)fs32_to_cpu(sbi, raw_inode->di_gid));
 	inode->i_size    = fs64_to_cpu(sbi, raw_inode->di_size);
+	if (S_ISDIR(inode->i_mode)) {
+		int depth = raw_inode->di_filelevels;
+		int ptrbits = sbi->s_ptrbits;
+		int shift = ptrbits * depth;
+		int max_shift = sizeof(u64) * BITS_PER_BYTE - 4;
+		u64 max_size, limit;
+
+		if (depth > QNX6_PTR_MAX_LEVELS ||
+		    ptrbits <= 0 || ptrbits >= sizeof(u32) * BITS_PER_BYTE ||
+		    shift >= sizeof(u64) * BITS_PER_BYTE) {
+			pr_err("bad directory tree depth on dev %s: %d\n",
+			       sb->s_id, depth);
+			goto bad_size;
+		}
+		if (shift + sb->s_blocksize_bits >= max_shift)
+			max_size = U64_MAX;
+		else
+			max_size = (u64)QNX6_NO_DIRECT_POINTERS <<
+				   (shift + sb->s_blocksize_bits);
+		/* Leave room for the (i_size + 511) i_blocks rounding below. */
+		limit = min_t(u64, max_size, (u64)MAX_LFS_FILESIZE - 511);
+		if (inode->i_size < 0 || (u64)inode->i_size > limit) {
+			pr_err("bad directory size on dev %s: %lld\n",
+			       sb->s_id, inode->i_size);
+			goto bad_size;
+		}
+	}
 	inode_set_mtime(inode, fs32_to_cpu(sbi, raw_inode->di_mtime), 0);
 	inode_set_atime(inode, fs32_to_cpu(sbi, raw_inode->di_atime), 0);
 	inode_set_ctime(inode, fs32_to_cpu(sbi, raw_inode->di_ctime), 0);
@@ -577,6 +620,11 @@ struct inode *qnx6_iget(struct super_block *sb, unsigned ino)
 	folio_release_kmap(folio, raw_inode);
 	unlock_new_inode(inode);
 	return inode;
+
+bad_size:
+	folio_release_kmap(folio, raw_inode);
+	iget_failed(inode);
+	return ERR_PTR(-EIO);
 }
 
 static struct kmem_cache *qnx6_inode_cachep;
-- 
2.43.0

