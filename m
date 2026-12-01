Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154527;
	b=NBL8fWlL2Ep5Uf4Thsju204dhInOrDnm1yIAm/1OGclND0/n5zVPNX8k8JwVvAxPc8Vl
	 5Apgh5kvrqcH6AR35hoeeCEe6ag+8AfAuuCxFzOoFZ13abCXzEnVv0QUBN8JqTrJfPIiJ
	 nPtJzYYkgO/v46EmkVd+a13au4OhO3qRnQ11nmHw3gfHCKV4mxy1cvtPc7RaXOe2kt78d
	 UnwqNbygR+fDnwBTrmrke5PxzbBHOdVOHirq0KuZL/4wQRXvPCQkTaT70ZBXP2RGDoA9g
	 zA7lfPlpL8C6NxiRbgSbL8dbP5czPlmYMkJ+0ckxw6kWxd9xLgWz5DwBUnkwcY0IUvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YpcroqOnnZwpJTzY+TPc6QNCGcIMd+A7qhdq8RQ0XA0=;
	b=xZvfkIRzt7voSfCxneNW26Ujk0KHvimZ5/sX4JZ6Vcf/6dud2YMpus1HipZ1onRuQ+GT
	 M0CliVDYk+uBndciFsx41HQbeIXRrPeUp3E1h1IA+CQ3qYOC/Trs+QqkpmKNcbYYrkctS
	 8UHohzP/WRlcJTUrEKfrAvd7ZHVhs2o62tlsEeRI+o0+w6bH8J8dA9X/oEgbZZDBS03Cu
	 cdkF4GhI6XzuZVBWKjXhQ4Qs7myCXG7Y9uCgptFzaEUPGNiKJGuGuztyitxdzMQFMQJ5u
	 ugaTWjCOUBDv0Oz8GrlglhnHhv10iyXHAfmnYWDv3YZLWavT6plBVffbxYUtSNGFXfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwzvVRpF;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DF9606A320
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 19:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68DF9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwzvVRpF
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7270837f8f.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 11:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154525; x=1796759325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YpcroqOnnZwpJTzY+TPc6QNCGcIMd+A7qhdq8RQ0XA0=;
        b=SwzvVRpFDkTrP+t2FR9M3W2AQZAxs0itaPh/n9GXWfZQVneX8RKR8ntprCI0pZLhK8
         25mg3WKcQGYbvBY842Gz2yZKsc1st/h2C1vZHeWIu5mSS6Y3BabsrjnBsEj0KAEpYmdF
         UF2R5XkM4YxNdif6TLZDmcf125UQ2eqCUoWSRfbhyii1McdF7SP1JOFQhG6PWzXhCdVb
         Y6CD9FN9rKqdfF3fDxDCt4tcPn8u+UMNObjAjlaEJjS1nDuorn2JMH8wAYHn11Ft6rm8
         xR9P44wmfeIsVq2qZ5vDTKQ5xgyj6V7gIlIp/eQ7hjNSTjgnY2/FBPtfRuB1e0vPwRr2
         0RNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154525; x=1796759325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YpcroqOnnZwpJTzY+TPc6QNCGcIMd+A7qhdq8RQ0XA0=;
        b=ncn2agX/8i5r7WGoXRO9jcNSo9BCoGdd5KTNyqLV3mWH/2D09QldN/3WDabI+Bppm5
         mTgZv4xFsSByPzuO2Bb3Zz6wz7BMuNha5PNZBpCfqutlY3QMLKGPD70P5ofKLwXY9NWt
         lcjm1gtrZ41Or/xXfW94CoVIjxvOcEkryU2zLpQ+AFz4MztcMcmYLwkjIvt3ZbU6n6s4
         8GtUS38cXvmqZtKnsNSFdqYIdy6jic1ubaxqgHkbMS4AmE3/ZX1GOIGgiqSeIHv0XNN5
         /Z9MZCJyb1D9rZyK9dU6Qapyug9xiQM+ao5z4c55XcnS1BHrWF2CSzGhEvLDbRT/xQaN
         W0qQ==
