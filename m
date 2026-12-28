Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464907;
	b=2T2UPdamTt/AoP9nulJ4PVRJpCCZlWsVcWgNLDzxJfTP+cGErNmgxgLs6LY9YXXQDl+R
	 jK15KdEAVwWjiItmlHt2EM+3di8cH+aU4TV5fDhTkK3/dGsfzZG7/wTOGokLGN1VZxecx
	 CBTFqOjdMNcDfErQXwWF3Lhk/ZvQDkA4B+NfSC+ruYRdzK46KVMR5AGwUnSJwX6QvZHLR
	 1IbFg4rwFg14rL55DKv5GuiKgR1KPS/o40kCCBDc9efLdrDVY0JK+h05nlCprNmAPbS/C
	 nGGuNxdRkBxfdZy9pPiWzKQcwpfJlUZ0i0IbCJSsljHMDyEUg9jLaUqqln22iuNGOTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464907;
	h=DMARC-Filter:DKIM-Signature:To:X-Original-From:
	 Content-Transfer-Encoding:X-Lms-Return-Path:From:Subject:Content-Type:
	 Mime-Version:In-Reply-To:X-Mailer:Cc:Date:Message-Id:References;
	bh=QqHoGkvrnvkEQ3ynM/VcecXoS8PcZ21OFIMNSfloebI=;
	b=mX7YRGXYduF3jC8r3HC6gfjeYeciZQdPaeC9Or8Y4q2x5YdS6W9LH0aKuKxV49ZZR1ZO
	 DhLMDE9+dYt/dnTfiZ5M5jF6Ej9WWogi4a1ScJn38PZol+U5ardpbkkTisG7l1pIp7I3a
	 yzFUUHlH9+qoW/0JXIq7oTpCyS+c7WM9sTJcSe4/DWbAFMVVGD1vzdWx3jVBbp2g6tx7+
	 pc9vWGq4O61EHWqP5VO/yzd8StSJAJZ9+ZtUj1AgL44seNaS6w8hwRrInUqyy+vTatXyW
	 kTEF5qm2VVEi7aGo7Z9Nap8ZcxtsUUhyKUlUYupYHEwCNGP0EInNoVBIr2OC3uGVB+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=RZz9qhy3;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87149606A68A
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 13:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87149606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=RZz9qhy3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798464901; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=QqHoGkvrnvkEQ3ynM/VcecXoS8PcZ21OFIMNSfloebI=;
 b=RZz9qhy3SWD6jg8l9G1w39lTFAH1tLq6FguwK41wajTyaZt25z+isGe17rREJNvYgGmeW/
 w5FVvi5H+KpU8aN9ER5nM55CHnFUHvAYwmB2neHL0XWfc2keMKmBwHozwHRQmnXHVnA/xq
 vYq4lf2SBz42dcuV4L6RmGBwQQkBAcbIB8jILbSIzJIlXwZWuVz6uyaaZnjUMibFWuSBV5
 ej3BzJabg4fUvn9JZn5yDrqkjhszGZ07BEQu78KRIwBoOhNH4wzZ96WmASO28EOKdqkVK5
 0WZnwlub3XVG3LYq1JawsvKPLO6tkA3m7Un5WYDdu7mJsmZcdJnVbmZYETwRWQ==
To: "Jan Kara" <jack@suse.cz>, "Amir Goldstein" <amir73il@gmail.com>, 
	"Miklos Szeredi" <miklos@szeredi.hu>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b326583+88b745+vger.kernel.org+zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Subject: [PATCH 1/2] fsnotify: drop mark_mutex around fhandle encoding and iput() in fdinfo
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261228133453.33163-1-zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Cc: "Matt Bobrowski" <matt@bobrowski.net>, 
	"Christian Brauner" <brauner@kernel.org>, 
	"JongHyuk Kim" <malhyuk97@gmail.com>, <linux-fsdevel@vger.kernel.org>, 
	<linux-unionfs@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Mon, 28 Dec 2026 21:34:52 +0800
Message-Id: <20261228133453.33163-2-zhujia.zj@bytedance.com>
References: <20261228133453.33163-1-zhujia.zj@bytedance.com>

show_fdinfo() holds group->mark_mutex across the per-mark callback,
which calls show_mark_fhandle() and iput() for inode marks. Both can
re-enter fsnotify mark destruction on the same group and self-deadlock:

