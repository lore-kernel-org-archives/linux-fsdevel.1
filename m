Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800979;
	b=JVwxFneoQDzq2hUYdMIcrbsFgAaiAIkpThi6rDkMLCz1tGvYMytI/rUGFyYA/OXmiyHn
	 2W+YrYo5k0WD31NDhr2/sesnwvQv+pkQPXBSIvnrtP653KDQt55qSGf78qhkhm5IiZ6K9
	 yHNhj2lLEHuXRqw48bVt/HLC5JTuhk06V9IgXOlr9C6JdQSiWXmd8ksKaQIs1d8qx/Ljl
	 mzTq6DOcARzbhHkp1qc/U90E2l98wuCvroQbNpccQ8s9SPLbbztWCYPvNKxgPwTYs2E0G
	 sf6cthjQQlH6zcKPCJWnNBxtQhwotPEgBLvIPBTBrXLQfj5JXexQabXfyPrcJ1KP05g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800979;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:DKIM-Signature;
	bh=0flEC5V6DLRW3OLqY2FwRpVmWofUKpQ2zzIHcAiILzw=;
	b=ZrTfTfm2WkJUUqSQ8EnLbazNiy+u2DpsZFlx9ZAl09TnKWLktCAhFWN0MQQA4l9SGUw/
	 O3y5YryChP4DZ//DgchB/TdCIdKbnCucrSqwnH2gFZsAmfwphZP4Srbw5uw6ZwaSIPsHa
	 zk8TC4VNEDG8xWbulku0Ud3+L41jHUh7BCrdXsfO8GRFmPZls/olqaRrlicZvd/PnSZEL
	 ZwiqFqB9/cVgzvtllbLgSZATPVI4KochLAIhwLXH4hIqt4tIYfkpw+zoe8tPHNYr6y7ne
	 /xjycRKqtH5rH907q9DlLn2pGsEULsEMvxYlzGvusEIHEoQaH97oFJCmjt+SlUYNC1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=ZkMDC7bt;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id E1FDE606A31D;
	Wed,  9 Dec 2026 07:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1FDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=ZkMDC7bt
X-MD-Sfrom: zhangyili01@baidu.com
X-MD-SrcIP: 172.31.51.15
From: Yili Zhang <zhangyili01@baidu.com>
To: <muchun.song@linux.dev>, <osalvador@suse.de>
CC: <david@kernel.org>, <linux-mm@kvack.org>, <linux-fsdevel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Yili Zhang <zhangyili01@baidu.com>
Subject: [PATCH] hugetlbfs: fix symlink creation always failing with -EINVAL
Date: Wed, 9 Dec 2026 15:22:44 +0800
Message-ID: <20261209072244.1614-1-zhangyili01@baidu.com>
X-Mailer: git-send-email 2.55.0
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
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc10.internal.baidu.com (172.31.3.20) To
 BJKJY-Exc19.internal.baidu.com (172.31.51.15)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1796800975;
	bh=0flEC5V6DLRW3OLqY2FwRpVmWofUKpQ2zzIHcAiILzw=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=ZkMDC7btLZcjzJdetizbU8/LtF9HQ+l3W4EiYXMacN1H/2miQ2gwApg/fkevIFfBJ
	 SheYToPwuELaNdcG/P8SloXNUTDv/wi9Jl7bkWXV5vsZlzcSuTD0BotV4Tpv7GBAyF
	 f7JuLx8R9KqQkBX92wcTKNymUVgBsI2MExFR3GbEJfCLvklozvvhu3c1/bLIfP8Tp+
	 MUMJKBkU9MO5gsL07+U8PQoq+6+4gns0ZYo2Wq/vXOu9zXQrQG8rw5YTlo6UxQkXxu
	 0kictCYpHcWpoSa37N1SN1j0Iyq+Mq96mbSLhhUklKjeT5BW/OLvN3tfWbX+7Mgowl
	 HMwCykKd2XWmg==