X-Forwarded-Encrypted: i=1; AL+hErFu5m432/a3/76X3DsNbQ4RFVtVhegUY/ZRl0SHPeUe0x0SWEUkm2RWAVJPzuTOEn3ZPRtnMk6fhFq2ubnT@vger.kernel.org
X-Gm-Message-State: APuU4Z/pepTkyuwwhMAmDMiPZA3NZb2wKyRXGz6wueBWYXfVhRO5pvLK
	eiwYXuFeRxhWWpG4spcB1NWxafQvHV5wDbWepxQIfLBzLeykUnp/v0tWAMPigw==
X-Gm-Gg: AZFdTZeNJRL80Go5EkGqqgMdYLctuAG+uuLm7z2IUHCtAg+jU3t+a2sFZNcrlf8McC6
	9ROm/5jOg+aRjdz7ShgM109djJyubWwN6p7109azwG1r5Av4vast1YOxewOjIKX/AfkUArpgz4s
	ZQ7pQh7kBG7JnKVub5PojFZdAyCUdc8gtfNO0fd8RxwxYjHFvAzzAp56lRxlH0DgwG+l8+j3PnF
	Y6V7rdvDk97fmHki8UVS88m3voOlSM0hfCLmrnElFp0S4ol+saJXWP/dVxr7PJb+aHPBiDZEFqi
	5uiDFF0EMK3dS601kKkKoRpydEuhcPtB/kvshiIbz5V/nc/0FnnZSyr7J1Ndfy/13fEaXfILQCn
	raf3qhQ/vRGibMOIgGs/StmpMXw6hmsF893kZqYTfQZK/3ehtI9sCfMH4CJHA1pe6mxkGoi6fL9
	g2GCpjkdnypMd8+tQ0JWf6RBoivKyniIbqEmCKn/HCOz9tuoWaAM0K5M/dq8GVgmMVnSEy7baCr
	VzyjqVXSTlUsZT5XiptkPLlKLosiOM5scRWU5OBb6RjCRsOd1F67wEIZY0j+I0UhAx1ig3Vqr2S
	qrdbMD0LfxnYZL3dnO9gqq8/+w219bZK/RwUt5dPV7KdI5MGjBfkcXpEhw0C/GKCE3DHQaSjCxh
	RxV6/ULEKYtda2qfGkg1QEd++e5ecOPN05aCqaiwZuoc4iSixjy/mU1eyqedLkY8P3L6wRgxwSQ
	==
X-Received: by 2002:adf:e9cb:0:b0:4aa:f018:e063 with SMTP id ffacd0b85a97d-4abb225e922mr53964910f8f.24.1796154524607;
        Tue, 01 Dec 2026 11:48:44 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([105.102.216.123])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm73295632f8f.3.2026.12.01.11.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:48:44 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] cachefiles: Fix missing freeze protection on namespace operations
Date: Tue,  1 Dec 2026 20:48:42 +0100
Message-ID: <20261201194842.10572-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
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

