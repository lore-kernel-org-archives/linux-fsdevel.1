Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819301;
	b=0vfVg+zwIxW4p9kNyZ6N39S7vWFZ2mgmZTMH9NBNMbQ+6GhK/y5PXdwSad4u6sMMsYBm
	 NjLtxCU95zIk1tqh9mdjHPTXtqDqtkGA/dh/r9imXtiSdcLgan7qkKzCC8kVW/OmkUBUb
	 c6uYwbbNm44A5B1WaAuo7XYYfaXM+fGcjORSbh6Akwa6cQVl26HB1kr62xMqF0D1kz8kJ
	 kusnDuOHY8RevEpPrHelp6V6pLDW+zVURF3j7WQO4e4W9Z+nIA31m4/VkfXVKVfWd11SE
	 2DZywBbEE1/lkLs92C6mMvDQ4onzUhSTBNGRaMDmrj8pUf+wR8NUPRE7gdOkNecgYMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d05dg1Q5Q1YZpbojfj1DY785gSfnwidLeRZUi0FSR+Y=;
	b=JAPdry2vTdXgm9742cYRvWxJUFhQgH4hH0qIffh34fkjjhLpGisR9ygp20F2FmX0l1y2
	 /xO1txac1UtSsIT2jc17Incw+KWFlif4tFU2sTi5K9k+o7affog0iBUDrWTIq9CSCy87e
	 j26NSkb3PkBqsQcC+KxJmrQoTfFCP/TKn+USmJtAUHaTxbCoEf96T1sA9kjLAm6okImEV
	 tMmTRUU0PVK8qu8rHVFSMP2UeOmA7zCJIHk9pzKm5PVeLul4gbDeg/WgxRe9LiigITCYV
	 PmUg2VeZDJ0t1b/ISxydn8+C3kg346rIQ0wEYxPrL4VqlLCnnuNq/f7cNhf6mnN/P9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4YS9uJb;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80BB606A682
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 12:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E80BB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4YS9uJb
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so5739665ad.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 04:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819300; x=1797424100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d05dg1Q5Q1YZpbojfj1DY785gSfnwidLeRZUi0FSR+Y=;
        b=y4YS9uJbc/BMp+WGd+S+VAE2X4DYUQHU0TNfQRn0NTm+YjqW4Zwh3FAOXXDd1KmtT+
         6DL2n6vmUwnGccviJ0NNMZxq9cMIwOL5R6j3gdL0Hh7mPTY5Zqs1eXIM55I2Zxe+4Ov7
         IsLWzFYl0ubs/Z/BruzAQEd4GeCktmCglbPmZ4+8aHKJ4BGD95j7rZbu0Kf93gnzykaS
         17Utacrldlp0EcngZx1n3dObk2kEdmNBJN+3Xp0/3OE3FCiB/EJ0AECEo+El+hLXS0b+
         W3Xte0efbO+XpiVRd4C00jhKdUOmK+386X3/iGOBZF8+dHs6TiIKwlEfDBsUD5uk4FuK
         wLuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819300; x=1797424100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d05dg1Q5Q1YZpbojfj1DY785gSfnwidLeRZUi0FSR+Y=;
        b=TPa3ZwOHUVbRzcvRZ/2T2OAFpQXFvfJ7OWnWUrTLpQhlS86XaqG/b2exsyn5dcRjcG
         4HhdC+3Xs5oqIeAMiDQKmMosmQLc+i1bpMMie3Ber+lKB8IkVBzKM2V24pgisZbsJp8p
         OI4HztXxL1F9uKTT6jCn06cCWL1+vVNhhoWtCZ6vGx3VKFA4iofCzdBXNZqt5bCllCRF
         mgYXfpu5p/dkoGnfrIiItSVUWOqvZJjMHPugkbNHZKNjB+1kLQ6ylnHIwo4zHvYHsx0f
         wteg4gQ0eI7lu9iopZsc52y7Ko+xoBAB8AP/zeJqOt1yGmXkTTdD6Q5a8jTZ+df7mfwD
         ty2A==
X-Forwarded-Encrypted: i=1; AL+hErEWiQbc/2r3xxJYAPnef1DCYcipSAX9z5qR4tjrQekVDbsezC17TKZOBmipvudQv+2ONiTP69c08KX5vjV4@vger.kernel.org
X-Gm-Message-State: AB4q+uEep11xI9NNn/bQeKTJiarla09TAJTnVdvI//F/qxCU+ShzJLGu
	FIJhP67exotjN0qlhohxgFooKbJtiIc7tKtdc9FT83qz3eU9b8nLbolP
X-Gm-Gg: AZFdTZfKomJr50gwc3K/12LUVPlQAIruCKeVHZYbkMK+bF0X3Ch2YVLAHsHaXFC7ZSZ
	iA7ky/reRleuTDJ4msYWueZlZjPjskZ0fvHfnZXLyqFrhAmFHXCVW735p8G0R4WimqEVxau3B/v
	ii1AgR6cAvgy/rXGV7fi/7A32B9ympEqXoIHf2PlcC51VviJFWW5/1vFVcv9e8OfpD4dpVPEHsN
	JRVRe7nLzS9U9VGGPceNI7BrR1EhA+UEC2cni5eyALZ3FFSKFh6D7MGu9uUsMfQ3HM9CrSwsSb0
	guVz7nwBwAgwW5ufE/8wzjeYWe9/LW6BwTE6OPMuYCZ48jZaECp6BsGw97TRuXwA4RrB188rWKd
	TCmgYyhV6J50jJ8KQAeGPk+FkjRzlfFmRCyF/e6AMcuO38IdXsmEmNiU1fGRXqDaEGDT5ava1Hf
	682yeUhxxAC/tn5v6MD8KtAVzMJardUBbs14OSMr8r8JO9a7C4bFECxvvgDaNORhRGhsDSDlljl
	BsC+Vu0TVeHXnNrNPynS+eUN23theLnF7VXHyZvaO/RRoZkibwmyelF8WyoQKm4dS4vJbLDmqnv
	7r08kDdvaXksyZi04zOtAkH2WCHQNE6YkkjGcoqyaSNA3mG0A1xNz2b1MKup4gED5BWF6nPotij
	Sjdz1LESKBh8qcHXKSi7huCZWPaqBud8rYDJeSM1h
