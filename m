Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171362;
	b=zOTDn1eaVnHWR4oTymlGif7XWlHJU7wRzAItJTGl2EM88xO7g+rw1SYeYYMYe/dhuVb1
	 TlYUFu/r2BupRuNP8Hlwj44raHpFNYq5HoEKNre22Sbk6o2tvCL/dFMscT6S/PAjz5BW6
	 NfrMzCGqpXnR5ynUKiXxPqViEHC8FLJNiXU9boc2NrX1nvia2h5gIXHQ02PFM92YuA+9j
	 6MBnm6fY6Q5n6O/w57Eq5Y5tRP6un9DmpzOGhHrllvq79QPLImWFOP/OnFxSNJLQifJSN
	 WjZLjj0JRuh/eiwTDj+DtvwgOdY8Wb2arXVxxKcbKMjgGDMx0Iy+/wHtu+RvwvCeFeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=O3RjvmXfW2SQBCcuEqin80qDsLnrGbqzZ1R//pjmrRE=;
	b=SWk7k+0ipN3YT8raDmSvd5LB/AK4bB5iowCa0xpjFQgIhnNUFzmE533a9V9w1xw6QUjO
	 yYK+C3PKGVKwZGcp7mfetIdUEe1hGRotGsmnytWbKTM4hoVZwU6zf4dsuSFoUq9fB6rvn
	 UbVEdh3mzp7v53ll27ua5q91YiNG9Q2LaG/Nh+9CgbB54rbZ2ICjF3hBOsUs1JAghbXpj
	 dOJt4XR9512oTu3x5N7L5UtuXsNNeS7Kg837lebTStft6mHNZ9y0XwJr94t124sx4MFIn
	 DgPRDocjE0/IFKSkfevRtiGSfI2c3mzzWSRuL8LmweubB9u/ZnE9yQnyZKkJHzn/T4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIrZ6372;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE31606A329
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 14:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE31606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FIrZ6372
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so1122584a12.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 06:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171362; x=1797776162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O3RjvmXfW2SQBCcuEqin80qDsLnrGbqzZ1R//pjmrRE=;
        b=FIrZ63728aGWtr+UlrUZzlfq5xD3tEAtKUKlFM+RqIfcB9wPm3KB2pjE3qLGcUN/NQ
         vmy7QwpR1tx+EirMwXr0XCQzygzLB7x5d500+T14jHvfmh8PdmaideLakRgHgW2AzYm5
         MImD9RzhxZPzPBJv8qKhRKu2aToD3PVfY8BwmgSOwk5h1zqksY2ERIez5tkHk/SCFpYa
         4+x2IEUeCNq4F/VoZAhJAd0Q2ANK4B854wbfqbT9Kq+/UHVSncHwIZ/YN3nEaKgdDX9D
         tDWeDt+vOA6vJq86i/TJjZD5HQXJEfysZIcsFeuGfi7zShGSJchCq4kY8Vca6aLFqwId
         ssfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171362; x=1797776162;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O3RjvmXfW2SQBCcuEqin80qDsLnrGbqzZ1R//pjmrRE=;
        b=TS7q2d7w+cG3LtZirmseuIERIsgmDcMBZ46kw7Dcy2vsNXw6RCxix35mJ1NwkyCM81
         ebcFM2iLkNGOH8tBw0XnS713kBSvBFWo1IREsNrMiDlTKbau3PYiezZdRvcIPJMOi6La
         vF82XK4JTL7VtlzhJIz0rhasNn6a4QY+AIF888Kb0A5G5liGgLvGMKFMLcMhjSksHEvx
         Flsq+UPNE2GAV9c/ug1Vs60N7d0OpJuoVMGWb17mhzlp8muc6DHr/DIgkKH2Vc8vOMgh
         6oxDyGGsJfDQG/pgx+mZ6bol1Pi8AsfDcFlmRn1NkNAXic9J9/cK/42pfUasbz/o3114
         uTuA==
X-Forwarded-Encrypted: i=1; AL+hErHTJZha6OCLr1htQgxE/TiItjnsSwYDpllh74+Gk+n8xm5sCbiXnB6XDLbHQcpPGMYUXTYR+WWXpNr1kTRU@vger.kernel.org
X-Gm-Message-State: APuU4Z+HNdqEzGOWnwVZp3/qTvu8CJgZTfBxUTMcymxrxNXeQeLP6+e4
	QD9NwiG9ULgTMCz0pbQ8G8S5+QPNiVRup+hd8T/Rn1JJWLzKZRjj4zmg
