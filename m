Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198203;
	b=k3NvA7OZYEJT6VyF+69VR47z7UiiWl8IMo6HCgSH1jJxg7qShGRuF5iZx6VZL0tVLa8M
	 dRYWb/461rWI1ElfhPhOmt9r4hyR58cO0yU4mBOC7e4CqCe88w2jxq4vlY2F20tv0Qc5B
	 uSABQiTO98+yK3LpNcvtk0j4lAvMC8bihGVPSjixgGfUDRdAKmio+MfGp9CERWKvzbyGX
	 pmwuWYTIeiCRUCA8avtaK6oegQJJ251sc0VbD3AbVWFsfTmvxNevrwCjej3QCVITACs15
	 2RnJo+pDkUrK/m0uzSqZnn59VxUxITf7GyHKgTPlNrtGVx6egyoi1/7uXU6BFsWjnMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198203;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=mGDnBZ20iflYVEgoaPUmLJCPI/10+iBekH6uxl7dDGU=;
	b=g0+IsqbWpOqXVn9Ixc8ShZp3K/iegR3vpMPJC4ZSZMHhmCjKAFBVmxsVkhrRfKJ3+f00
	 kQ5YEmT9xjwbJkUvyDcWxz8qI+dfaMZM+6ESfNtbK8j+2ky1MxpMvjdxEaYSnAZgIABtI
	 pRqGgfoLtm/hbKLBqITLv1+yCfB0qgyP/yqrUMaS0AbViHeSnkhypYeSz1z68BT8SIldx
	 3Yhyu+VKW+sbyBOQFyyElaDhAMl24BVzxivi5LIy4bCm+1X2OCryXDpBMogPyXh3NvrBx
	 8sl/JjKltUm73yHCNV5/jcxAOpAYSvlGSBXY6JFDP/IpLb9ZVcVNeYE22SaGhOaragA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DdI41C5v;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D46F606A31A;
	Wed,  2 Dec 2026 07:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D46F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DdI41C5v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=mG
	DnBZ20iflYVEgoaPUmLJCPI/10+iBekH6uxl7dDGU=; b=DdI41C5vVYZUtKi+/V
	gdPb1pJC3J+HBrWSVCimE3SGmhDODA5GpUPaIg498AAsakSAJv84zjWZYvfhqmcT
	jaD8tfuHrxkokvdNpNYSEoRxS14MR+98PnFhpxNoweia+LNMxnNpnC6F0JpuQB8M
	GhE5b89Z9o6Wlk03+DKUDW/Fo=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wB3Ps4szw9rtlk_Lg--.50679S2;
	Wed, 02 Dec 2026 15:56:29 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: slava@dubeyko.com
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] hfs: validate B-tree record cursor before arithmetic
Date: Wed,  2 Dec 2026 07:56:28 +0000
Message-Id: <20261202075628.272816-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2869f63754ce8c44e7af164a868525f24e087fb6.camel@dubeyko.com>
References: <20261130065609.2165939-1-shawnq1@163.com> <fcb208044e60bbeb29eb8a6f7eeb137fd83227b.camel@dubeyko.com> <2869f63754ce8c44e7af164a868525f24e087fb6.camel@dubeyko.com>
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
X-CM-TRANSID:_____wB3Ps4szw9rtlk_Lg--.50679S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFWxZr45Kw18Gw1ktF4ktFb_yoWrKrWfpF
	43GF4avws5tryfurnaq3yUWryfJFW8KwsrArWxGws3JrZYyryxJw18KryjvF13CrZ5u3sY
	9r1UWFs09ry7tFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2jgxUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzw2dq2sPzy1LjAAA31

hfs_brec_goto() uses the record cursor to calculate the distance to a
sibling before validating the cursor. It also follows sibling links
without a traversal bound. Corrupt record counts or an empty leaf with a
cyclic link can therefore cause invalid cursor arithmetic or a walk that
does not terminate.

Validate the cursor before arithmetic and route forward and reverse moves
through one helper. Keep the remaining count signed so INT_MIN is never
negated, and bound node transitions by the smaller of the B-tree's node
count and the complete nodes in its file. Validate the final cursor before
using it to calculate record offsets. Preserve the -1 cursor for forward
movement from before the first record.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Changes in v3:
- Share forward and reverse cursor movement in one signed helper.
- Check the cursor before distance calculations and before record offsets.
- Bound sibling traversal by both the declared node count and the number
  of complete nodes in the B-tree file.

Testing:
- x86-64 bzImage build passed with CONFIG_HFS_FS=y.
- Fixed cycle fixture: the first getdents64() returned 48 bytes and the
  second returned -EIO promptly.
- Terminal empty-leaf control: the first getdents64() returned 48 bytes
  and the second returned -ENOENT promptly.
- git apply --check, git diff --check, and checkpatch --strict passed.

