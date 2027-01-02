Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.94.85.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907508;
	b=f3yjucOinoIDgyVkUPFcZogpHY20K3fjPypHjEn2X8uzIlPP4cs5zHUyNCO8fe3gc+4c
	 KQXYWCkIpGVfds5c5BNPXLd6DHDq/d127vqpKMIFV+86xdZM8uKG2brER/Yhffcf3xQbM
	 O/gMQHwnj8Rd4k6lRhg1lo72j/a3CeqA+0r03rzcoMmFgd9YrfpiUbGO+E2yyhz4m5B/A
	 e64fBSXCCweg0aTQEZvBW100dNFjzXGyyjWrfLNoUGYEzl/p8Y09erq1CWg8s/jArM/J7
	 JVKrI2CPdLTEph601V43COPd0RkX5TUzaKeU11lmQjzKrh2gC68Ij3B95MAPMVVAdtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907508;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Synology-Spam-Status:X-Synology-Spam-Flag:
	 X-Synology-Virus-Status;
	bh=KS8PDGQK0RnJkL983PvqpI7+YV2D+fZXZjGGtkV8ZD4=;
	b=r6ClSw6JxWpWbmGVzsJxIAV8J0nErtJ6l8mYfY+YdhZM7xMzKQhDQQFOZbMgIGZ6+ngQ
	 aZC5DzfgR9OheqCxB9iSnnn8E22afdvfDPzs9II94cQCy6rH9wFNGLxhFxEyHjlqC4CAF
	 KbEg7N3soP1qVOKPUhe965ZaXJZS0wJNrqrG0lFaVImFJcn94mxVkkl2Ry7aEkDfDO/rK
	 69c35FI24hhYDn17SiAJ5tc0xI6zyJEizYxRVeABECU2raaWMyDAtHJ4k0YrXcxecjzEt
	 Ws3jZiVlKI4LAOy4RyHotPwx6W9IuevWlKdk7DRuczLj65DN9ryn9sG+JuhAjSEDATw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedsolutions.hr;
	spf=pass smtp.mailfrom=embeddedsolutions.hr;
	dkim=pass header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=PbUApOtn;
	arc=none smtp.remote-ip=85.94.85.137