X-Gm-Gg: AZFdTZfjyHmnvOQQLQhQ/lB3TTvpoF20eErS4LwWatCGcsJ/h8GTt14UG0dVEFt6mDS
	X6MSyVLOQM2C0h+etAjkiQpqZb/jK7gU1y8Q4XVpBXyAq4ca713atVI7yV1amy2jK4uBxhn9hQR
	3bLT8b/TV5qQdcGFhCN/x+a8GPsllk0CuNXstxr9Zfsum9NSCggWRzbduLgDdaWLl56j4cZkxxB
	YzYQBCy+7BsC2ed23RnMD+NtYSXp29YCzJB1ZqdH2huthrHcCq4E8w6CPnYHD8Eibri6hNe+xAg
	KemMipUqHUVVI2Cf8mDQq5R3ksydfeRPgDOLv84hyFwzBpUDZ28WOAlh8iHf+Y8NearIqMaQCmL
	7ORrzfZq6OiogtolZ+6W6YKWyKw5XGdCFUpe2KjB76iokwuv7YUNyqy8o34AwSRyynQxLDQisyg
	btaSPZumSXZ+5sJW8q6zlMOmkZ98+6tY8YsnWWJvSYZG0Af80i6uiipGbWLiFGup3p1B/MhLNxc
	MkKiZfZVnnegzo8/B0kEN/ee71tIGKsavV2/HTsTk97wLOoD1BaYgX7WwupVZ9myu+2vKO/L/4V
	1mTon0BkIauo3UKZCrvtPwTUDxW4OHHvtw94/s7/FyhiEFSR
X-Received: by 2002:a05:6a20:c894:b0:3eb:818f:619a with SMTP id adf61e73a8af0-42341610f84mr2729481637.33.1797171361608;
        Sun, 13 Dec 2026 06:16:01 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm1064696a12.28.2026.12.13.06.15.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 06:16:01 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: "Eric W . Biederman" <ebiederm@xmission.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Kees Cook <kees@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Matt Bobrowski <matt@bobrowski.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH] ucount: tell a failed allocation from a reached limit
Date: Sun, 13 Dec 2026 22:15:40 +0800
Message-ID: <20261213141540.86693-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inc_ucount() returns NULL both when the ucounts cannot be allocated and
when a limit is reached. Its callers take NULL for the limit. So when
memory is short, unshare(), clone() and open_tree(OPEN_TREE_CLONE) can
fail with ENOSPC, and inotify_init() and fanotify_init() with EMFILE,
although no limit is reached. The man pages give ENOMEM for a lack of
memory.

Return ERR_PTR(-ENOMEM) or ERR_PTR(-ENOSPC) instead, and pass the error
on. inotify_init() and fanotify_init() still turn a reached limit into
EMFILE. They also store the ucounts in the group only once it is valid,
because freeing the group drops whatever is stored there.

Found with the help of our verification tool and the AI coding assistant
Claude. Claude was also used to write the patch, the tests and this text.

Fixes: f6b2db1a3e8d ("userns: Make the count of user namespaces per user")
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
Tested on v7.4-rc6 in QEMU, by failing each allocation of a call in turn:
open_tree(OPEN_TREE_CLONE), unshare() of the eight namespace types,
inotify_init1() and fanotify_init(). For unshare(CLONE_NEWNET) these were
the first 399 allocations. Without the patch, one allocation of every call
gives ENOSPC, or EMFILE for inotify_init1(). With it, that allocation
gives ENOMEM. A limit of 0 still gives ENOSPC or EMFILE.

fanotify_init() was tested for this only with the patch.

With a limit of 1, inotify_init1(), fanotify_init(), inotify_add_watch(),
fanotify_mark() and a binfmt_misc registration with the F flag behave the
same with and without the patch: the first call passes, the second hits
the limit, and once the first is undone the next one passes again.

The calls fail either way, only with a misleading error, so I did not add
a stable tag. I can send the tests.

 fs/binfmt_misc.c                   |  4 ++--
 fs/namespace.c                     |  4 ++--
 fs/notify/fanotify/fanotify_user.c | 18 +++++++++++-------
 fs/notify/inotify/inotify_user.c   | 19 +++++++++++--------
 ipc/namespace.c                    |  4 ++--
 kernel/cgroup/namespace.c          |  4 ++--
 kernel/pid_namespace.c             |  4 +++-
 kernel/time/namespace.c            |  5 +++--
 kernel/ucount.c                    | 10 +++++++++-
 kernel/user_namespace.c            |  4 +++-
 kernel/utsname.c                   |  5 +++--
 net/core/net_namespace.c           |  4 ++--
 12 files changed, 53 insertions(+), 32 deletions(-)