1. ->encode_fh() taking a temporary dentry alias, racing with rmdir
   (hit in production on overlayfs with nfs_export=on; also affects
   ceph_encode_snapfh()):

   T1 (show_fdinfo)                      T2 (rmdir)
   ----------------                      ----------
   fsnotify_group_lock(group)
   show_mark_fhandle()
     ovl_encode_fh()
       d_find_any_alias() /* ref++ */
                                         vfs_rmdir()
                                           d_delete() /* unhash */
                                           dput() /* pinned by T1 */
       dput() /* final put */
         dentry_unlink_inode()
           fsnotify_inoderemove()
             fsnotify_destroy_marks()
               fsnotify_group_lock(group) /* AA deadlock */

2. fanotify FAN_MARK_EVICTABLE mark (does not pin i_count) racing with
   pipe teardown or dcache reclaim on inode_just_drop / I_DONTCACHE
   filesystems (overlayfs, fuse, erofs):

   T1 (show_fdinfo)                      T2 (close / reclaim)
   ----------------                      --------------------
   fsnotify_group_lock(group)
   fanotify_fdinfo()
     igrab(inode)
                                         dput() / close() /* last ref */
     iput(inode) /* final put */
       evict()
         fsnotify_inode_delete()
           fsnotify_destroy_marks()
             fsnotify_group_lock(group)  /* AA deadlock */

Fix this by formatting mark metadata and taking an inode reference under
group->mark_mutex, then dropping the mutex around show_mark_fhandle()
and iput(). Pinning the inode also bumps the sb watched-objects count so
a concurrent unmount waits in fsnotify_sb_delete() until iput() finishes.

To survive concurrent mark removal across the unlock without losing
position, walk group->marks_list with a stack cursor mark that other
marks_list walkers skip. Since new marks are always inserted at the
head of group->marks_list, the walk still terminates.

Reported-by: JongHyuk Kim <malhyuk97@gmail.com>
Closes: https://lore.kernel.org/linux-fsdevel/CADQRuqspXHYsz-O=7-7A9H-6MTFCFDJsKGFnzf6=tKykPHVHgg@mail.gmail.com/
Fixes: be77196b809c ("fs, notify: add procfs fdinfo helper")
Fixes: 7d5e005d9825 ("fanotify: implement "evictable" inode marks")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 fs/notify/fanotify/fanotify_user.c |  2 +
 fs/notify/fdinfo.c                 | 86 ++++++++++++++++++++----------
 fs/notify/fsnotify.h               |  7 +++
 fs/notify/mark.c                   | 22 ++++++--
 include/linux/fsnotify_backend.h   |  1 +
 5 files changed, 87 insertions(+), 31 deletions(-)

