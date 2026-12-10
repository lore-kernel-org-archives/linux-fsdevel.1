Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946089;
	b=0TuFoRDsxWZNsBwRRY99k/T/JEZh6zT5S28HoI3KMZNq1F+eGqs8xzKKDCzAPBbvTYCP
	 cwuDzL6QM6KdQo0fl2pXxGOex+SbicjEm+lfflb7M79KoCgiiWb4TlczVMvRvS24mwVkc
	 hHI3nHsA+Tmvh3JkxwaXx011KZ3UVxbpbcff9CyruhkvEdvPAYo0UN+mLz+X5aEYI8LfD
	 x5pYeJ1HlW8Gw5W/mskMXjIH5qumhqT8KRiHsf2N63ZFW1nxuwRm3hoAZXzyA8zH42lcE
	 NoozvSGnhm6AYPagY59kUFD3xxlZCtvgVDmkjJbHxiY4Y48fvdNYruJC/pa1KllsSBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T72PPGIuw9wVoWbR5xMDFmMlZTqpQGjpRjcwt4UiQxs=;
	b=neiAAlpp3kwkyQXy2XRucbiAOJAmWY42D63SzyHfNU74HX+x9I5mpH10GejE/l36hOsY
	 BjR4Wou8OO2oBy6F9yP8lPq/zNqw37iRflHK8VCXeTdbRe7rtKC0qHYFcSWuC4hl5sOFu
	 3m81+m1BqICIbJgfMPkS5ieqgpqVjGlAVUN3UE5WFC+DSucryzSL7Mp52djOlUnNExky3
	 I3Be/sfaiEyHpvpocZEPZhdn+402SETp62NSRA5OBKWuTQOzAACxPei5FOCuU2B5TvbtF
	 1CKn6v/ynGPKZcnL7EGH7OUhHXtk4q45BIOZZj7V8xrIMMDD8ZbbchNd07i+ToxNPbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCcdUSOq;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD59F606A330
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 23:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD59F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCcdUSOq
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso51247eec.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 15:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946088; x=1797550888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T72PPGIuw9wVoWbR5xMDFmMlZTqpQGjpRjcwt4UiQxs=;
        b=dCcdUSOqbBMHXPQWtq2pXcXOfkELAFh+auPB/0IEp1ZmiOzxmgHOoU+HFv54wiSnAL
         ruXZ0zIiVW2JDRYvtoURZfFA4KBq6/SafgPJcqyCBHxMLBXJZa2dami5xvUykU8FfJ2m
         k3Oe3pz8HK5T5m2bcBDezOVszfaPsJkxHoRMEgHj4Uibpf/FvZt2luaG3IecBQ3OSFfu
         3lKPZXVVjCeBelXRl9qmEaRJqneFX8poRLoTV9pyAGQiAwwh+088KkTr+hcFRIVI6PvY
         qeevJwoqLvsB8dP3fxNkdSS+/oJWXcVW1XMJIg2YPtW/tj8vQGJkwbSrGiILltHFIg6e
         bEvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946088; x=1797550888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T72PPGIuw9wVoWbR5xMDFmMlZTqpQGjpRjcwt4UiQxs=;
        b=ABKrUMv9W++PO+XKRaGUVXPZlMJvohnSJZk3sB7puAqJt7MHkOIYP5RE9ipSijqmGK
         H2U6NXMWZ/oKMhBSQSZ8biWq4F5vS165wQvdCN6nUu+DtRga95Oe0mQFlItZVKHArGg9
         FR0Q4zpKL8gWNzCycQx9un+aehleYcF4+F6XjWT8F6yuNYHLXJGnk4hu6jN5DLTuln71
         Vx7snPpinsWBa/ct5nO8cqsKT4krj+UhH/razIY268NYPXq3ZbVNssPSV4XF7C780YUO
         8LAWSbSMMPGJoL/XBcVImz+53tS9kxvOXiagNpfMTirsOaK40s13SsB8WD4uhpEoCN7M
         1uUg==
X-Forwarded-Encrypted: i=1; AL+hErHFRSbckErelIKS3xN2cLuTWJST2EjM3N+nP0b1rQ/Tjno00lfjKUqY6KhENLUait8WRESNgddOA5Sq2kkd@vger.kernel.org
X-Gm-Message-State: AB4q+uHSZCx5Nb8nOjCPWkPWq3fICNFF6ZQLLH0fRUFTuXKbRUa3xXev
	/rhnnjtaVFiGCEz8517gnkthjja4oyKmG+o1Jws+x1f713zAYtq9Ygvo
