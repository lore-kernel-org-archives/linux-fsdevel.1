Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590646;
	b=xx0OW4vbCSHH16apVpn+Ys0oJ5AkbeahAPQFt2dFDtA/FI82OTMbAEsX93FF5RPGl/dR
	 1HABtZKzfXUIfJRhulSROpQUB4U/TGREKKxTaM8E5HaO1+k2QE3ZruSGFHI0GY+EosbMK
	 Z7ESa9+/QbYGViiJsvWqHBh/zxiR22sRvBKd5EgE2j48vG1Y8t+jrLfAesC068z5FgajO
	 8K+ykyCzUCd2lNcnurVOvslbRkQm/B5vJ1sZnSja9/PJAQtsjd0LT00AN4D8UGSAl2OZx
	 2R/Ti3qXbyOnemw/u/zYO1GfQWxaou8QGE77j7d0G0rkAsodE0Kl8u6UP8D+SZfjiQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/0L/afrsSze0f8wBLQKDTRTsD292UqeLivpcVOdXagE=;
	b=AQAPEkpZiid+39GPJFv00J4+iTYKaGwHAVsgSCVmh+Axlq1iZVPkqfAhRrCcMZ0GlOp6
	 34Q3AEr3VFMdDUBgPOscQ6yYh11BphcHAk+Fvi30a4wFFq/vFThDl72w7v1Ro2VUzI3Q5
	 plwzYDmfUUaST3d0FYV8Oe+anNMtcJgzU2tC+FgFUYAsJWjAXZOSWz/1DtVXJ0uUaCB6N
	 iSP5ojEOxk9ARjKDcmw2F1b5Ubj+ciE3lWEcydo030JwbhXqZ/EJ3Qm1b1SDOKDM6PCkk
	 MvlObXRIdC11g+cfuPa0rUwuCsh6Im+2oimTZA93rYBVBnvNy5gEVGpqtxhafT4AL/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH8uVN6G;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD4D606A688
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD4D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fH8uVN6G
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-389ac2a1c91so153365eec.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590645; x=1798195445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/0L/afrsSze0f8wBLQKDTRTsD292UqeLivpcVOdXagE=;
        b=fH8uVN6GBFr/cm/cIPOBzpmZjD9eqiqcGgGWrZ0zT99sa5PZhoqpy93cLkqr2QK5xs
         7kAo6XsYQQBRJR+P6aClHPnbVy1/P684O3XClmlLAIsq5z9BnFY14hsWMOj1uOkV2/Iv
         v58goEknw7IAcG9p26egLMF4OIV0VnVVGfudSjOd5VHh7DjVJGlAOEZImFeL7sGRv7Kk
         O/TCjkzA5m3GxDIGE3a9AJ1TrzcMsQxJxQI33BFIHvdtPk6hKzmN5bpYX+RqcY7SCFlc
         GSsi45Nf24fzkDz80jDYW0FmTNe0ARMKzNkGu57eu/B9lWp6lyPjYrJFioCdeq0gP/91
         kUIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590645; x=1798195445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/0L/afrsSze0f8wBLQKDTRTsD292UqeLivpcVOdXagE=;
        b=pBgjesKUC2tCBFMJFPRTJW4bFJVNWjxUptCtJwIvgpWXlOs2DKrDmBsoCqWm4lE818
         QZJaDsy9OohPvBApFWvoqQU8yr1MX+VZT3HLYpj+38MB5iljRMqROdJPs6a4H8UX5YQ1
         df+Cm5mtY7p46Djscf6NTqlUsVcoCYWiQvOePopokAXLBARtJRJf1LboEwlO6SB6AzYK
         SnZd/y9Wj62llwVTGVyYTXcJVI+Gz2IgeJVs+Fau58Ii4AJ9H8qrZNoIyS9kBjGdmLxF
         4P6Hg3yaPX8it+0RSKVeYb5E+CsTdYSGaZYrwfJWi5+IWVU18AXks5J8Y/Z0cEKEr0vp
         z8qA==