Received: from embeddedsolutions.hr (mail.embeddedsolutions.hr [85.94.85.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84239606A31F;
	Sat,  2 Jan 2027 16:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84239606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=PbUApOtn
Received: from Minowboard.voljatel.hr (unknown [192.168.1.66])
	by embeddedsolutions.hr (Postfix) with ESMTP id 769264566962;
	Sat,  2 Jan 2027 17:23:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=embeddedsolutions.hr;
	s=default; t=1798906989;
	bh=Yf3ca9Mi0d+ry55x/Zh45JIBOczuhwONJ+2qXQMvm5s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PbUApOtnAJScfSVJ+wLSFqNTRC7EJI6Fq5TtgfT8uvgOswNQmqfbxGMw5FzbN3SWV
	 +aDgOgDN2EUpE9Pa7zZG5SC4mh2c1FIAl70jm3Dtqaj7rM6cOUaOrBOrfNrSCxWigd
	 JuOE6hkU2wJa188xaRQEwgGOoDM8hWC8fg7MeokQ=
From: Darko Tominac <darko@embeddedsolutions.hr>
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	zhengzongmin <zhengzongmin8@gmail.com>,
	26031212468@stu.xidian.edu.cn,
	Szymon Wilczek <swilczek.lx@gmail.com>,
	Kyle Zeng <kylebot@openai.com>,
	Tristan Madani <tristmd@gmail.com>,
	syzbot+c824290332add8067111@syzkaller.appspotmail.com,
	syzbot+a63afa301d1258d09267@syzkaller.appspotmail.com,
	stable+noautosel@kernel.org
Subject: [PATCH 3/3] jfs: fix the page pins of an aborted transaction
Date: Sat,  2 Jan 2027 17:23:01 +0100
Message-Id: <20270102162301.2078213-4-darko@embeddedsolutions.hr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270102162301.2078213-1-darko@embeddedsolutions.hr>
References: <20270102162301.2078213-1-darko@embeddedsolutions.hr>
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
X-Synology-Spam-Status: score=3.409, required 8, ARC_NA 0, FREEMAIL_CC 0, FROM_HAS_DN 0, TO_DN_SOME 0, FREEMAIL_ENVRCPT 0, R_MISSING_CHARSET 0.5, TAGGED_RCPT 0, __THREADED 0, BROKEN_CONTENT_TYPE 0, MIME_GOOD -0.1, TO_MATCH_ENVRCPT_ALL 0, RCPT_COUNT_TWELVE 0, MID_CONTAINS_FROM 0.5, RCVD_COUNT_ZERO 0, FROM_EQ_ENVFROM 0, MIME_TRACE 0, __NOT_SPOOFED 0, __BODY_URI_ONLY 0, SUSPICIOUS_RECIPS 2.51, NO_RECEIVED -0.001
X-Synology-Spam-Flag: no
X-Synology-Virus-Status: no

txLock() pins the pages that a transaction locks (nohomeok), so that
they aren't written home before the journal. txAbort() unpins a page
only if it is on the logsync list, which says nothing about the pin:

- Any other page stays pinned for ever. A change that a later
  transaction commits to it is lost, even after a sync. The unmount
  waits for the page for 50 seconds, and then again under
  jfs_log_mutex, where other unmounts hang.

- The root of a B+-tree in an inode isn't pinned, but diWrite() binds
  its tlock to the page of the inode. If that page is on the list, it
  is unpinned twice [1], and jfsCommit hits
  assert(mp->nohomeok > 0) in txUnlock().

Unpin exactly the pages that txLock() has pinned. As in txAbortAnon(),
don't write a page home that has nothing but the aborted change,
unless it is new and has no older version on disk. Clear tlck->mp
first: the page may be freed then, and txLock() may still look at it.

This patch depends on the previous one. Without that, a failed rename
could cost more names than it does today.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: syzbot+c824290332add8067111@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c824290332add8067111
Reported-by: syzbot+a63afa301d1258d09267@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a63afa301d1258d09267
Link: https://lore.kernel.org/all/6b0c3f92.edd7c018.6fd88.e89b@mx.google.com/ [1]
Cc: <stable+noautosel@kernel.org> # only together with the previous patch
Assisted-by: LLM
Signed-off-by: Darko Tominac <darko@embeddedsolutions.hr>
---
An example: the last name of a directory's page is deleted, and the
page next to it can't be read. The unmount then takes 103 s without this
patch and less than a second with it.

 fs/jfs/jfs_metapage.c |  2 ++
 fs/jfs/jfs_metapage.h |  1 +
 fs/jfs/jfs_txnmgr.c   | 41 +++++++++++++++++++++--------------------
 3 files changed, 24 insertions(+), 20 deletions(-)

diff --git a/fs/jfs/jfs_metapage.c b/fs/jfs/jfs_metapage.c
index 41fe12e64..16eb15173 100644
--- a/fs/jfs/jfs_metapage.c
+++ b/fs/jfs/jfs_metapage.c
@@ -465,6 +465,7 @@ static int metapage_write_folio(struct folio *folio,
 		}
 
 		clear_bit(META_dirty, &mp->flag);
+		clear_bit(META_new, &mp->flag);
 		set_bit(META_io, &mp->flag);
 		block_offset = offset >> inode->i_blkbits;
 		lblock = page_start + block_offset;
@@ -778,6 +779,7 @@ struct metapage *__get_metapage(struct inode *inode, unsigned long lblock,
 	}
 
 	if (new) {
+		set_bit(META_new, &mp->flag);
 		jfs_info("zeroing mp = 0x%p", mp);
 		memset(mp->data, 0, PSIZE);
 	}
diff --git a/fs/jfs/jfs_metapage.h b/fs/jfs/jfs_metapage.h
index 2e5015c27..c810c4b36 100644
--- a/fs/jfs/jfs_metapage.h
+++ b/fs/jfs/jfs_metapage.h
@@ -41,6 +41,7 @@ struct metapage {
 #define META_discard	4
 #define META_forcewrite	5
 #define META_io		6
+#define META_new	7	/* not on disk yet */
 
 #define mark_metapage_dirty(mp) set_bit(META_dirty, &(mp)->flag)
 
diff --git a/fs/jfs/jfs_txnmgr.c b/fs/jfs/jfs_txnmgr.c
index 85192dd44..2e2be0c5c 100644
--- a/fs/jfs/jfs_txnmgr.c
+++ b/fs/jfs/jfs_txnmgr.c
@@ -165,7 +165,6 @@ static void txUpdateMap(struct tblock * tblk);
 static void txRelease(struct tblock * tblk);
 static void xtLog(struct jfs_log * log, struct tblock * tblk, struct lrd * lrd,
 	   struct tlock * tlck);
-static void LogSyncRelease(struct metapage * mp);
 
 /*
  *		transaction block/lock management
@@ -2676,19 +2675,30 @@ void txAbort(tid_t tid, int dirty)
 		mp = tlck->mp;
 		JFS_IP(tlck->ip)->xtlid = 0;
 
-		if (mp) {
+		if (mp && (tlck->flag & tlckPAGELOCK)) {
+			/*
+			 * Undo txLock()'s metapage_nohomeok().  A page that is
+			 * not on the logsync list has nothing but the aborted
+			 * change.  Don't write it home, unless it is new: then
+			 * the disk has no older version to read again.
+			 */
+			hold_metapage(mp);
+			if (!mp->lsn && !test_bit(META_new, &mp->flag))
+				clear_bit(META_dirty, &mp->flag);
+			/* mp may be freed now, txLock() must not look at it */
+			TXN_LOCK();
 			mp->lid = 0;
-
+			tlck->mp = NULL;
+			TXN_UNLOCK();
+			_metapage_homeok(mp);
+			put_metapage(mp);
+		} else if (mp == (struct metapage *)&JFS_IP(tlck->ip)->bxflag) {
 			/*
-			 * reset lsn of page to avoid logwarap:
-			 *
-			 * (page may have been previously committed by another
-			 * transaction(s) but has not been paged, i.e.,
-			 * it may be on logsync list even though it has not
-			 * been logged for the current tx.)
+			 * The root in an inode isn't pinned.  When diWrite()
+			 * has bound its tlock to the page of the inode, the
+			 * page has a tlock of its own.
 			 */
-			if (mp->xflag & COMMIT_PAGE && mp->lsn)
-				LogSyncRelease(mp);
+			mp->lid = 0;
 		}
 		/* insert tlock at head of freelist */
 		TXN_LOCK();
@@ -2859,15 +2869,6 @@ void txLazyUnlock(struct tblock * tblk)
 	LAZY_UNLOCK(flags);
 }
 
-static void LogSyncRelease(struct metapage * mp)
-{
-	struct jfs_log *log = mp->log;
-
-	assert(mp->nohomeok);
-	assert(log);
-	metapage_homeok(mp);
-}
-
 /*
  *	txQuiesce
  *
-- 
2.34.1

