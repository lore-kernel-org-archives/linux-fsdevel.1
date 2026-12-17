Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494086;
	b=Igsv0+FidYe7e67u/eDnqKj/6zegrS1lIJONNEAH8uq9LzNgwCI086msqJee2o8AH/90
	 8hJebYX9SMHs2U7tqh+1wkS/v5xwe+NzCNROl/SP+jO4D8UBwYTGr43nU3ZLrY8TWE9lT
	 gJzf6CvqrzwgOtwt1hgE3vS7fIQfDBZHUVREuAgn4GbenBkyYmkD1D6XcC9If66kSNuM3
	 wXiScrtyUYV08OBjhk69MldzkOKzdvwvuZEn9aZHCna76X3wsRjfojoIqFvo+MT+9H7IE
	 fh8w2YSj4FcPvAWLY/HOD4Q/yCqoqEfD/qv5po1N6gMgyGIQ7J+JvwL1wSCX8PbOeZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cBSAUqgUVGPVEIJd+ykvVFH3DoRFhmMjw1NoL+jSO2g=;
	b=qEU6w87IRexkBV4RI+z4nqTRt+UrbiNXekAd/iHTSYMACiAcrl//X+yK2rwBOYyrdFDY
	 Zn3e+IuZTBRW1iMMUyUYVgDKGu5wrKRXpa4BV07mjs8D8xFfj/WmIqitRunjcH54+Ki/b
	 HrTBdRglbUIIQhtOmZbVAiGyMfP0YbcdmQTbzaLaTuCiFINmjvodQyL/aAoScsZfntE7+
	 FKLWHpfMW/n/7Ug0khbkftqjRS8+uZ+8T2MkjSb8Gn1z8xkZ6l5I28OxBVRpvLrFXqE/X
	 8CDKXFE6mDSV7wIcyJ5PQyP8BScNK6g0sgOPT7haK6hi8pvSphFTNaErmtJ2QyVSj5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BF2aVw5f;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA51606A32F
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 07:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA51606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BF2aVw5f
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so302155e87.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 23:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494085; x=1798098885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBSAUqgUVGPVEIJd+ykvVFH3DoRFhmMjw1NoL+jSO2g=;
        b=BF2aVw5fMvLLX8xmXXJuQpGtMcEqDywS1FcRLjIjOm1N8cbAT2eC4sPMRKYTn+R+eW
         Jv7r6jYqrAImtjCKsn90vw6RW8lIZpfzWyfBm/EovrP3vM99LJTJ2uBMwC3Fxwfhqs6U
         EQ0vSfgW9Me0E8JMvLH/hVSaEYZqnEmJBo0mdIVZy4CzNrNyGsNO5FK3gIxDE5TR0Qm1
         9ahEBZq7AgkxZCC+t5dKXjdyCoQ+bNviLEIjHs7/xod7KCBLSAnf9zFVzKy3hzqJ8WFv
         MyrvF9MdS2TdZpcxcHLTpRsBTZm8jH5CM+XDsu5IUGw5sG0VvGXgZ5xveg58yzsLgp68
         7L6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494085; x=1798098885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cBSAUqgUVGPVEIJd+ykvVFH3DoRFhmMjw1NoL+jSO2g=;
        b=G5hHHjCgxzouyJ3aKfvT8816cO5ZUB1YcUS5S7CSYIjU7OGdZhL5UgttkXbiZBH/Rn
         MEfSeTfGz2d0TNl5o5Pa9wiif1PTM1kN0wuLHixkLyQ7epnfMpODU/eMfZFg2RcSMFoa
         wEjR4+RchFbo+VvD2SVezpvyX4vqpe98+zc5ekOJ84K6Ce2akdlDDhuJwGxjNuPs21Xs
         WpS98Xy2rogUjC3xWSdC71Db7dqQpaNGGSi5LzEyBw6NVALyG3k67rYUsY020gPS4Y7F
         r5piZ6cw0MWGFNZsnrqKShNljvEFO0YTkQ8AXglVIXiuD64ztkWnT1pZdIKdIle2I2+A
         m6tw==
X-Forwarded-Encrypted: i=1; AL+hErHw3A8wHa/Me4w/5/9kB2GyPdYbokJlRl2+DCjSybWdkCX7hrK4S+sCq0I5uudijNdKzOGGJ8E5OKEoIGgJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFiJbWJWd13lhcIRm5B4gRTjTf08n6rstvfGzFt2fmok2Mh9ff6
	M91S9j3IKGWbgzBqzA+ZSpCn1WbY+DHb0sHjyqGH0QtUDoPrB9C0V/gm