diff --git a/fs/binfmt_misc.c b/fs/binfmt_misc.c
index d945b4f..aa8afd2 100644
--- a/fs/binfmt_misc.c
+++ b/fs/binfmt_misc.c
@@ -334,8 +334,8 @@ static int entry_attach_interpreter(struct binfmt_misc_entry *e,
 	/* The binding keeps a file open, so charge it to whoever binds it. */
 	ucounts = inc_ucount(current_user_ns(), current_euid(),
 			     UCOUNT_BINFMT_MISC_INTERPRETERS);
-	if (!ucounts)
-		return -ENOSPC;
+	if (IS_ERR(ucounts))
+		return PTR_ERR(ucounts);
 
 	/* One allocation, both strings in it, like the entry's own buffer. */
 	interp = kmalloc_flex(*interp, name, nlen + plen + 2,
diff --git a/fs/namespace.c b/fs/namespace.c
index 229b9be..6c99ec0 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4412,8 +4412,8 @@ static struct mnt_namespace *alloc_mnt_ns(struct user_namespace *user_ns,
 		ns_flags |= NS_COMMON_KERNEL;
 
 	ucounts = inc_mnt_namespaces(user_ns);
-	if (!ucounts)
-		return ERR_PTR(-ENOSPC);
+	if (IS_ERR(ucounts))
+		return ERR_CAST(ucounts);
 
 	new_ns = kzalloc_obj(struct mnt_namespace, GFP_KERNEL_ACCOUNT);
 	if (!new_ns) {
diff --git a/fs/notify/fanotify/fanotify_user.c b/fs/notify/fanotify/fanotify_user.c
index 63c9759..5a1a870 100644
--- a/fs/notify/fanotify/fanotify_user.c
+++ b/fs/notify/fanotify/fanotify_user.c
@@ -1414,9 +1414,12 @@ static struct fsnotify_mark *fanotify_add_new_mark(struct fsnotify_group *group,
 	 * in the limited groups account.
 	 */
 	BUILD_BUG_ON(!(FANOTIFY_ADMIN_INIT_FLAGS & FAN_UNLIMITED_MARKS));
-	if (!FAN_GROUP_FLAG(group, FAN_UNLIMITED_MARKS) &&
-	    !inc_ucount(ucounts->ns, ucounts->uid, UCOUNT_FANOTIFY_MARKS))
-		return ERR_PTR(-ENOSPC);
+	if (!FAN_GROUP_FLAG(group, FAN_UNLIMITED_MARKS)) {
+		ucounts = inc_ucount(ucounts->ns, ucounts->uid,
+				     UCOUNT_FANOTIFY_MARKS);
+		if (IS_ERR(ucounts))
+			return ERR_CAST(ucounts);
+	}
 
 	fan_mark = kmem_cache_alloc(fanotify_mark_cache, GFP_KERNEL);
 	if (!fan_mark) {
@@ -1589,6 +1592,7 @@ DEFINE_CLASS(fsnotify_group,
 SYSCALL_DEFINE2(fanotify_init, unsigned int, flags, unsigned int, event_f_flags)
 {
 	struct user_namespace *user_ns = current_user_ns();
+	struct ucounts *ucounts;
 	int f_flags, fd;
 	unsigned int fid_mode = flags & FANOTIFY_FID_BITS;
 	unsigned int class = flags & FANOTIFY_CLASS_BITS;
@@ -1676,11 +1680,11 @@ SYSCALL_DEFINE2(fanotify_init, unsigned int, flags, unsigned int, event_f_flags)
 		return PTR_ERR(group);
 
 	/* Enforce groups limits per user in all containing user ns */
-	group->fanotify_data.ucounts = inc_ucount(user_ns, current_euid(),
-						  UCOUNT_FANOTIFY_GROUPS);
-	if (!group->fanotify_data.ucounts)
-		return -EMFILE;
+	ucounts = inc_ucount(user_ns, current_euid(), UCOUNT_FANOTIFY_GROUPS);
+	if (IS_ERR(ucounts))
+		return PTR_ERR(ucounts) == -ENOSPC ? -EMFILE : PTR_ERR(ucounts);
 
+	group->fanotify_data.ucounts = ucounts;
 	group->fanotify_data.flags = flags | internal_flags;
 	group->memcg = get_mem_cgroup_from_mm(current->mm);
 	group->user_ns = get_user_ns(user_ns);
diff --git a/fs/notify/inotify/inotify_user.c b/fs/notify/inotify/inotify_user.c
index 5f19c24..3fed786 100644
--- a/fs/notify/inotify/inotify_user.c
+++ b/fs/notify/inotify/inotify_user.c
@@ -579,6 +579,7 @@ static int inotify_new_watch(struct fsnotify_group *group,
 			     u32 arg)
 {
 	struct inotify_inode_mark *tmp_i_mark;
+	struct ucounts *ucounts;
 	int ret;
 	struct idr *idr = &group->inotify_data.idr;
 	spinlock_t *idr_lock = &group->inotify_data.idr_lock;
@@ -597,9 +598,10 @@ static int inotify_new_watch(struct fsnotify_group *group,
 		goto out_err;
 
 	/* increment the number of watches the user has */
-	if (!inc_inotify_watches(group->inotify_data.ucounts)) {
+	ucounts = inc_inotify_watches(group->inotify_data.ucounts);
+	if (IS_ERR(ucounts)) {
 		inotify_remove_from_idr(group, tmp_i_mark);
-		ret = -ENOSPC;
+		ret = PTR_ERR(ucounts);
 		goto out_err;
 	}
 
@@ -642,6 +644,7 @@ static struct fsnotify_group *inotify_new_group(unsigned int max_events)
 {
 	struct fsnotify_group *group;
 	struct inotify_event_info *oevent;
+	struct ucounts *ucounts;
 
 	group = fsnotify_alloc_group(&inotify_fsnotify_ops,
 				     FSNOTIFY_GROUP_USER);
@@ -665,14 +668,14 @@ static struct fsnotify_group *inotify_new_group(unsigned int max_events)
 
 	spin_lock_init(&group->inotify_data.idr_lock);
 	idr_init(&group->inotify_data.idr);
-	group->inotify_data.ucounts = inc_ucount(current_user_ns(),
-						 current_euid(),
-						 UCOUNT_INOTIFY_INSTANCES);
-
-	if (!group->inotify_data.ucounts) {
+	ucounts = inc_ucount(current_user_ns(), current_euid(),
+			     UCOUNT_INOTIFY_INSTANCES);
+	if (IS_ERR(ucounts)) {
 		fsnotify_destroy_group(group);
-		return ERR_PTR(-EMFILE);
+		return PTR_ERR(ucounts) == -ENOSPC ? ERR_PTR(-EMFILE) :
+						     ERR_CAST(ucounts);
 	}
+	group->inotify_data.ucounts = ucounts;
 
 	return group;
 }
diff --git a/ipc/namespace.c b/ipc/namespace.c
index 69a7c94..90b8576 100644
--- a/ipc/namespace.c
+++ b/ipc/namespace.c
@@ -43,10 +43,9 @@ static struct ipc_namespace *create_ipc_ns(struct user_namespace *user_ns,
 	struct ucounts *ucounts;
 	int err;
 
-	err = -ENOSPC;
  again:
 	ucounts = inc_ipc_namespaces(user_ns);
-	if (!ucounts) {
+	if (IS_ERR(ucounts)) {
 		/*
 		 * IPC namespaces are freed asynchronously, by free_ipc_work.
 		 * If frees were pending, flush_work will wait, and
@@ -54,6 +53,7 @@ static struct ipc_namespace *create_ipc_ns(struct user_namespace *user_ns,
 		 */
 		if (flush_work(&free_ipc_work))
 			goto again;
+		err = PTR_ERR(ucounts);
 		goto fail;
 	}
 
diff --git a/kernel/cgroup/namespace.c b/kernel/cgroup/namespace.c
index 7666033..b78bf7b 100644
--- a/kernel/cgroup/namespace.c
+++ b/kernel/cgroup/namespace.c
@@ -63,8 +63,8 @@ struct cgroup_namespace *copy_cgroup_ns(u64 flags,
 		return ERR_PTR(-EPERM);
 
 	ucounts = inc_cgroup_namespaces(user_ns);
-	if (!ucounts)
-		return ERR_PTR(-ENOSPC);
+	if (IS_ERR(ucounts))
+		return ERR_CAST(ucounts);
 
 	/* It is not safe to take cgroup_mutex here */
 	spin_lock_irq(&css_set_lock);
diff --git a/kernel/pid_namespace.c b/kernel/pid_namespace.c
index 127a5fd..f2f16ab 100644
--- a/kernel/pid_namespace.c
+++ b/kernel/pid_namespace.c
@@ -89,8 +89,10 @@ static struct pid_namespace *create_pid_namespace(struct user_namespace *user_ns
 	if (level > MAX_PID_NS_LEVEL)
 		goto out;
 	ucounts = inc_pid_namespaces(user_ns);
-	if (!ucounts)
+	if (IS_ERR(ucounts)) {
+		err = PTR_ERR(ucounts);
 		goto out;
+	}
 
 	err = -ENOMEM;
 	ns = kmem_cache_zalloc(pid_ns_cachep, GFP_KERNEL);
diff --git a/kernel/time/namespace.c b/kernel/time/namespace.c
index 635f7e5..f452cc4 100644
--- a/kernel/time/namespace.c
+++ b/kernel/time/namespace.c
@@ -85,10 +85,11 @@ static struct time_namespace *clone_time_ns(struct user_namespace *user_ns,
 	struct ucounts *ucounts;
 	int err;
 
-	err = -ENOSPC;
 	ucounts = inc_time_namespaces(user_ns);
-	if (!ucounts)
+	if (IS_ERR(ucounts)) {
+		err = PTR_ERR(ucounts);
 		goto fail;
+	}
 
 	err = -ENOMEM;
 	ns = kzalloc_obj(*ns, GFP_KERNEL_ACCOUNT);
diff --git a/kernel/ucount.c b/kernel/ucount.c
index 94b7050..52e8fb4 100644
--- a/kernel/ucount.c
+++ b/kernel/ucount.c
@@ -215,12 +215,20 @@ static inline bool atomic_long_inc_below(atomic_long_t *v, long u)
 	return true;
 }
 
+/*
+ * Return: the charged ucounts, ERR_PTR(-ENOMEM) if it cannot be allocated, or
+ * ERR_PTR(-ENOSPC) if a limit of @ns or of one of its ancestors is reached.
+ */
 struct ucounts *inc_ucount(struct user_namespace *ns, kuid_t uid,
 			   enum ucount_type type)
 {
 	struct ucounts *ucounts, *iter, *bad;
 	struct user_namespace *tns;
+
 	ucounts = alloc_ucounts(ns, uid);
+	if (!ucounts)
+		return ERR_PTR(-ENOMEM);
+
 	for (iter = ucounts; iter; iter = tns->ucounts) {
 		long max;
 		tns = iter->ns;
@@ -235,7 +243,7 @@ fail:
 		atomic_long_dec(&iter->ucount[type]);
 
 	put_ucounts(ucounts);
-	return NULL;
+	return ERR_PTR(-ENOSPC);
 }
 EXPORT_SYMBOL_FOR_MODULES(inc_ucount, "binfmt_misc");
 
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 5b04619..247e201 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -97,8 +97,10 @@ int create_user_ns(struct cred *new)
 		goto fail;
 
 	ucounts = inc_user_namespaces(parent_ns, owner);
-	if (!ucounts)
+	if (IS_ERR(ucounts)) {
+		ret = PTR_ERR(ucounts);
 		goto fail;
+	}
 
 	/*
 	 * Verify that we can not violate the policy of which files
diff --git a/kernel/utsname.c b/kernel/utsname.c
index 1ebf87e..486e124 100644
--- a/kernel/utsname.c
+++ b/kernel/utsname.c
@@ -40,10 +40,11 @@ static struct uts_namespace *clone_uts_ns(struct user_namespace *user_ns,
 	struct ucounts *ucounts;
 	int err;
 
-	err = -ENOSPC;
 	ucounts = inc_uts_namespaces(user_ns);
-	if (!ucounts)
+	if (IS_ERR(ucounts)) {
+		err = PTR_ERR(ucounts);
 		goto fail;
+	}
 
 	err = -ENOMEM;
 	ns = kmem_cache_zalloc(uts_ns_cache, GFP_KERNEL);
diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
index 217021e..1fe3980 100644
--- a/net/core/net_namespace.c
+++ b/net/core/net_namespace.c
@@ -565,8 +565,8 @@ struct net *copy_net_ns(u64 flags,
 		return get_net(old_net);
 
 	ucounts = inc_net_namespaces(user_ns);
-	if (!ucounts)
-		return ERR_PTR(-ENOSPC);
+	if (IS_ERR(ucounts))
+		return ERR_CAST(ucounts);
 
 	net = net_alloc();
 	if (!net) {
-- 
2.56.1