X-Forwarded-Encrypted: i=1; AL+hErG5JFF7wiUDIppnvAkqi2HVubCDmHRn9nwykf/XLyULr4Dy/WjFzOnEKd8lkXzHV2C2Mu9D62xjaio5WSdH@vger.kernel.org
X-Gm-Message-State: AB4q+uGQHDbAq1xvb0Gke9V/N45PfIlQCJn13wvinZcasNVqnNs5y7K1
	XbWL/lPzUdzuDVjooXOUDFqCbKKUdDE5139EO9XHysRukfvEVh8lH+8L
X-Gm-Gg: AZFdTZc6QbFJRfejkqBehf+wnhRvMCh2OYc8j+s6YwA9Z2lToZqaAAopAeUwW4UOIAW
	A9K8XkH8WZgO3f4uZUCCRiU+qfxxqeZ413LiJom74N/d8Em+1tkXfOeZkyZs/swUXzjYUWYqAkn
	zN8e/jVfWiMmu1ipUXXqHiEnl51IJl63CnJz3Twd5U+APtM10a8m+hmA1YRUcwFP39D6X13mX7e
	SagF6qvNPh5M/usY8574UaT6Pxng3e2lyq81zfdZi+qAheNCXlAmm88g+3lHHjsRhmo00DNzc51
	mR3f+X9lFb8G9ot3nKqul8qk35qVIgj3Kwcjo6VpAabF341mim56BsVLoDZAoPV1JEYyJWZ+zwr
	40QtrY7fcbZFryZDwbWmgKKUbw1y1gra1va1378fwStu6ftNOuklt91v0c6j3D4EEG6XNbjGezv
	VcKX9mLv2BZyub1noU62MyX5oysVPcDqru1CIBV09n8U/oR9WxpuEby1hie24YzQDkfz6xkD85N
	DCDqh4c4roZgzo8/DABMeNDUZyMlweAGdZ9tdOujntjLv7AG19ZxIDeel1ElkerVCS91fnbN0MB
	2rAq2Y5EBJjh29tL1rB2K0Gn+P/qeqVYB6XKMu2loEyV7JKOm/IKILQuWCoZOYdoEPognRUtmMO
	w5mr5Mce6y+nMcAa+fk5abczX8EH6ACUTEpjS3NksrwrnZN2wBU9F2JxYCKtRHkaZsTxRCL/5FS
	EwY3UV6w==
X-Received: by 2002:a05:7300:80d2:b0:389:f691:d3f4 with SMTP id 5a478bee46e88-38a84d78870mr2172266eec.15.1797590645013;
        Fri, 18 Dec 2026 02:44:05 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:04 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v7 01/10] filelock: move nfsd's delegation bloom filters into file locking
Date: Fri, 18 Dec 2026 10:43:46 +0000
Message-ID: <20261218104355.47010-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

nfsd keeps two bloom filters of recently recalled delegations so it does
not grant them again immediately. Move the filters to fs/locks.c so nfsd
and F_SETDELEG can use the same lookup and insertion functions.

The nfsd filter currently hashes a knfsd_fh, which the file locking code
cannot construct. Hash the filehandle that exportfs_encode_fid() returns
for the inode instead, and the inode number and i_generation if it
returns none. Different knfsd filehandles of one inode now share an
entry, while inodes that differ only in their filehandles, such as files
in btrfs snapshots, keep separate entries. FILE_LOCKING selects EXPORTFS
for this, as FHANDLE and FANOTIFY do.

Encoding a filehandle may sleep, so callers compute the key in sleepable
context and keep it. nfsd computes it the first time it tries to grant a
delegation on a file and keeps it in nfs4_file, so the asynchronous
recall callback can record it without dereferencing fi_inode after the
delegation has been returned. An OPEN that does not try to grant a
delegation does not encode a filehandle.

Suggested-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/Kconfig               |   1 +
 fs/locks.c               | 124 +++++++++++++++++++++++++++++++++++++++
 fs/nfsd/nfs4state.c      |  92 ++++++-----------------------
 fs/nfsd/state.h          |   2 +
 include/linux/filelock.h |  17 ++++++
 5 files changed, 162 insertions(+), 74 deletions(-)

diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..f8981917773a 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -114,6 +114,7 @@ config EXPORTFS_BLOCK_OPS
 config FILE_LOCKING
 	bool "Enable POSIX file locking API" if EXPERT
 	default y