X-Gm-Gg: AZFdTZcc88t/iq9JOU09kS6etJTVdil9/lHPeE1bwXehGuPE4eu+xP1U3cxBXjJSBGB
	bE6CWsu8OZgZXfT7bFy8P3slspKlJohsjOTdB/4cJAZPnerl+qXiDPvfo+E7jQUNbmxOqzEbra+
	Lv2L1AgV4jBa1ps0lZ4y8h87P7gymCiH8AhZZlCHauDbgjleiry/pDZo1PDF0nXaZBLlzI2ChcI
	v7AUm+WKGrokgo6hq60ymTPf6XLyjtNetirJ2JCNizsWytUd0ntuylbWlfZmY+tr8CXD8crl3j4
	pgvw4NgmfONkFAZQAQwnMJU6yglAgepQOv9zE4JlCohkhEjCQS09UO2ferSJ4EcPWvQj8hUlcbp
	vQfUi8XjjkLq6kU2ZHOCDLTLfkN1/bj/hTa/feQSaTiwMFhXH1b3bfOGsFRZg32P9v7vLTNci7S
	hhGlf2AlboLxE81+y00wjzwl71Fbfx3Okrm6uOWz52fUFFse5+nYuNr7+ee6DR4WTCzEWdKkl2j
	u0ibfr4ClzrF5ltSW90kJ4Y1eeuXrRsFMapIbHCZZsJPh4pbhgggbcEhAc302flj1+WNAJz9fft
	4PLZBhnje0xIPkNpqZ0cboSM97kK6+LrQGSP6tV+XUgLyyzhGMH8UtsnOBCUEeE3sQONu2eyoNr
	6jeRt
X-Received: by 2002:a05:6512:31c6:b0:5c5:3c5b:2a58 with SMTP id 2adb3069b0e04-5c55af09d11mr259369e87.32.1797494084288;
        Wed, 16 Dec 2026 23:54:44 -0800 (PST)
Received: from xen ([2a03:ec00:b989:e414:8e0:afff:fea1:4b57])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm1608664e87.78.2026.12.16.23.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:54:43 -0800 (PST)
From: Mark Shishlov <marks.sislovs@gmail.com>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mark Shishlov <marks.sislovs@gmail.com>,
	syzbot+8f731999dc47797f064f@syzkaller.appspotmail.com
Subject: [PATCH RESEND 1/2] jfs: fix NULL bmap dereference in diRead() during remount
Date: Thu, 17 Dec 2026 09:54:40 +0200
Message-ID: <20261217075441.3360398-2-marks.sislovs@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217075441.3360398-1-marks.sislovs@gmail.com>
References: <20261217075441.3360398-1-marks.sislovs@gmail.com>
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

When a read-only JFS volume is remounted read-write, jfs_mount_rw()
re-reads the inode and block maps from disk.  Commit a60dca73a1a8
("jfs: makes diUnmount/diMount in jfs_mount_rw atomic") made the inode
map replacement atomic with respect to diRead() by holding the imap
rdwrlock, but the block map is still freed by dbUnmount() and re-read
by dbMount() without any locking, so sbi->bmap is NULL in between.  If
dbMount() fails, it stays NULL.

