Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839887;
	b=IecSvMc4qIWQOGp+bAeJuYyY/4UqSgqtEkR9kLBu0+7I6tAWgm3DHfO8v6+uUqyPqMBV
	 hiNPnIa3Vy4NzA9Y7uD6BFV7Nyr5RMRZDFgHrFDJvvzTrwncmfMHvIbKOw1Ml9gcLUzNz
	 ts1LZBXO6DVtPCv+uDGkaN13ux7hko9VZlcn8zdFwt1a1pLOaqTf42Xfd3Z6DFnvLWYOy
	 lK4qXSNSLU7ZEGKZwM6bJFZDRBPmZINTF8yk5YV6lXmK6ECg2YYM6+qFfPAULhAbIHBE0
	 juclg86dapc2HVfAESgbg7UK4K49J2k3lZtc5yhil7nZPTTZNIQcc9Abv77+vMRLbCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839887;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pSsXzwKRf67qr7djpkSK3iXA6DaGERcMIQMPbXSgKkk=;
	b=tp//gmV3UqRZXar57WM9f5BPSLiMBYeE9RVWbMeoqpDTO1WqAgPBNm1S5rubzURns4++
	 ofjGVEudFaOikSof8sfXvXJCMTspnPoOqv/Z4/ubPjYtlWTxD+cAOsKWLSbA+dHHYhOkh
	 AKlnFhSxLKTCeTOXOwiLhdkKgwWJ+cxlVMNcr2jXvUCQGgsvOXx5qvlzWQEapqofAls1j
	 u+UQZRCE+fYedvUoS9yPQiwWmfUGBxcAGJq8slSobk50IPFrjFZC5/5jSjc1wkj2XmOBr
	 54Hyj9diOn+Rx03Z8XHLufP8w1wNwxecFjpkWgdBgCJY9IDk9BgfTcKw7zBfmHb/GdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AecvYFCF;
	arc=none smtp.remote-ip=95.215.58.88