Reproducer, configuration, and both console logs:
https://gist.github.com/shaos26/06dc92e4840aef9766cd82b8c644fe16

 fs/hfs/bfind.c | 120 ++++++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 81 insertions(+), 39 deletions(-)

diff --git a/fs/hfs/bfind.c b/fs/hfs/bfind.c
index d56e47bdc517d..5a9af6ea5aa3f 100644
--- a/fs/hfs/bfind.c
+++ b/fs/hfs/bfind.c
@@ -180,55 +180,97 @@ int hfs_brec_read(struct hfs_find_data *fd, void *rec, u32 rec_len)
 	return 0;
 }
 
-int hfs_brec_goto(struct hfs_find_data *fd, int cnt)
+/* Move a record cursor while checking every node transition. */
+static int hfs_brec_move(struct hfs_find_data *fd, int cnt)
 {
-	struct hfs_btree *tree;
-	struct hfs_bnode *bnode;
-	int idx, res = 0;
-	u16 off, len, keylen;
+	struct hfs_bnode *bnode = fd->bnode;
+	struct hfs_btree *tree = bnode->tree;
+	s64 remaining = cnt;
+	u64 node_limit;
+	u64 nodes;
+	bool forward = cnt >= 0;
 
-	bnode = fd->bnode;
-	tree = bnode->tree;
+	node_limit = (u64)tree->inode->i_size >> tree->node_size_shift;
+	node_limit = min_t(u64, tree->node_count, node_limit);
+	if (!node_limit || bnode->this >= node_limit)
+		return -EIO;
 
-	if (cnt < 0) {
-		cnt = -cnt;
-		while (cnt > fd->record) {
-			cnt -= fd->record + 1;
-			fd->record = bnode->num_recs - 1;
-			idx = bnode->prev;
-			if (!idx) {
-				res = -ENOENT;
-				goto out;
-			}
-			hfs_bnode_put(bnode);
-			bnode = hfs_bnode_find(tree, idx);
-			if (IS_ERR(bnode)) {
-				res = PTR_ERR(bnode);
-				bnode = NULL;
-				goto out;
-			}
+	for (nodes = 0; nodes < node_limit; nodes++) {
+		u32 idx;
+
+		if (!bnode->num_recs) {
+			if (fd->record != -1 && fd->record != 0)
+				return -EIO;
+			return forward ? (bnode->next ? -EIO : -ENOENT) :
+				 (bnode->prev ? -EIO : -ENOENT);
 		}
-		fd->record -= cnt;
-	} else {
-		while (cnt >= bnode->num_recs - fd->record) {
-			cnt -= bnode->num_recs - fd->record;
+
+		if (fd->record < -1 || fd->record >= bnode->num_recs ||
+		    (fd->record == -1 && !forward))
+			return -EIO;
+
+		if (!remaining)
+			goto valid;
+
+		if (forward) {
+			s64 available = bnode->num_recs - fd->record;
+
+			if (remaining < available) {
+				fd->record += (int)remaining;
+				goto valid;
+			}
+
+			remaining -= available;
 			fd->record = 0;
 			idx = bnode->next;
-			if (!idx) {
-				res = -ENOENT;
-				goto out;
-			}
-			hfs_bnode_put(bnode);
-			bnode = hfs_bnode_find(tree, idx);
-			if (IS_ERR(bnode)) {
-				res = PTR_ERR(bnode);
-				bnode = NULL;
-				goto out;
+		} else {
+			if (remaining >= -fd->record) {
+				fd->record += (int)remaining;
+				goto valid;
 			}
+
+			remaining += fd->record + 1;
+			idx = bnode->prev;
 		}
-		fd->record += cnt;
+
+		if (!idx)
+			return -ENOENT;
+		if (idx >= node_limit || nodes + 1 >= node_limit)
+			return -EIO;
+
+		hfs_bnode_put(bnode);
+		bnode = hfs_bnode_find(tree, idx);
+		if (IS_ERR(bnode)) {
+			int err = PTR_ERR(bnode);
+
+			fd->bnode = NULL;
+			return err;
+		}
+
+		fd->bnode = bnode;
+		fd->record = forward ? 0 : bnode->num_recs - 1;
 	}
 
+	return -EIO;
+
+valid:
+	if (fd->record < 0 || fd->record >= bnode->num_recs)
+		return -EIO;
+
+	return 0;
+}
+
+int hfs_brec_goto(struct hfs_find_data *fd, int cnt)
+{
+	struct hfs_bnode *bnode = fd->bnode;
+	int res;
+	u16 off, len, keylen;
+
+	res = hfs_brec_move(fd, cnt);
+	if (res)
+		return res;
+
+	bnode = fd->bnode;
 	len = hfs_brec_lenoff(bnode, fd->record, &off);
 	keylen = hfs_brec_keylen(bnode, fd->record);
 	if (keylen == 0) {