cachefiles only takes freeze protection around its xattr updates since
80887f316729 ("cachefiles: Fix non-taking of sb_writers around
set/removexattr").  The namespace operations on the cache filesystem
still don't take it, so cachefiles can modify a frozen cache filesystem;
on ext4 this trips the WARN_ON() in ext4_journal_check_start().

Fix this by taking mnt_want_write(cache->mnt) around every namespace
operation.  To match the freeze protection ordering, it must be taken
before the parent's inode lock is acquired and dropped after that lock
is released.

The mkdir, tmpfile and link operations in cachefiles_get_directory(),
cachefiles_create_tmpfile() and cachefiles_commit_tmpfile() are
straightforward: they take the parent's inode lock themselves, so the
write protection can be taken and dropped locally around the operation.

cachefiles_unlink() (vfs_unlink()) and cachefiles_bury_object()
(vfs_rename()) are not straightforward: both are entered with the parent
directory already locked by their callers, so neither can take
mnt_want_write() itself without violating the lock ordering.  Take it in
their callers before the parent is locked instead:
cachefiles_delete_object(), cachefiles_look_up_object(),
cachefiles_cull(), cachefiles_acquire_volume() and
cachefiles_invalidate_cookie().  cachefiles_commit_tmpfile() already
holds it when it calls cachefiles_unlink().

Fixes: 32759f7d7af5 ("cachefiles: Implement a function to get/create a directory in the cache")
Fixes: 07a90e97400c ("cachefiles: Implement culling daemon commands")
Fixes: 1f08c925e7a3 ("cachefiles: Implement backing file wrangling")
Cc: stable@vger.kernel.org
Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
---
 fs/cachefiles/interface.c | 13 ++++---
 fs/cachefiles/namei.c     | 75 +++++++++++++++++++++++++++++----------
 fs/cachefiles/volume.c    |  5 +++
 3 files changed, 70 insertions(+), 23 deletions(-)

diff --git a/fs/cachefiles/interface.c b/fs/cachefiles/interface.c
index 4a31904aaf0e..af12236d4700 100644
--- a/fs/cachefiles/interface.c
+++ b/fs/cachefiles/interface.c
@@ -365,11 +365,14 @@ static bool cachefiles_invalidate_cookie(struct fscache_cookie *cookie)
 			struct dentry *fan = volume->fanout[(u8)cookie->key_hash];
 			struct dentry *obj;
 
-			obj = start_removing_dentry(fan, old_file->f_path.dentry);
-			if (!IS_ERR(obj))
-				cachefiles_bury_object(volume->cache, object,
-						       fan, obj,
-						       FSCACHE_OBJECT_INVALIDATED);
+			if (mnt_want_write(volume->cache->mnt) == 0) {
+				obj = start_removing_dentry(fan, old_file->f_path.dentry);
+				if (!IS_ERR(obj))
+					cachefiles_bury_object(volume->cache, object,
+							       fan, obj,
+							       FSCACHE_OBJECT_INVALIDATED);
+				mnt_drop_write(volume->cache->mnt);
+			}
 		}
 		fput(old_file);
 	}
diff --git a/fs/cachefiles/namei.c b/fs/cachefiles/namei.c
index ef656a319ede..afc66aa41759 100644
--- a/fs/cachefiles/namei.c
+++ b/fs/cachefiles/namei.c
@@ -7,6 +7,7 @@
 
 #include <linux/fs.h>
 #include <linux/namei.h>
+#include <linux/mount.h>
 #include "internal.h"
 
 /*
@@ -97,8 +98,12 @@ struct dentry *cachefiles_get_directory(struct cachefiles_cache *cache,
 retry:
 	ret = cachefiles_inject_read_error();
 	if (ret == 0)
+		ret = mnt_want_write(cache->mnt);
+	if (ret == 0) {
 		subdir = start_creating(&nop_mnt_idmap, dir, &QSTR(dirname));
-	else
+		if (IS_ERR(subdir))
+			mnt_drop_write(cache->mnt);
+	} else
 		subdir = ERR_PTR(ret);
 	trace_cachefiles_lookup(NULL, dir, subdir);
 	if (IS_ERR(subdir)) {
@@ -148,6 +153,7 @@ struct dentry *cachefiles_get_directory(struct cachefiles_cache *cache,
 
 		if (unlikely(d_unhashed(subdir) || d_is_negative(subdir))) {
 			end_creating(subdir);
+			mnt_drop_write(cache->mnt);
 			goto retry;
 		}
 		ASSERT(d_backing_inode(subdir));
@@ -169,6 +175,7 @@ struct dentry *cachefiles_get_directory(struct cachefiles_cache *cache,
 	}
 
 	inode_unlock(d_inode(subdir));
+	mnt_drop_write(cache->mnt);
 
 	/* we need to make sure the subdir is a directory */
 	ASSERT(d_backing_inode(subdir));