+	select EXPORTFS
 	help
 	  This option enables standard file locking support, required
 	  for filesystems like NFS and for the flock() system
diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7fcec05..af00c9f6ccc9 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -49,6 +49,7 @@
  *
  */
 #include <linux/capability.h>
+#include <linux/exportfs.h>
 #include <linux/file.h>
 #include <linux/fdtable.h>
 #include <linux/filelock.h>
@@ -61,6 +62,7 @@
 #include <linux/rcupdate.h>
 #include <linux/pid_namespace.h>
 #include <linux/hashtable.h>
+#include <linux/jhash.h>
 #include <linux/percpu.h>
 #include <linux/sysctl.h>
 
@@ -1486,6 +1488,128 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
 	return error;
 }
 
+/*
+ * When we recall a delegation, we should be careful not to hand it
+ * out again straight away.
+ * To ensure this we keep a pair of bloom filters ('new' and 'old')
+ * in which the filehandles of recalled delegations are "stored".
+ * If a filehandle appear in either filter, a delegation is blocked.
+ * When a delegation is recalled, the filehandle is stored in the "new"
+ * filter.
+ * Every 30 seconds we swap the filters and clear the "new" one,
+ * unless both are empty of course.  This results in delegations for a
+ * given filehandle being blocked for between 30 and 60 seconds.
+ *
+ * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
+ * low 3 bytes as hash-table indices.
+ *
+ * 'blocked_delegations_lock', which is always taken in block_delegations(),
+ * is used to manage concurrent access.  Testing does not need the lock
+ * except when swapping the two filters.
+ */
+static DEFINE_SPINLOCK(blocked_delegations_lock);
+static struct bloom_pair {
+	int	entries, old_entries;
+	time64_t swap_time;
+	int	new; /* index into 'set' */
+	DECLARE_BITMAP(set[2], 256);
+} blocked_delegations;
+
+/**
+ * delegation_hash - return the key of an inode in the delegation filters
+ * @inode: inode to get the key of
+ *
+ * The key is a hash of the filehandle that exportfs encodes for @inode, so
+ * inodes that differ only in their filehandles, such as files in btrfs
+ * snapshots, get different keys. If no filehandle can be encoded, the
+ * inode number and i_generation are hashed instead.
+ *
+ * Callers keep the key, so that they can look it up or note a recall while
+ * holding a spinlock or after the inode is gone.
+ *
+ * Context: May sleep.
+ * Return: the key of @inode.
+ */
+u32 delegation_hash(struct inode *inode)
+{
+	u32 fh[MAX_HANDLE_SZ / 4] = {};
+	int len = ARRAY_SIZE(fh);
+	int type;
+
+	might_sleep();
+	type = exportfs_encode_fid(inode, (struct fid *)fh, &len);
+	if (type > 0 && type < FILEID_INVALID)
+		return jhash2(fh, len, inode->i_sb->s_dev);
+	return jhash_3words(lower_32_bits(inode->i_ino),
+			    upper_32_bits(inode->i_ino),
+			    inode->i_generation, inode->i_sb->s_dev);
+}
+EXPORT_SYMBOL_GPL(delegation_hash);
+
+/**
+ * delegation_blocked - check whether delegations with a key are blocked
+ * @hash: key of the inode, from delegation_hash()
+ *
+ * Other inodes can share the key, so this can also return true for an
+ * inode that never had a delegation recalled.
+ *
+ * Return: true if a delegation with key @hash was recalled in the last
+ * 30 to 60 seconds.
+ */
+bool delegation_blocked(u32 hash)
+{
+	struct bloom_pair *bd = &blocked_delegations;
+
+	if (bd->entries == 0)
+		return false;
+	if (ktime_get_seconds() - bd->swap_time > 30) {
+		spin_lock(&blocked_delegations_lock);
+		if (ktime_get_seconds() - bd->swap_time > 30) {
+			bd->entries -= bd->old_entries;
+			bd->old_entries = bd->entries;
+			bd->new = 1-bd->new;
+			memset(bd->set[bd->new], 0,
+			       sizeof(bd->set[0]));
+			bd->swap_time = ktime_get_seconds();
+		}
+		spin_unlock(&blocked_delegations_lock);
+	}
+	if (test_bit(hash&255, bd->set[0]) &&
+	    test_bit((hash>>8)&255, bd->set[0]) &&
+	    test_bit((hash>>16)&255, bd->set[0]))
+		return true;
+
+	if (test_bit(hash&255, bd->set[1]) &&
+	    test_bit((hash>>8)&255, bd->set[1]) &&
+	    test_bit((hash>>16)&255, bd->set[1]))
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_GPL(delegation_blocked);
+
+/**
+ * block_delegations - block new delegations after a recall
+ * @hash: key of the inode, from delegation_hash()
+ *
+ * New delegations with key @hash are refused for the next 30 to 60
+ * seconds.
+ */
+void block_delegations(u32 hash)
+{
+	struct bloom_pair *bd = &blocked_delegations;
+
+	spin_lock(&blocked_delegations_lock);
+	__set_bit(hash&255, bd->set[bd->new]);
+	__set_bit((hash>>8)&255, bd->set[bd->new]);
+	__set_bit((hash>>16)&255, bd->set[bd->new]);
+	if (bd->entries == 0)
+		bd->swap_time = ktime_get_seconds();
+	bd->entries += 1;
+	spin_unlock(&blocked_delegations_lock);
+}
+EXPORT_SYMBOL_GPL(block_delegations);
+
 static void lease_clear_pending(struct file_lease *fl, int arg)
 {
 	switch (arg) {
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 45c105a1fd2b..e383c2ceebc3 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -41,7 +41,6 @@
 #include <linux/ratelimit.h>
 #include <linux/sunrpc/svcauth_gss.h>
 #include <linux/sunrpc/addr.h>
-#include <linux/jhash.h>
 #include <linux/string_helpers.h>
 #include <linux/fsnotify.h>
 #include <linux/rhashtable.h>
@@ -1195,81 +1194,24 @@ static void nfs4_free_deleg(struct nfs4_stid *stid)
 	atomic_long_dec(&nn->nfsd_delegations);
 }
 
-/*
- * When we recall a delegation, we should be careful not to hand it
- * out again straight away.
- * To ensure this we keep a pair of bloom filters ('new' and 'old')
- * in which the filehandles of recalled delegations are "stored".
- * If a filehandle appear in either filter, a delegation is blocked.
- * When a delegation is recalled, the filehandle is stored in the "new"
- * filter.
- * Every 30 seconds we swap the filters and clear the "new" one,
- * unless both are empty of course.  This results in delegations for a
- * given filehandle being blocked for between 30 and 60 seconds.
- *
- * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
- * low 3 bytes as hash-table indices.
- *
- * 'blocked_delegations_lock', which is always taken in block_delegations(),
- * is used to manage concurrent access.  Testing does not need the lock
- * except when swapping the two filters.
- */
-static DEFINE_SPINLOCK(blocked_delegations_lock);
-static struct bloom_pair {
-	int	entries, old_entries;
-	time64_t swap_time;
-	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
-} blocked_delegations;
-
-static int delegation_blocked(struct knfsd_fh *fh)
-{
-	u32 hash;
-	struct bloom_pair *bd = &blocked_delegations;
-
-	if (bd->entries == 0)
-		return 0;
-	if (ktime_get_seconds() - bd->swap_time > 30) {
-		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
-		spin_unlock(&blocked_delegations_lock);
-	}
-	hash = jhash(&fh->fh_raw, fh->fh_size, 0);
-	if (test_bit(hash&255, bd->set[0]) &&
-	    test_bit((hash>>8)&255, bd->set[0]) &&
-	    test_bit((hash>>16)&255, bd->set[0]))
-		return 1;
-
-	if (test_bit(hash&255, bd->set[1]) &&
-	    test_bit((hash>>8)&255, bd->set[1]) &&
-	    test_bit((hash>>16)&255, bd->set[1]))
-		return 1;
-
-	return 0;
-}
-
-static void block_delegations(struct knfsd_fh *fh)
+static void nfsd4_file_set_deleg_key(struct nfs4_file *fp)
 {
+	bool valid;
 	u32 hash;
-	struct bloom_pair *bd = &blocked_delegations;
 
-	hash = jhash(&fh->fh_raw, fh->fh_size, 0);
+	spin_lock(&fp->fi_lock);
+	valid = fp->fi_deleg_hash_valid;
+	spin_unlock(&fp->fi_lock);
+	if (valid)
+		return;
 
-	spin_lock(&blocked_delegations_lock);
-	__set_bit(hash&255, bd->set[bd->new]);
-	__set_bit((hash>>8)&255, bd->set[bd->new]);
-	__set_bit((hash>>16)&255, bd->set[bd->new]);
-	if (bd->entries == 0)
-		bd->swap_time = ktime_get_seconds();
-	bd->entries += 1;
-	spin_unlock(&blocked_delegations_lock);
+	hash = delegation_hash(fp->fi_inode);
+	spin_lock(&fp->fi_lock);
+	if (!fp->fi_deleg_hash_valid) {
+		fp->fi_deleg_hash = hash;
+		fp->fi_deleg_hash_valid = true;
+	}
+	spin_unlock(&fp->fi_lock);
 }
 
 static struct nfs4_delegation *
@@ -1282,7 +1224,8 @@ __alloc_init_deleg(struct nfs4_client *clp, struct nfs4_file *fp,
 	struct nfs4_stid *stid;
 	long n;
 
-	if (delegation_blocked(&fp->fi_fhandle))
+	nfsd4_file_set_deleg_key(fp);
+	if (delegation_blocked(fp->fi_deleg_hash))
 		return ERR_PTR(-EAGAIN);
 
 	n = atomic_long_inc_return(&num_delegations);
@@ -5599,6 +5542,7 @@ static void nfsd4_file_init(const struct svc_fh *fh, struct nfs4_file *fp)
 	memset(fp->fi_access, 0, sizeof(fp->fi_access));
 	fp->fi_aliased = false;
 	fp->fi_inode = d_inode(fh->fh_dentry);
+	fp->fi_deleg_hash_valid = false;
 #ifdef CONFIG_NFSD_PNFS
 	INIT_LIST_HEAD(&fp->fi_lo_states);
 	atomic_set(&fp->fi_lo_recalls, 0);
@@ -6386,7 +6330,7 @@ static bool nfsd4_cb_recall_prepare(struct nfsd4_callback *cb)
 	struct nfsd_net *nn = net_generic(dp->dl_stid.sc_client->net,
 					  nfsd_net_id);
 
-	block_delegations(&dp->dl_stid.sc_file->fi_fhandle);
+	block_delegations(dp->dl_stid.sc_file->fi_deleg_hash);
 
 	/*
 	 * We can't do this in nfsd_break_deleg_cb because it is
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 7afdf6ef6727..ae7a1ffb95ad 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -813,6 +813,8 @@ struct nfs4_file {
 	struct nfsd_file	*fi_rdeleg_file;
 	int			fi_delegees;
 	struct knfsd_fh		fi_fhandle;
+	u32			fi_deleg_hash;
+	bool			fi_deleg_hash_valid;
 	bool			fi_had_conflict;
 #ifdef CONFIG_NFSD_PNFS
 	struct list_head	fi_lo_states;
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index e909db319067..4131599a14cb 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -234,6 +234,9 @@ int generic_setlease(struct file *, int, struct file_lease **, void **priv);
 int kernel_setlease(struct file *, int, struct file_lease **, void **);
 int vfs_setlease(struct file *, int, struct file_lease **, void **);
 int lease_modify(struct file_lease *, int, struct list_head *);
+u32 delegation_hash(struct inode *inode);
+bool delegation_blocked(u32 hash);
+void block_delegations(u32 hash);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
 struct notifier_block;
@@ -436,6 +439,20 @@ static inline int lease_modify(struct file_lease *fl, int arg,
 	return -EINVAL;
 }
 
+static inline u32 delegation_hash(struct inode *inode)
+{
+	return 0;
+}
+
+static inline bool delegation_blocked(u32 hash)
+{
+	return false;
+}
+
+static inline void block_delegations(u32 hash)
+{
+}
+
 struct files_struct;
 static inline void show_fd_locks(struct seq_file *f,
 			struct file *filp, struct files_struct *files) {}
-- 
2.43.0