X-Gm-Gg: AZFdTZegBayfTKak9Hfav4Aj1vefX2wdskxKed3ys6+KQMvWvwLyTq+y8cZwy8PvRFp
	e1f8X0RcJBlcKN/mMFNCom8C60nyGLcHXeN9QARtcWKhpapPNnH9rsj/fTbzMHoSxHv7c+XrFh4
	0tyi/7Rtf10c7qRNHMAWt4rvg9ILgo7zbYHB/iqo3+p4FslhRgfyYirK64CgtiYPbocupsyOzUo
	vLwXfvPDYKEoYuqczwxDxJUBy9n8uL7fuIQPJ7eQNDKsd+FFqdPqBuNqwMGqYNeUuE1Qur/gELC
	3BCGcKulFpCfMO1Sh5x8fG4Uv06J/Y2Dlf3nqtbdyddVNqnGA1/J56uQG7BJCzQwDaHBKC0nYug
	w+fI6U6DarIDPwWiV0WsE08HIPLfxIRW1VYcTf7R1Ew7pikkarQ2qIFkYwN/lXMNu9asx++DgBn
	+IQC+NGMI93y4Gi5bqELgJVsfq1bYr2NmyqV3EDCj0+rBinZEUCT4shmewQ2SzwWwHs6yQIC+fg
	ghmatD2TJ3kgmgbCi9PlGVZiuxjKk2jxgN0CqWngdVicqkViUZxiueiwYisbiYzHJDVYgOYsx6n
	cZHIuj0hlkW0zDXjOiGVJmYGczn7okyqD3zWiA3iORFKn+ogupHBKOmbYa7RgQyDBoLUQb0hbxR
	Bfe6PsKvECYJJfb/vbbV7aerksw9iYWhEhA6zDSGeeijvo5cVuyNmKu0NmfZRVA==
X-Received: by 2002:a05:7301:3c0b:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-389e361fa2emr729018eec.20.1796946087901;
        Thu, 10 Dec 2026 15:41:27 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e46e4dedsm1384339eec.24.2026.12.10.15.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:41:27 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	mjguzik@gmail.com,
	dai.ngo@oracle.com,
	zhaogongyi@bytedance.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	linux-fsdevel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v4 1/2] filelock: don't hand out a delegation that was just recalled
Date: Thu, 10 Dec 2026 23:41:07 +0000
Message-ID: <20261210234108.29596-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210234108.29596-1-dennylin0707@gmail.com>
References: <20261210234108.29596-1-dennylin0707@gmail.com>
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

unlink(), rename(), chmod() and the like get -EWOULDBLOCK from
try_break_deleg() when the file is delegated, drop their locks, wait in
break_deleg_wait() until the delegation is gone and start over. Nothing
keeps a new delegation from being set on the inode in the meantime.

With F_SETDELEG the owner of a file can do that from userspace: remove
the delegation when it is recalled and request it again right away. The
new delegation was never broken, so it has no break time and its holder
is not signalled, and __break_lease() keeps waiting for it. unlink(),
rename(), chmod() and chown() of the file then hang for as long as the
new delegation is kept, no matter who calls them and what
lease-break-time is set to. A delegation on a directory does the same
to a create in that directory.

nfsd does not hand out a delegation on a file again for a while after
it had to recall one, and keeps track of that by itself. Do the same for
F_SETDELEG with a lease manager of its own: its ->lm_break notes the
inode in a pair of bloom filters, like blocked_delegations in nfsd, and
its ->lm_open_conflict refuses a new delegation on a noted inode with
-EAGAIN for two to four lease break times. Both are called with flc_lock
held, so a delegation that is set while the recall is going on cannot
get past the check. A holder that changes the delegation it already
has, for example to downgrade it, is not refused.

The breaker can wait for more than a lease break time. Its timer can
fire late, and when a recalled delegation goes away after its break
time, __break_lease() gives the next one on the inode another lease
break time. So the inode is noted again when a recalled delegation is
given up (->lm_change) or times out (->lm_breaker_timedout). A
delegation whose file is closed goes away without the lease manager,
which is why the block is two lease break times at least.

__break_lease(), generic_add_lease(), struct file_lock_context,
F_SETLEASE and nfsd are not changed. A holder that returned its
delegation at once is refused as well until the time is over. As in
nfsd, the bloom filters can refuse an inode that was not recalled, and
a user who causes many recalls can fill them up, so that F_SETDELEG
fails with -EAGAIN for everyone until they are cleared.

The block is per inode. It does not cover the owner of a directory who
keeps putting a new file with a new delegation under a name that a
rename waits for, until the bloom filters fill up. Nor does it cover a
holder with several delegations on the inode who closes them one after
the other, each after its break time, so that the breaker waits longer
than the block, and then races the breaker for a new one. Recalls of
nfsd delegations are not noted either.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 136 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7fcec05..c6c5558e7e49 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -61,6 +61,7 @@
 #include <linux/rcupdate.h>
 #include <linux/pid_namespace.h>
 #include <linux/hashtable.h>
+#include <linux/jhash.h>
 #include <linux/percpu.h>
 #include <linux/sysctl.h>
 
@@ -641,6 +642,139 @@ static const struct lease_manager_operations lease_manager_ops = {
 	.lm_open_conflict = lease_open_conflict,
 };
 