hugetlbfs_symlink() stores the target through page_symlink(), which
calls a_ops->write_begin().  hugetlbfs has no write path, so its
write_begin() returns -EINVAL unconditionally, and symlink(2) on
hugetlbfs has never worked.

Store the target in a kmalloc'ed buffer attached to the inode instead,
the way shmem implements fast symlinks.  symlink(2) limits the target
to PATH_MAX bytes, so this is always a small allocation and no
shmem-style folio fallback is needed.  This drops the resv_map
allocation for S_IFLNK inodes as well: a symlink cannot be mapped,
faulted, or truncated, so it has no use for a reservation.

Signed-off-by: Yili Zhang <zhangyili01@baidu.com>
---
 fs/hugetlbfs/inode.c | 37 ++++++++++++++++++++++---------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index f83c85caf874..2dc5b62c1b52 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -608,7 +608,7 @@ static void hugetlbfs_evict_inode(struct inode *inode)
 	remove_inode_hugepages(inode, 0, LLONG_MAX);
 
 	resv_map = HUGETLBFS_I(inode)->resv_map;
-	/* Only regular and link inodes have associated reserve maps */
+	/* Only regular inodes have associated reserve maps */
 	if (resv_map)
 		resv_map_release(&resv_map->refs);
 	clear_inode(inode);
@@ -922,7 +922,7 @@ static struct inode *hugetlbfs_get_inode(struct super_block *sb,
 	 * Reserve maps are only needed for inodes that can have associated
 	 * page allocations.
 	 */
-	if (S_ISREG(mode) || S_ISLNK(mode)) {
+	if (S_ISREG(mode)) {
 		resv_map = resv_map_alloc();
 		if (!resv_map)
 			return NULL;
@@ -957,8 +957,7 @@ static struct inode *hugetlbfs_get_inode(struct super_block *sb,
 			inc_nlink(inode);
 			break;
 		case S_IFLNK:
-			inode->i_op = &page_symlink_inode_operations;
-			inode_nohighmem(inode);
+			inode->i_op = &simple_symlink_inode_operations;
 			break;
 		}
 		lockdep_annotate_inode_mutex_key(inode);
@@ -1022,22 +1021,28 @@ static int hugetlbfs_symlink(const struct mnt_idmap *idmap,
 			     struct inode *dir, struct dentry *dentry,
 			     const char *symname)
 {
-	const umode_t mode = S_IFLNK|S_IRWXUGO;
 	struct inode *inode;
-	int error = -ENOSPC;
+	char *link;
+	int len;
 
-	inode = hugetlbfs_get_inode(dir->i_sb, idmap, dir, mode, 0);
-	if (inode) {
-		int l = strlen(symname)+1;
-		error = page_symlink(inode, symname, l);
-		if (!error)
-			d_make_persistent(dentry, inode);
-		else
-			iput(inode);
+	inode = hugetlbfs_get_inode(dir->i_sb, idmap, dir, S_IFLNK | 0777, 0);
+	if (!inode)
+		return -ENOSPC;
+
+	len = strlen(symname) + 1;
+	link = kmemdup(symname, len, GFP_KERNEL);
+	if (!link) {
+		iput(inode);
+		return -ENOMEM;
 	}
+
+	inode->i_size = len - 1;
+	inode_set_cached_link(inode, link, len - 1);
+	d_make_persistent(dentry, inode);
+
 	inode_set_mtime_to_ts(dir, inode_set_ctime_current(dir));
 
-	return error;
+	return 0;
 }
 
 #ifdef CONFIG_MIGRATION
@@ -1199,6 +1204,8 @@ static struct inode *hugetlbfs_alloc_inode(struct super_block *sb)
 
 static void hugetlbfs_free_inode(struct inode *inode)
 {
+	if (S_ISLNK(inode->i_mode))
+		kfree(inode->i_link);
 	kmem_cache_free(hugetlbfs_inode_cachep, HUGETLBFS_I(inode));
 }
 
-- 
2.27.0