Received: from mta1.migadu.com (out-88.mta1.migadu.com [95.215.58.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7C4606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 18:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AecvYFCF
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hZg/Kr8yWfwHwB6KTgHJlUA8TqYBbm9sJhMq7ymc8tw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796839884; v=1; x=1797444684;
 b=AecvYFCFPp8GC+yj0PjLWLHCdaFtbjgQdW2bwCho2I+I35+/le5gQ3d018I/hohA4/JGH58w
 cfHt5iBfSUDwdlz7D6IbL57Kunbts1M/YNJ8Henpxg82qXRHeo8SbJz5TRIZrc3Ye1CWdAs+iyz
 ECE5ueSdwdS8wipFz9hEpEOs=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id e3bd7874df864510;
	Wed, 09 Dec 2026 18:11:24 +0000
X-Mizu-Trace-ID: e3bd7874df864510
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Joel Granados <joel.granados@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	Kees Cook <kees@kernel.org>
Cc: Wen Yang <wen.yang@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/6] sysctl: move poll state out of struct ctl_table
Date: Thu, 10 Dec 2026 02:10:45 +0800
Message-Id: <b41f2c166bab00e9c989a0333bc845695fc4a0c7.1796838508.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796838508.git.wen.yang@linux.dev>
References: <cover.1796838508.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

Only the utsname hostname and domainname entries use the poll pointer,
yet every struct ctl_table, including each per netns copy, carries it.

Allocate the poll slots together with the header instead, one per
entry, for tables registered with the new register_sysctl_poll_sz(),
and mark such headers with a non-NULL polls pointer. struct ctl_table
shrinks by one pointer (56 to 48 bytes on 64-bit, 32 to 28 on 32-bit).

This removes DEFINE_CTL_TABLE_POLL(), __CTL_TABLE_POLL_INITIALIZER(),
proc_sys_poll_event() and the poll pointer from struct ctl_table.
A table that wants poll() is registered with register_sysctl_poll()
instead, and its writer calls proc_sys_poll_notify(header, entry) with
the returned header and an element of its table.

Every entry of a poll table gets a slot, not only the entries that are
notified; the extra slots are never woken.

Suggested-by: Joel Granados <joel.granados@kernel.org>
Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 fs/proc/proc_sysctl.c   | 110 +++++++++++++++++++++++++++++++++++-----
 include/linux/sysctl.h  |  41 +++++++--------
 kernel/utsname_sysctl.c |  15 ++----
 3 files changed, 124 insertions(+), 42 deletions(-)

diff --git a/fs/proc/proc_sysctl.c b/fs/proc/proc_sysctl.c
index cffc0ee75923..b3f9a50f983d 100644
--- a/fs/proc/proc_sysctl.c
+++ b/fs/proc/proc_sysctl.c
@@ -59,8 +59,56 @@ EXPORT_SYMBOL(register_sysctl_mount_point);
 #define sysctl_clear_perm_empty_ctl_header(hptr)	\
 	(hptr->type = SYSCTL_TABLE_TYPE_DEFAULT)
 
-void proc_sys_poll_notify(struct ctl_table_poll *poll)
+/* Support for userspace poll() to watch for changes */
+struct ctl_table_poll {
+	atomic_t event;
+	wait_queue_head_t wait;
+};
+
+struct ctl_table_polls {
+	struct rcu_head rcu;
+	struct ctl_table_poll poll[];
+};
+
+static struct ctl_table_poll *
+sysctl_entry_poll(const struct ctl_table_header *head,
+		  const struct ctl_table *entry)
+{
+	struct ctl_table_poll *polls;
+	int i;
+
+	if (!head->polls)
+		return NULL;
+
+	polls = head->polls->poll;
+	for (i = 0; i < head->ctl_table_size; i++)
+		if (&head->ctl_table[i] == entry)
+			return &polls[i];
+
+	WARN_ON_ONCE(1);
+	return NULL;
+}
+
+static void *proc_sys_poll_event(struct ctl_table_poll *poll)
+{
+	return (void *)(unsigned long)atomic_read(&poll->event);
+}
+
+/**
+ * proc_sys_poll_notify - wake up the pollers of a sysctl entry
+ * @head: header returned by register_sysctl_poll_sz()
+ * @entry: entry of the registered table that changed; it must be one of
+ *         the elements of the table passed at registration
+ */
+void proc_sys_poll_notify(struct ctl_table_header *head,
+			  const struct ctl_table *entry)
 {
+	struct ctl_table_poll *poll;
+
+	if (!head)
+		return;
+
+	poll = sysctl_entry_poll(head, entry);
 	if (!poll)
 		return;
 
@@ -633,13 +681,15 @@ static int proc_sys_open(struct inode *inode, struct file *filp)
 {
 	struct ctl_table_header *head = grab_header(inode);
 	const struct ctl_table *table = PROC_I(inode)->sysctl_entry;
+	struct ctl_table_poll *poll;
 
 	/* sysctl was unregistered */
 	if (IS_ERR(head))
 		return PTR_ERR(head);
 
-	if (table->poll)
-		filp->private_data = proc_sys_poll_event(table->poll);
+	poll = sysctl_entry_poll(head, table);
+	if (poll)
+		filp->private_data = proc_sys_poll_event(poll);
 
 	sysctl_head_finish(head);
 
@@ -652,6 +702,7 @@ static __poll_t proc_sys_poll(struct file *filp, poll_table *wait)
 	struct ctl_table_header *head = grab_header(inode);
 	const struct ctl_table *table = PROC_I(inode)->sysctl_entry;
 	__poll_t ret = DEFAULT_POLLMASK;
+	struct ctl_table_poll *poll;
 	unsigned long event;
 
 	/* sysctl was unregistered */
@@ -661,14 +712,15 @@ static __poll_t proc_sys_poll(struct file *filp, poll_table *wait)
 	if (!table->proc_handler)
 		goto out;
 
-	if (!table->poll)
+	poll = sysctl_entry_poll(head, table);
+	if (!poll)
 		goto out;
 
 	event = (unsigned long)filp->private_data;
-	poll_wait(filp, &table->poll->wait, wait);
+	poll_wait(filp, &poll->wait, wait);
 
-	if (event != atomic_read(&table->poll->event)) {
-		filp->private_data = proc_sys_poll_event(table->poll);
+	if (event != atomic_read(&poll->event)) {
+		filp->private_data = proc_sys_poll_event(poll);
 		ret = EPOLLIN | EPOLLRDNORM | EPOLLERR | EPOLLPRI;
 	}
 
@@ -1328,20 +1380,33 @@ static struct ctl_dir *sysctl_mkdir_p(struct ctl_dir *dir, const char *path)
 
 static struct ctl_table_header *
 __register_sysctl(struct ctl_table_set *set, const char *path,
-		  const struct ctl_table *table, size_t table_size)
+		  const struct ctl_table *table, size_t table_size, bool pollable)
 {
 	struct ctl_table_root *root = set->dir.header.root;
 	struct ctl_table_header *header;
 	struct ctl_dir *dir;
 	struct ctl_node *node;
 
-	header = kzalloc(sizeof(struct ctl_table_header) +
-			 sizeof(struct ctl_node)*table_size, GFP_KERNEL_ACCOUNT);
+	header = kzalloc(size_add(sizeof(*header),
+				  array_size(sizeof(struct ctl_node), table_size)),
+			 GFP_KERNEL_ACCOUNT);
 	if (!header)
 		return NULL;
 
 	node = (struct ctl_node *)(header + 1);
 	init_header(header, root, set, node, table, table_size);
+	if (pollable) {
+		struct ctl_table_polls *polls;
+		size_t i;
+
+		polls = kzalloc(struct_size(polls, poll, table_size),
+				GFP_KERNEL_ACCOUNT);
+		if (!polls)
+			goto fail;
+		header->polls = polls;
+		for (i = 0; i < table_size; i++)
+			init_waitqueue_head(&polls->poll[i].wait);
+	}
 	if (sysctl_check_table(path, header))
 		goto fail;
 
@@ -1367,6 +1432,7 @@ __register_sysctl(struct ctl_table_set *set, const char *path,
 	drop_sysctl_table(&dir->header);
 	spin_unlock(&sysctl_lock);
 fail:
+	kfree(header->polls);
 	kfree(header);
 	return NULL;
 }
@@ -1418,7 +1484,7 @@ struct ctl_table_header *__register_sysctl_table(
 	struct ctl_table_set *set,
 	const char *path, const struct ctl_table *table, size_t table_size)
 {
-	return __register_sysctl(set, path, table, table_size);
+	return __register_sysctl(set, path, table, table_size, false);
 }
 
 /**
@@ -1447,6 +1513,23 @@ struct ctl_table_header *register_sysctl_sz(const char *path, const struct ctl_t
 }
 EXPORT_SYMBOL(register_sysctl_sz);
 
+/**
+ * register_sysctl_poll_sz - register a sysctl table whose entries can be polled
+ * @path: The path to the directory the sysctl table is in.
+ * @table: the table structure, see register_sysctl_sz().
+ * @table_size: The number of elements in table.
+ *
+ * Like register_sysctl_sz(), but every entry gets a poll slot so that
+ * userspace poll() on its file is woken up by proc_sys_poll_notify().
+ */
+struct ctl_table_header *register_sysctl_poll_sz(const char *path,
+						 const struct ctl_table *table,
+						 size_t table_size)
+{
+	return __register_sysctl(&sysctl_table_root.default_set,
+				 path, table, table_size, true);
+}
+
 /**
  * __register_sysctl_init() - register sysctl table to path
  * @path: path name for sysctl base. If that path doesn't exist we will create
@@ -1526,8 +1609,11 @@ static void drop_sysctl_table(struct ctl_table_header *header)
 		start_unregistering(header);
 	}
 
-	if (!--header->count)
+	if (!--header->count) {
+		if (header->polls)
+			kfree_rcu(header->polls, rcu);
 		kfree_rcu(header, rcu);
+	}
 
 	if (parent)
 		drop_sysctl_table(&parent->header);
diff --git a/include/linux/sysctl.h b/include/linux/sysctl.h
index e5d7226ab6f5..d6f1ec8dcaa9 100644
--- a/include/linux/sysctl.h
+++ b/include/linux/sysctl.h
@@ -200,24 +200,6 @@ int proc_ulong_k2u_conv_kop(ulong *u_ptr, const ulong *k_ptr,
  * cover common cases.
  */
 
-/* Support for userspace poll() to watch for changes */
-struct ctl_table_poll {
-	atomic_t event;
-	wait_queue_head_t wait;
-};
-
-static inline void *proc_sys_poll_event(struct ctl_table_poll *poll)
-{
-	return (void *)(unsigned long)atomic_read(&poll->event);
-}
-
-#define __CTL_TABLE_POLL_INITIALIZER(name) {				\
-	.event = ATOMIC_INIT(0),					\
-	.wait = __WAIT_QUEUE_HEAD_INITIALIZER(name.wait) }
-
-#define DEFINE_CTL_TABLE_POLL(name)					\
-	struct ctl_table_poll name = __CTL_TABLE_POLL_INITIALIZER(name)
-
 /* A sysctl table is an array of struct ctl_table: */
 struct ctl_table {
 	const char *procname;		/* Text ID for /proc/sys */
@@ -225,7 +207,6 @@ struct ctl_table {
 	int maxlen;
 	umode_t mode;
 	proc_handler *proc_handler;	/* Callback for text formatting */
-	struct ctl_table_poll *poll;
 	void *extra1;
 	void *extra2;
 } __randomize_layout;
@@ -235,6 +216,8 @@ struct ctl_node {
 	struct ctl_table_header *header;
 };
 
+struct ctl_table_polls;
+
 /**
  * struct ctl_table_header - maintains dynamic lists of struct ctl_table trees
  * @ctl_table: pointer to the first element in ctl_table array
@@ -249,6 +232,9 @@ struct ctl_node {
  * type.SYSCTL_TABLE_TYPE_DEFAULT: ctl target with no special considerations
  * type.SYSCTL_TABLE_TYPE_PERMANENTLY_EMPTY: Identifies a permanently empty dir
  *                                            target to serve as a mount point
+ *
+ * @polls: poll slots of a table registered with register_sysctl_poll_sz(),
+ *         or %NULL
  */
 struct ctl_table_header {
 	union {
@@ -268,6 +254,7 @@ struct ctl_table_header {
 	struct ctl_dir *parent;
 	struct ctl_node *node;
 	struct hlist_head inodes; /* head for proc_inode->sysctl_inodes */
+	struct ctl_table_polls *polls;
 	enum {
 		SYSCTL_TABLE_TYPE_DEFAULT,
 		SYSCTL_TABLE_TYPE_PERMANENTLY_EMPTY,
@@ -296,9 +283,13 @@ struct ctl_table_root {
 #define register_sysctl(path, table)	\
 	register_sysctl_sz(path, table, ARRAY_SIZE(table))
 
+#define register_sysctl_poll(path, table)	\
+	register_sysctl_poll_sz(path, table, ARRAY_SIZE(table))
+
 #ifdef CONFIG_SYSCTL
 
-void proc_sys_poll_notify(struct ctl_table_poll *poll);
+void proc_sys_poll_notify(struct ctl_table_header *head,
+			  const struct ctl_table *entry);
 
 extern void setup_sysctl_set(struct ctl_table_set *p,
 	struct ctl_table_root *root,
@@ -310,6 +301,9 @@ struct ctl_table_header *__register_sysctl_table(
 	const char *path, const struct ctl_table *table, size_t table_size);
 struct ctl_table_header *register_sysctl_sz(const char *path, const struct ctl_table *table,
 					    size_t table_size);
+struct ctl_table_header *register_sysctl_poll_sz(const char *path,
+						 const struct ctl_table *table,
+						 size_t table_size);
 void unregister_sysctl_table(struct ctl_table_header * table);
 
 extern int sysctl_init_bases(void);
@@ -343,6 +337,13 @@ static inline struct ctl_table_header *register_sysctl_sz(const char *path,
 	return NULL;
 }
 
+static inline struct ctl_table_header *
+register_sysctl_poll_sz(const char *path, const struct ctl_table *table,
+			size_t table_size)
+{
+	return NULL;
+}
+
 static inline void unregister_sysctl_table(struct ctl_table_header * table)
 {
 }
diff --git a/kernel/utsname_sysctl.c b/kernel/utsname_sysctl.c
index 6c1522201e39..ad1956e405c6 100644
--- a/kernel/utsname_sysctl.c
+++ b/kernel/utsname_sysctl.c
@@ -15,6 +15,8 @@
 
 #ifdef CONFIG_SYSCTL
 
+static struct ctl_table_header *uts_sysctl_header;
+
 static void *get_uts(const struct ctl_table *table)
 {
 	char *which = table->data;
@@ -62,7 +64,7 @@ static int proc_do_uts_string(const struct ctl_table *table, int write,
 		down_write(&uts_sem);
 		memcpy(get_uts(table), tmp_data, sizeof(tmp_data));
 		up_write(&uts_sem);
-		proc_sys_poll_notify(table->poll);
+		proc_sys_poll_notify(uts_sysctl_header, table);
 	}
 
 	return r;
@@ -71,9 +73,6 @@ static int proc_do_uts_string(const struct ctl_table *table, int write,
 #define proc_do_uts_string NULL
 #endif
 
-static DEFINE_CTL_TABLE_POLL(hostname_poll);
-static DEFINE_CTL_TABLE_POLL(domainname_poll);
-
 // Note: update 'enum uts_proc' to match any changes to this table
 static const struct ctl_table uts_kern_table[] = {
 	{
@@ -110,7 +109,6 @@ static const struct ctl_table uts_kern_table[] = {
 		.maxlen		= sizeof(init_uts_ns.name.nodename),
 		.mode		= 0644,
 		.proc_handler	= proc_do_uts_string,
-		.poll		= &hostname_poll,
 	},
 	{
 		.procname	= "domainname",
@@ -118,7 +116,6 @@ static const struct ctl_table uts_kern_table[] = {
 		.maxlen		= sizeof(init_uts_ns.name.domainname),
 		.mode		= 0644,
 		.proc_handler	= proc_do_uts_string,
-		.poll		= &domainname_poll,
 	},
 };
 
@@ -129,15 +126,13 @@ static const struct ctl_table uts_kern_table[] = {
  */
 void uts_proc_notify(enum uts_proc proc)
 {
-	const struct ctl_table *table = &uts_kern_table[proc];
-
-	proc_sys_poll_notify(table->poll);
+	proc_sys_poll_notify(uts_sysctl_header, &uts_kern_table[proc]);
 }
 #endif
 
 static int __init utsname_sysctl_init(void)
 {
-	register_sysctl("kernel", uts_kern_table);
+	uts_sysctl_header = register_sysctl_poll("kernel", uts_kern_table);
 	return 0;
 }
 
-- 
2.25.1