+/*
+ * Like nfsd, don't hand out a delegation that is set with F_SETDELEG
+ * again straight away after one on the same inode was recalled. The
+ * recalled inodes are kept in a pair of bloom filters, one for the
+ * current two lease break times and one for the two before.
+ */
+#define DELEG_BLOCK_BITS	1024
+
+static DEFINE_SPINLOCK(deleg_block_lock);
+static struct deleg_bloom {
+	int		entries, old_entries;
+	time64_t	swap_time;
+	int		new;
+	DECLARE_BITMAP(set[2], DELEG_BLOCK_BITS);
+} deleg_block;
+
+static u32 deleg_block_hash(struct inode *inode)
+{
+	return jhash_3words(lower_32_bits(inode->i_ino),
+			    upper_32_bits(inode->i_ino), inode->i_generation,
+			    inode->i_sb->s_dev);
+}
+
+static bool deleg_block_test(unsigned long *set, u32 hash)
+{
+	return test_bit(hash % DELEG_BLOCK_BITS, set) &&
+	       test_bit((hash >> 10) % DELEG_BLOCK_BITS, set) &&
+	       test_bit((hash >> 20) % DELEG_BLOCK_BITS, set);
+}
+
+static void deleg_block_age(int break_time)
+{
+	time64_t interval = 2 * (time64_t)break_time;
+	time64_t age = ktime_get_seconds() - deleg_block.swap_time;
+
+	if (age < interval)
+		return;
+	if (age < 2 * interval) {
+		deleg_block.entries -= deleg_block.old_entries;
+		deleg_block.old_entries = deleg_block.entries;
+		deleg_block.new = !deleg_block.new;
+		bitmap_zero(deleg_block.set[deleg_block.new], DELEG_BLOCK_BITS);
+		deleg_block.swap_time += interval;
+	} else {
+		deleg_block.entries = 0;
+		deleg_block.old_entries = 0;
+		bitmap_zero(deleg_block.set[0], DELEG_BLOCK_BITS);
+		bitmap_zero(deleg_block.set[1], DELEG_BLOCK_BITS);
+	}
+}
+
+static void deleg_block_add(struct inode *inode)
+{
+	int break_time = READ_ONCE(lease_break_time);
+	u32 hash = deleg_block_hash(inode);
+	unsigned long *set;
+
+	if (break_time <= 0)
+		return;
+	spin_lock(&deleg_block_lock);
+	deleg_block_age(break_time);
+	if (!deleg_block.entries)
+		deleg_block.swap_time = ktime_get_seconds();
+	set = deleg_block.set[deleg_block.new];
+	__set_bit(hash % DELEG_BLOCK_BITS, set);
+	__set_bit((hash >> 10) % DELEG_BLOCK_BITS, set);
+	__set_bit((hash >> 20) % DELEG_BLOCK_BITS, set);
+	deleg_block.entries++;
+	spin_unlock(&deleg_block_lock);
+}
+
+static bool deleg_blocked(struct inode *inode)
+{
+	int break_time = READ_ONCE(lease_break_time);
+	u32 hash;
+	bool blocked;
+
+	if (break_time <= 0 || !READ_ONCE(deleg_block.entries))
+		return false;
+	hash = deleg_block_hash(inode);
+	spin_lock(&deleg_block_lock);
+	deleg_block_age(break_time);
+	blocked = deleg_block_test(deleg_block.set[0], hash) ||
+		  deleg_block_test(deleg_block.set[1], hash);
+	spin_unlock(&deleg_block_lock);
+	return blocked;
+}
+
+static bool
+deleg_break_callback(struct file_lease *fl)
+{
+	deleg_block_add(file_inode(fl->c.flc_file));
+	return lease_break_callback(fl);
+}
+
+static int
+deleg_change(struct file_lease *fl, int arg, struct list_head *dispose)
+{
+	if (arg == F_UNLCK && lease_breaking(fl))
+		deleg_block_add(file_inode(fl->c.flc_file));
+	return lease_modify(fl, arg, dispose);
+}
+
+static bool
+deleg_breaker_timedout(struct file_lease *fl)
+{
+	deleg_block_add(file_inode(fl->c.flc_file));
+	return true;
+}
+
+static int
+deleg_open_conflict(struct file *filp, const int arg)
+{
+	struct inode *inode = file_inode(filp);
+	struct file_lock_context *ctx = locks_inode_context(inode);
+	struct file_lease *fl;
+
+	list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
+		if (fl->c.flc_file == filp)
+			return lease_open_conflict(filp, arg);
+	if (deleg_blocked(inode))
+		return -EAGAIN;
+	return lease_open_conflict(filp, arg);
+}
+
+static const struct lease_manager_operations deleg_manager_ops = {
+	.lm_break = deleg_break_callback,
+	.lm_change = deleg_change,
+	.lm_setup = lease_setup,
+	.lm_open_conflict = deleg_open_conflict,
+	.lm_breaker_timedout = deleg_breaker_timedout,
+};
+
 /*
  * Initialize a lease, use the default lock manager operations
  */
@@ -2157,6 +2291,8 @@ static int do_fcntl_add_lease(unsigned int fd, struct file *filp, unsigned int f
 	fl = lease_alloc(filp, flavor, arg);
 	if (IS_ERR(fl))
 		return PTR_ERR(fl);
+	if (flavor == FL_DELEG)
+		fl->fl_lmops = &deleg_manager_ops;
 
 	new = fasync_alloc();
 	if (!new) {
-- 
2.43.0