Since commit f73f969b2eb3 ("jfs: Fix array-index-out-of-bounds in
diFree"), diRead() uses the block map through BLKTOAG().  A lookup that
runs concurrently with the remount, or any lookup after a failed
dbMount(), then dereferences a NULL sbi->bmap:

  Oops: general protection fault, probably for non-canonical address
  KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
  RIP: 0010:diRead+0x41e/0xbc0 fs/jfs/jfs_imap.c:342
  Call Trace:
   jfs_iget
   jfs_lookup
   __lookup_slow
   lookup_slow
   path_lookupat
   filename_lookup
   vfs_statx
   __x64_sys_newlstat

diRead() also uses the inode map (imap->im_nbperiext) after dropping
the lock, so it can race with the remount freeing that map as well.

Read the new maps before dropping the old ones and replace both under
the imap write lock.  If either new map cannot be read, keep the old
maps in place instead of leaving NULL pointers behind.  In diRead(),
hold the imap read lock until both maps are no longer needed.

Reported-by: syzbot+8f731999dc47797f064f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8f731999dc47797f064f
Fixes: f73f969b2eb3 ("jfs: Fix array-index-out-of-bounds in diFree")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Mark Shishlov <marks.sislovs@gmail.com>
---
 fs/jfs/jfs_imap.c  | 10 ++++++++--
 fs/jfs/jfs_mount.c | 29 ++++++++++++++++++++++++-----
 2 files changed, 32 insertions(+), 7 deletions(-)

diff --git a/fs/jfs/jfs_imap.c b/fs/jfs/jfs_imap.c
index b84ba4d7dfb4..7b4c699c2261 100644
--- a/fs/jfs/jfs_imap.c
+++ b/fs/jfs/jfs_imap.c
@@ -310,12 +310,16 @@ int diRead(struct inode *ip)
 	/* determine the iag number for this inode (number) */
 	iagno = INOTOIAG(ip->i_ino);
 
-	/* read the iag */
+	/*
+	 * read the iag.  Hold the imap lock until we are done with both
+	 * the inode map and the block map, since jfs_mount_rw() can
+	 * replace them on remount.
+	 */
 	IREAD_LOCK(ipimap, RDWRLOCK_IMAP);
 	imap = JFS_IP(ipimap)->i_imap;
 	rc = diIAGRead(imap, iagno, &mp);
-	IREAD_UNLOCK(ipimap);
 	if (rc) {
+		IREAD_UNLOCK(ipimap);
 		jfs_err("diRead: diIAGRead returned %d", rc);
 		return (rc);
 	}
@@ -329,6 +333,7 @@ int diRead(struct inode *ip)
 	if ((lengthPXD(&iagp->inoext[extno]) != imap->im_nbperiext) ||
 	    (addressPXD(&iagp->inoext[extno]) == 0)) {
 		release_metapage(mp);
+		IREAD_UNLOCK(ipimap);
 		return -ESTALE;
 	}
 
@@ -342,6 +347,7 @@ int diRead(struct inode *ip)
 	agno = BLKTOAG(agstart, JFS_SBI(ip->i_sb));
 
 	release_metapage(mp);
+	IREAD_UNLOCK(ipimap);
 	if (agno >= MAXAG || agno < 0)
 		return -EIO;
 
diff --git a/fs/jfs/jfs_mount.c b/fs/jfs/jfs_mount.c
index dac822f15070..018448b38ab8 100644
--- a/fs/jfs/jfs_mount.c
+++ b/fs/jfs/jfs_mount.c
@@ -229,26 +229,45 @@ int jfs_mount_rw(struct super_block *sb, int remount)
 	 * them.
 	 */
 	if (remount) {
+		struct inomap *old_imap;
+		struct bmap *old_bmap;
+
 		if (chkSuper(sb) || (sbi->state != FM_CLEAN))
 			return -EINVAL;
 
 		truncate_inode_pages(sbi->ipimap->i_mapping, 0);
 		truncate_inode_pages(sbi->ipbmap->i_mapping, 0);
 
+		/*
+		 * diRead() can run concurrently from lookup and uses both
+		 * maps under the imap read lock.  Read the new maps before
+		 * dropping the old ones and swap them under the write lock,
+		 * so that readers never see a NULL or freed map.  If reading
+		 * either new map fails, keep the old ones.
+		 */
 		IWRITE_LOCK(sbi->ipimap, RDWRLOCK_IMAP);
-		diUnmount(sbi->ipimap, 1);
-		if ((rc = diMount(sbi->ipimap))) {
+		old_imap = JFS_IP(sbi->ipimap)->i_imap;
+		old_bmap = sbi->bmap;
+
+		rc = diMount(sbi->ipimap);
+		if (rc) {
 			IWRITE_UNLOCK(sbi->ipimap);
 			jfs_err("jfs_mount_rw: diMount failed!");
 			return rc;
 		}
-		IWRITE_UNLOCK(sbi->ipimap);
 
-		dbUnmount(sbi->ipbmap, 1);
-		if ((rc = dbMount(sbi->ipbmap))) {
+		rc = dbMount(sbi->ipbmap);
+		if (rc) {
+			kfree(JFS_IP(sbi->ipimap)->i_imap);
+			JFS_IP(sbi->ipimap)->i_imap = old_imap;
+			IWRITE_UNLOCK(sbi->ipimap);
 			jfs_err("jfs_mount_rw: dbMount failed!");
 			return rc;
 		}
+		IWRITE_UNLOCK(sbi->ipimap);
+
+		kfree(old_imap);
+		kfree(old_bmap);
 	}
 
 	/*
-- 
2.56.1