diff --git a/fs/notify/fanotify/fanotify_user.c b/fs/notify/fanotify/fanotify_user.c
index c356121a0872f..6dc06cca3ac96 100644
--- a/fs/notify/fanotify/fanotify_user.c
+++ b/fs/notify/fanotify/fanotify_user.c
@@ -1365,6 +1365,8 @@ static int fanotify_set_mark_fsid(struct fsnotify_group *group,
 
 	/* Find sb of an existing mark */
 	list_for_each_entry(old, &group->marks_list, g_list) {
+		if (fsnotify_mark_is_cursor(old))
+			continue;
 		conn = READ_ONCE(old->connector);
 		if (!conn)
 			continue;
diff --git a/fs/notify/fdinfo.c b/fs/notify/fdinfo.c
index 0f731eddeb8be..3d27355dea627 100644
--- a/fs/notify/fdinfo.c
+++ b/fs/notify/fdinfo.c
@@ -23,22 +23,6 @@
 
 #if defined(CONFIG_INOTIFY_USER) || defined(CONFIG_FANOTIFY)
 
-static void show_fdinfo(struct seq_file *m, struct file *f,
-			void (*show)(struct seq_file *m,
-				     struct fsnotify_mark *mark))
-{
-	struct fsnotify_group *group = f->private_data;
-	struct fsnotify_mark *mark;
-
-	fsnotify_group_lock(group);
-	list_for_each_entry(mark, &group->marks_list, g_list) {
-		show(m, mark);
-		if (seq_has_overflowed(m))
-			break;
-	}
-	fsnotify_group_unlock(group);
-}
-
 #if defined(CONFIG_EXPORTFS)
 static void show_mark_fhandle(struct seq_file *m, struct inode *inode)
 {
@@ -71,26 +55,72 @@ static void show_mark_fhandle(struct seq_file *m, struct inode *inode)
 }
 #endif
 
+/*
+ * Drop group->mark_mutex around show_mark_fhandle() and
+ * fsnotify_put_inode_ref(): encoding a file handle (e.g. ovl_encode_fh(),
+ * ceph_encode_snapfh()) may call dput() on a last unlinked alias, and iput() on
+ * an evictable mark's inode may evict the inode; both paths tear down fsnotify
+ * marks and take group->mark_mutex.
+ *
+ * Pin the inode together with fsnotify_sb_watched_objects(sb) via
+ * fsnotify_grab_inode_ref() so a concurrent unmount waits in
+ * fsnotify_sb_delete() until fsnotify_put_inode_ref() finishes iput().
+ */
+static void show_fdinfo(struct seq_file *m, struct file *f,
+			struct inode *(*show)(struct seq_file *m,
+					      struct fsnotify_mark *mark))
+{
+	struct fsnotify_group *group = f->private_data;
+	struct fsnotify_mark cursor = {
+		.flags = FSNOTIFY_MARK_FLAG_CURSOR,
+	};
+
+	fsnotify_group_lock(group);
+	list_add(&cursor.g_list, &group->marks_list);
+	while (!list_is_last(&cursor.g_list, &group->marks_list)) {
+		struct fsnotify_mark *mark = list_next_entry(&cursor, g_list);
+		struct inode *inode;
+
+		list_move(&cursor.g_list, &mark->g_list);
+		if (fsnotify_mark_is_cursor(mark))
+			continue;
+
+		inode = show(m, mark);
+		if (inode) {
+			fsnotify_group_unlock(group);
+			if (!seq_has_overflowed(m)) {
+				show_mark_fhandle(m, inode);
+				seq_putc(m, '\n');
+			}
+			fsnotify_put_inode_ref(inode);
+			fsnotify_group_lock(group);
+		}
+		if (seq_has_overflowed(m))
+			break;
+	}
+	list_del(&cursor.g_list);
+	fsnotify_group_unlock(group);
+}
+
 #ifdef CONFIG_INOTIFY_USER
 
-static void inotify_fdinfo(struct seq_file *m, struct fsnotify_mark *mark)
+static struct inode *inotify_fdinfo(struct seq_file *m,
+				    struct fsnotify_mark *mark)
 {
 	struct inotify_inode_mark *inode_mark;
 	struct inode *inode;
 
 	if (mark->connector->type != FSNOTIFY_OBJ_TYPE_INODE)
-		return;
+		return NULL;
 
 	inode_mark = container_of(mark, struct inotify_inode_mark, fsn_mark);
-	inode = igrab(fsnotify_conn_inode(mark->connector));
+	inode = fsnotify_grab_inode_ref(fsnotify_conn_inode(mark->connector));
 	if (inode) {
 		seq_printf(m, "inotify wd:%x ino:%llx sdev:%x mask:%x ignored_mask:0 ",
 			   inode_mark->wd, inode->i_ino, inode->i_sb->s_dev,
 			   inotify_mark_user_mask(mark));
-		show_mark_fhandle(m, inode);
-		seq_putc(m, '\n');
-		iput(inode);
 	}
+	return inode;
 }
 
 void inotify_show_fdinfo(struct seq_file *m, struct file *f)
@@ -102,21 +132,20 @@ void inotify_show_fdinfo(struct seq_file *m, struct file *f)
 
 #ifdef CONFIG_FANOTIFY
 
-static void fanotify_fdinfo(struct seq_file *m, struct fsnotify_mark *mark)
+static struct inode *fanotify_fdinfo(struct seq_file *m,
+				     struct fsnotify_mark *mark)
 {
 	unsigned int mflags = fanotify_mark_user_flags(mark);
 	struct inode *inode;
 
 	if (mark->connector->type == FSNOTIFY_OBJ_TYPE_INODE) {
-		inode = igrab(fsnotify_conn_inode(mark->connector));
+		inode = fsnotify_grab_inode_ref(fsnotify_conn_inode(mark->connector));
 		if (!inode)
-			return;
+			return NULL;
 		seq_printf(m, "fanotify ino:%llx sdev:%x mflags:%x mask:%x ignored_mask:%x ",
 			   inode->i_ino, inode->i_sb->s_dev,
 			   mflags, mark->mask, mark->ignore_mask);
-		show_mark_fhandle(m, inode);
-		seq_putc(m, '\n');
-		iput(inode);
+		return inode;
 	} else if (mark->connector->type == FSNOTIFY_OBJ_TYPE_VFSMOUNT) {
 		struct mount *mnt = fsnotify_conn_mount(mark->connector);
 
@@ -133,6 +162,7 @@ static void fanotify_fdinfo(struct seq_file *m, struct fsnotify_mark *mark)
 		seq_printf(m, "fanotify mnt_ns:%u mflags:%x mask:%x ignored_mask:%x\n",
 			   mnt_ns->ns.inum, mflags, mark->mask, mark->ignore_mask);
 	}
+	return NULL;
 }
 
 void fanotify_show_fdinfo(struct seq_file *m, struct file *f)
diff --git a/fs/notify/fsnotify.h b/fs/notify/fsnotify.h
index 58c7bb25e5718..47b377297a900 100644
--- a/fs/notify/fsnotify.h
+++ b/fs/notify/fsnotify.h
@@ -15,6 +15,11 @@
  */
 typedef struct fsnotify_mark_connector __rcu *fsnotify_connp_t;
 
+static inline bool fsnotify_mark_is_cursor(const struct fsnotify_mark *mark)
+{
+	return mark->flags & FSNOTIFY_MARK_FLAG_CURSOR;
+}
+
 static inline struct inode *fsnotify_conn_inode(
 				struct fsnotify_mark_connector *conn)
 {
@@ -79,6 +84,8 @@ extern int fsnotify_compare_groups(struct fsnotify_group *a,
 
 /* Destroy all inode marks for given superblock */
 void fsnotify_unmount_inodes(struct fsnotify_sb_info *sbinfo);
+struct inode *fsnotify_grab_inode_ref(struct inode *inode);
+void fsnotify_put_inode_ref(struct inode *inode);
 
 /* Destroy all marks attached to an object via connector */
 extern void fsnotify_destroy_marks(fsnotify_connp_t *connp);
diff --git a/fs/notify/mark.c b/fs/notify/mark.c
index cb07f42d34222..e6a292eb826e9 100644
--- a/fs/notify/mark.c
+++ b/fs/notify/mark.c
@@ -156,7 +156,15 @@ static void fsnotify_get_inode_ref(struct inode *inode)
 	fsnotify_get_sb_watched_objects(inode->i_sb);
 }
 
-static void fsnotify_put_inode_ref(struct inode *inode)
+struct inode *fsnotify_grab_inode_ref(struct inode *inode)
+{
+	inode = igrab(inode);
+	if (inode)
+		fsnotify_get_sb_watched_objects(inode->i_sb);
+	return inode;
+}
+
+void fsnotify_put_inode_ref(struct inode *inode)
 {
 	/* read ->i_sb before the inode can go away */
 	struct super_block *sb = inode->i_sb;
@@ -1089,6 +1097,8 @@ void fsnotify_clear_marks_by_group(struct fsnotify_group *group,
 	 */
 	fsnotify_group_lock(group);
 	list_for_each_entry_safe(mark, lmark, &group->marks_list, g_list) {
+		if (fsnotify_mark_is_cursor(mark))
+			continue;
 		if (mark->connector->type == obj_type)
 			list_move(&mark->g_list, &to_free);
 	}
@@ -1097,11 +1107,17 @@ void fsnotify_clear_marks_by_group(struct fsnotify_group *group,
 clear:
 	while (1) {
 		fsnotify_group_lock(group);
-		if (list_empty(head)) {
+		mark = NULL;
+		list_for_each_entry(lmark, head, g_list) {
+			if (!fsnotify_mark_is_cursor(lmark)) {
+				mark = lmark;
+				break;
+			}
+		}
+		if (!mark) {
 			fsnotify_group_unlock(group);
 			break;
 		}
-		mark = list_first_entry(head, struct fsnotify_mark, g_list);
 		fsnotify_get_mark(mark);
 		fsnotify_detach_mark(mark);
 		fsnotify_group_unlock(group);
diff --git a/include/linux/fsnotify_backend.h b/include/linux/fsnotify_backend.h
index faf21564380d9..ac38eb0b71fb2 100644
--- a/include/linux/fsnotify_backend.h
+++ b/include/linux/fsnotify_backend.h
@@ -649,6 +649,7 @@ struct fsnotify_mark {
 	/* General fsnotify mark flags */
 #define FSNOTIFY_MARK_FLAG_ALIVE		0x0001
 #define FSNOTIFY_MARK_FLAG_ATTACHED		0x0002
+#define FSNOTIFY_MARK_FLAG_CURSOR		0x0004
 	/* inotify mark flags */
 #define FSNOTIFY_MARK_FLAG_EXCL_UNLINK		0x0010
 #define FSNOTIFY_MARK_FLAG_IN_ONESHOT		0x0020
-- 
2.39.5 (Apple Git-154)