X-Received: by 2002:a17:902:ebc1:b0:2ed:2d16:ceac with SMTP id d9443c01a7336-2f42c4278abmr26873385ad.36.1796819300168;
        Wed, 09 Dec 2026 04:28:20 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5713sm15528725ad.21.2026.12.09.04.28.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:28:19 -0800 (PST)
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
Subject: [PATCH v3 1/2] filelock: don't hand out a delegation that was just recalled
Date: Wed,  9 Dec 2026 12:28:05 +0000
Message-ID: <20261209122806.87651-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209122806.87651-1-dennylin0707@gmail.com>
References: <20261209122806.87651-1-dennylin0707@gmail.com>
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
-EAGAIN for one to two lease break times. Both are called with flc_lock
held, so a delegation that is set while the recall is going on cannot
get past the check. A holder that changes the delegation it already
has, for example to downgrade it, is not refused.

__break_lease(), generic_add_lease(), struct file_lock_context,
F_SETLEASE and nfsd are not changed. A holder that returned its
delegation at once is refused as well until the time is over. As in
nfsd, the bloom filters can refuse an inode that was not recalled, and
a user who causes many recalls can fill them up, so that F_SETDELEG
fails with -EAGAIN for everyone until they are cleared.

The block is per inode and per recall. It does not cover holders that
take turns on several inodes of one operation and let their delegations
time out each time, like the four that vfs_rename() can wait for; each
turn costs them a lease break time. Nor does it cover the owner of a
directory who keeps putting a new file with a new delegation under a
name that a rename waits for, until the bloom filters fill up.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 110 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 110 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7fcec05..5a3aef8c7519 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -61,6 +61,7 @@
 #include <linux/rcupdate.h>
 #include <linux/pid_namespace.h>
 #include <linux/hashtable.h>
+#include <linux/jhash.h>
 #include <linux/percpu.h>
 #include <linux/sysctl.h>
 
@@ -641,6 +642,113 @@ static const struct lease_manager_operations lease_manager_ops = {
 	.lm_open_conflict = lease_open_conflict,
 };
 
+/*
+ * Like nfsd, don't hand out a delegation that is set with F_SETDELEG
+ * again straight away after one on the same inode was recalled. The
+ * recalled inodes are kept in a pair of bloom filters, one for the
+ * current lease break time and one for the one before.
+ */
+#define DELEG_BLOCK_BITS	1024
+
+static DEFINE_SPINLOCK(deleg_block_lock);
+static struct deleg_bloom {
+	u64		period;
+	int		new;
+	DECLARE_BITMAP(set[2], DELEG_BLOCK_BITS);
+} deleg_block;
+
+static u32 deleg_block_hash(struct inode *inode)
+{
+	return jhash_3words(lower_32_bits(inode->i_ino),
+			    upper_32_bits(inode->i_ino), inode->i_generation,
+			    hash_ptr(inode->i_sb, 32));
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
+	u64 period = div_u64(ktime_get_seconds(), break_time);
+
+	if (period == deleg_block.period)
+		return;
+	if (period == deleg_block.period + 1) {
+		deleg_block.new = !deleg_block.new;
+		bitmap_zero(deleg_block.set[deleg_block.new], DELEG_BLOCK_BITS);
+	} else {
+		bitmap_zero(deleg_block.set[0], DELEG_BLOCK_BITS);
+		bitmap_zero(deleg_block.set[1], DELEG_BLOCK_BITS);
+	}
+	deleg_block.period = period;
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
+	set = deleg_block.set[deleg_block.new];
+	__set_bit(hash % DELEG_BLOCK_BITS, set);
+	__set_bit((hash >> 10) % DELEG_BLOCK_BITS, set);
+	__set_bit((hash >> 20) % DELEG_BLOCK_BITS, set);
+	spin_unlock(&deleg_block_lock);
+}
+
+static bool deleg_blocked(struct inode *inode)
+{
+	int break_time = READ_ONCE(lease_break_time);
+	u32 hash = deleg_block_hash(inode);
+	bool blocked;
+
+	if (break_time <= 0)
+		return false;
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
+	.lm_change = lease_modify,
+	.lm_setup = lease_setup,
+	.lm_open_conflict = deleg_open_conflict,
+};
+
 /*
  * Initialize a lease, use the default lock manager operations
  */
@@ -2157,6 +2265,8 @@ static int do_fcntl_add_lease(unsigned int fd, struct file *filp, unsigned int f
 	fl = lease_alloc(filp, flavor, arg);
 	if (IS_ERR(fl))
 		return PTR_ERR(fl);
+	if (flavor == FL_DELEG)
+		fl->fl_lmops = &deleg_manager_ops;
 
 	new = fasync_alloc();
 	if (!new) {
-- 
2.43.0