@@ -198,11 +205,13 @@ struct dentry *cachefiles_get_directory(struct cachefiles_cache *cache,
 
 mark_error:
 	inode_unlock(d_inode(subdir));
+	mnt_drop_write(cache->mnt);
 	dput(subdir);
 	return ERR_PTR(-EBUSY);
 
 mkdir_error:
 	end_creating(subdir);
+	mnt_drop_write(cache->mnt);
 	pr_err("mkdir %s failed with error %d\n", dirname, ret);
 	return ERR_PTR(ret);
 
@@ -395,13 +404,16 @@ int cachefiles_delete_object(struct cachefiles_object *object,
 	int ret;
 
 	_enter(",OBJ%x{%pD}", object->debug_id, object->file);
-
+	ret = mnt_want_write(volume->cache->mnt);
+	if (ret)
+		return ret;
 	dentry = start_removing_dentry(fan, dentry);
 	if (IS_ERR(dentry))
 		ret = PTR_ERR(dentry);
 	else
 		ret = cachefiles_unlink(volume->cache, object, fan, dentry, why);
 	end_removing(dentry);
+	mnt_drop_write(volume->cache->mnt);
 	return ret;
 }
 
@@ -424,11 +436,15 @@ struct file *cachefiles_create_tmpfile(struct cachefiles_object *object)
 
 	ret = cachefiles_inject_write_error();
 	if (ret == 0) {
-		file = kernel_tmpfile_open(&nop_mnt_idmap, &parentpath,
-					   S_IFREG | 0600,
-					   O_RDWR | O_LARGEFILE | O_DIRECT,
-					   cache->cache_cred);
-		ret = PTR_ERR_OR_ZERO(file);
+		ret = mnt_want_write(cache->mnt);
+		if (ret == 0) {
+			file = kernel_tmpfile_open(&nop_mnt_idmap, &parentpath,
+						S_IFREG | 0600,
+						O_RDWR | O_LARGEFILE | O_DIRECT,
+						cache->cache_cred);
+			mnt_drop_write(cache->mnt);
+			ret = PTR_ERR_OR_ZERO(file);
+		}
 	}
 	if (ret) {
 		trace_cachefiles_vfs_error(object, d_inode(fan), ret,
@@ -596,13 +612,18 @@ bool cachefiles_look_up_object(struct cachefiles_object *object)
 
 	if (!d_is_reg(dentry)) {
 		pr_err("%pd is not a file\n", dentry);
-		struct dentry *de = start_removing_dentry(fan, dentry);
-		if (IS_ERR(de))
-			ret = PTR_ERR(de);
-		else
-			ret = cachefiles_bury_object(volume->cache, object,
-						     fan, de,
-						     FSCACHE_OBJECT_IS_WEIRD);
+		ret = mnt_want_write(volume->cache->mnt);
+		if (ret == 0) {
+			struct dentry *de = start_removing_dentry(fan, dentry);
+
+			if (IS_ERR(de))
+				ret = PTR_ERR(de);
+			else
+				ret = cachefiles_bury_object(volume->cache, object,
+							     fan, de,
+							     FSCACHE_OBJECT_IS_WEIRD);
+			mnt_drop_write(volume->cache->mnt);
+		}
 		dput(dentry);
 		if (ret < 0)
 			return false;
@@ -637,12 +658,16 @@ bool cachefiles_commit_tmpfile(struct cachefiles_cache *cache,
 
 	ret = cachefiles_inject_read_error();
 	if (ret == 0)
+		ret = mnt_want_write(cache->mnt);
+	if (ret == 0) {
 		dentry = start_creating(&nop_mnt_idmap, fan, &QSTR(object->d_name));
-	else
+		if (IS_ERR(dentry))
+			mnt_drop_write(cache->mnt);
+	} else
 		dentry = ERR_PTR(ret);
 	if (IS_ERR(dentry)) {
 		trace_cachefiles_vfs_error(object, d_inode(fan), PTR_ERR(dentry),
-					   cachefiles_trace_lookup_error);
+								   cachefiles_trace_lookup_error);
 		_debug("lookup fail %ld", PTR_ERR(dentry));
 		goto out;
 	}
@@ -658,12 +683,17 @@ bool cachefiles_commit_tmpfile(struct cachefiles_cache *cache,
 			goto out_end;
 
 		end_creating(dentry);
+		mnt_drop_write(cache->mnt);
 
 		ret = cachefiles_inject_read_error();
 		if (ret == 0)
+			ret = mnt_want_write(cache->mnt);
+		if (ret == 0) {
 			dentry = start_creating(&nop_mnt_idmap, fan,
 						&QSTR(object->d_name));
-		else
+			if (IS_ERR(dentry))
+				mnt_drop_write(cache->mnt);
+		} else
 			dentry = ERR_PTR(ret);
 		if (IS_ERR(dentry)) {
 			trace_cachefiles_vfs_error(object, d_inode(fan), PTR_ERR(dentry),
@@ -692,6 +722,7 @@ bool cachefiles_commit_tmpfile(struct cachefiles_cache *cache,
 
 out_end:
 	end_creating(dentry);
+	mnt_drop_write(cache->mnt);
 out:
 	_leave(" = %u", success);
 	return success;
@@ -749,9 +780,15 @@ int cachefiles_cull(struct cachefiles_cache *cache, struct dentry *dir,
 
 	_enter(",%pd/,%s", dir, filename);
 
+	ret = mnt_want_write(cache->mnt);
+	if (ret)
+		return ret;
+
 	victim = cachefiles_lookup_for_cull(cache, dir, filename);
-	if (IS_ERR(victim))
+	if (IS_ERR(victim)) {
+		mnt_drop_write(cache->mnt);
 		return PTR_ERR(victim);
+	}
 
 	/* check to see if someone is using this object */
 	inode = d_inode(victim);
@@ -779,12 +816,14 @@ int cachefiles_cull(struct cachefiles_cache *cache, struct dentry *dir,
 		goto error;
 
 	fscache_count_culled();
+	mnt_drop_write(cache->mnt);
 	_leave(" = 0");
 	return 0;
 
 error_unlock:
 	end_removing(victim);
 error:
+	mnt_drop_write(cache->mnt);
 	if (ret == -ENOENT)
 		return -ESTALE; /* Probably got retired by the netfs */
 
diff --git a/fs/cachefiles/volume.c b/fs/cachefiles/volume.c
index 6c0da61362ee..c5f514135b57 100644
--- a/fs/cachefiles/volume.c
+++ b/fs/cachefiles/volume.c
@@ -8,6 +8,7 @@
 #include <linux/fs.h>
 #include <linux/slab.h>
 #include <linux/namei.h>
+#include <linux/mount.h>
 #include "internal.h"
 #include <trace/events/fscache.h>
 
@@ -59,11 +60,15 @@ void cachefiles_acquire_volume(struct fscache_volume *vcookie)
 		if (ret < 0) {
 			if (ret != -ESTALE)
 				goto error_dir;
+			ret = mnt_want_write(cache->mnt);
+			if (ret)
+				goto error_dir;
 			vdentry = start_removing_dentry(cache->store, vdentry);
 			if (!IS_ERR(vdentry))
 				cachefiles_bury_object(cache, NULL, cache->store,
 						       vdentry,
 						       FSCACHE_VOLUME_IS_WEIRD);
+			mnt_drop_write(cache->mnt);
 			cachefiles_put_directory(volume->dentry);
 			cond_resched();
 			goto retry;
-- 
2.47.3

