Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235227;
	b=hD3sVyprKqF+MPiPgxpf551SAR2+m4ZRspFslZNUujuRW5rMO5vnJ/jRNx0bHCRJuCAe
	 6m/Mz9+7+WXwQM/pneUF9XL4Z3FoTHt9BY6he2athP2QyiWeLyYrOuIW13h4TllYxGQzU
	 WmHPPcX/ZBIgabC9ESGNV8h6ubnBN8gJeMzJUbFWjioZkjY/4IqWtsl72VvP5x73qdOwp
	 LcUFqHsThQ/Am5L5pBRLAYlPSCx29ZayoJ84PfJTUL5eAfJhkW+B1jL6M7k39Yf04B5Jy
	 soi86kG3x1ygn6Sk3ZFZRqpqPm/s0uXWfLS+zdnOKA7xyxl4lFFC/N8yahNTVL/axHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rGwbqlQFcIODTKNdAGhUUfr38r9MhDRgGv7BnAx2q9w=;
	b=HdNK5uSfgGn066VsjySLlt0SbggV8JF7A2Qc7XLs1UPALJ2zhCaIw2KrOsVJa0H6wyuJ
	 aS5e8+nRsQPko6ss9JtQ5r0puv3rkPWqOEa9r767UQjNh6jW/SuDSXiiqoJTNPQaSailV
	 EfA2cfd9wi27m6dQ2Sfk+sUgOkJ6BD7zfmKI3A6HoPa4WIX/5n2NH/nI2ieMUh/ETd8e1
	 O0xFpVwRF+8fPGYrzlF4QmY7w+l8EEYKP07hutHtjiIjsHrUscUTFmSMWBkIuOAw7jBpt
	 V9rrEPfWnEA3EinAeLzLjTmM4dK2KKZSXYBAPfnp6PsgnjnjdJfYZkTbIsxeGr69EMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8b435AR;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7901B606A32C
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 18:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7901B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8b435AR
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2ed408b0d0bso73260595ad.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 10:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235227; x=1796840027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rGwbqlQFcIODTKNdAGhUUfr38r9MhDRgGv7BnAx2q9w=;
        b=b8b435AR4jFqNFX9Pd3+LKjzkQ3rwULqhithxstbH98+Y+sBuYo+tJR3cOthWLrerw
         x5gAzsCSJfdSmSVEIYC9P6CJZBMIWWe8mBZ1e/hSIvd1Vxe8Ei2Tza0a0To8OAAINY4j
         o23Fsxo3T0jls63HpXxhOFcjNJO5HRbJk7MvpeS2ccJdbeZbPRvSbA8c5hfoTA9K8083
         2KfAgwJ6YqpLwdWBc05Q4doUyk8Vc/jRe+T1IK5/bCzGqJXU9jf6Tc9eD5+x/lx767no
         OwHEFEZbjwz1MO03T6Z4tjE1Ksp5PwTPvZ7tpnfD3IGWvIMho16DpSM8woNEk4cR775M
         yU8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235227; x=1796840027;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGwbqlQFcIODTKNdAGhUUfr38r9MhDRgGv7BnAx2q9w=;
        b=mcuUY/D+YeHsR4M3c2spoF4ucZDpEqqlLaYgxuTRSe98zZaelM4NaiQvnq6t/GxbSI
         /2i9UEr04pkgGa6n8rVO/Z00oPqG6qFKffs+6siRo6hz2s3ERu46HOmb96YY91JULluf
         Dsq1gddvu5GTshyabHC0p1Ke7BX8hQccXy8nGbX+M8OVHPdqIdtt/TBsaJsiyCmU1NWi
         JW/n9/hjhkccLwBlW97mkbYUv19H+xbDg1zS6u9ooYDfuAA1KhQzhhxoKA16vLAJ5yV3
         7ApgRh82pl0Zlx3ccoz1Eq/+6ic+xT9iowlN02/rBhly6vdG+ujomDuucxvUnbMdUSUo
         +cQA==
X-Forwarded-Encrypted: i=1; AL+hErH56H+DG89bPiYhxeGExcaPv0v07Ta735LBXhEcI0wDasTVJijfcbKuzIPwZyka0AoUgcP+6K/4P9gUM6rq@vger.kernel.org
X-Gm-Message-State: APuU4Z+PdRxhLgcySAuluMhisUgGonjCIWR8Ur8hCcAMZOAGFMVYUu4O
	vwLn9y4XEpMjuliSzOGs7/5T+rU1mE3qqZ1fHEflUpZykWuXU1uZdsBC
X-Gm-Gg: AZFdTZe+Lln1g+4KLO55E5hzIp4VyVZoJ2sPUC433Ukpef6PvTZiy0KudsTx9bemFqc
	Li9HtoxxZjfh0m0NimHMBHcL5WUr0QhABsMK9UzPH+cFgmx7kVog+25vAwwBYrJyaCCxFxlvUqC
	oOebBYZU237nH0UKf1O0B+13p71lWeVQPWmWJVD6V9/BZkqhkby6+sJUI6eJzjJijkZSjWltmTi
	eTzz8q4DKlbrczohdpB2C2tjIAExX1LW4qlwQwrMEMKpAP2f3clqQg4PBpLeH1X9yEYFkK1d6co
	P37odWMEZhAWFBGICtrGM0aLSlsZITps6gov/N57FG17ZTHgoF7EjkI9LVkrZ6FxsAykBEXwqpc
	GDArH3TruSPmZjQFfw6FfpQQaCkUaMnRERgCOSaKrnFkxyFWXA69C8C+Q89pPKMMhFieJwhOS8+
	kyruCJqqKEzRMtuVOZCpJLZ7ZnmveseSru0U2c+k+CbEQDJ7CuFHE9kkcygMkQywkqacOYBDaJX
	B/qtlmfuIvZS7ay93lb0tWtD/5Tui7aOUfJb1BZTYpZTtWbmbedFSJEESP3Frcr7glJse5Htrpd
	jF4h3KW5DO9dCPbXmNIPGQCUF1fsiDvwO0TODhyDwfD0r8uEHIE26XSYALlA/Jitto6y3OP+g2I
	7Hw==
X-Received: by 2002:a17:902:ec8b:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f03f16ac73mr427896055ad.45.1796235226703;
        Wed, 02 Dec 2026 10:13:46 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f11770df61sm92801755ad.53.2026.12.02.10.13.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:13:46 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Amir Goldstein <amir73il@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Miklos Szeredi <mszeredi@redhat.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+f968afcac117a84b7f14@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] fsnotify: use rcu_access_pointer() to test the mark connector pointers
Date: Wed,  2 Dec 2026 18:13:38 +0000
Message-ID: <20261202181338.4162502-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

fsnotify() skips objects without marks by testing sb_marks,
mnt_fsnotify_marks, i_fsnotify_marks and n_fsnotify_marks for NULL
before it takes SRCU, and fsnotify_mnt() and mnt_notify_add() do the
same for n_fsnotify_marks. These are __rcu pointers that
fsnotify_detach_connector_from_object() clears with
rcu_assign_pointer() when the last mark goes away, but the tests read
them with plain loads. KCSAN reports:

  BUG: KCSAN: data-race in fsnotify / fsnotify_detach_connector_from_object

  write (marked) to 0xffff88810024bbb8 of 8 bytes by task 4110 on cpu 1:
   fsnotify_detach_connector_from_object+0x319/0x370 fs/notify/mark.c:423
   fsnotify_put_mark+0x1d8/0x590 fs/notify/mark.c:476
   __do_sys_inotify_rm_watch fs/notify/inotify/inotify_user.c:796 [inline]
   ...

  read to 0xffff88810024bbb8 of 8 bytes by task 11515 on cpu 0:
   fsnotify+0x339/0x18b0 fs/notify/fsnotify.c:542
   __fsnotify_parent+0x2f8/0x3a0 fs/notify/fsnotify.c:241
   fsnotify_parent include/linux/fsnotify.h:96 [inline]
   ...

The race has no functional effect: the tests only compare the pointers
with NULL to skip the SRCU section, and a stale value only means one
event is or is not delivered to a mark that is being added or removed
at that moment. The plain loads still let the compiler tear or reload
them, and KCSAN reports them.

Use rcu_access_pointer(), the accessor for testing an __rcu pointer
without dereferencing it, for these tests.

Fixes: 08991e83b728 ("fsnotify: Free fsnotify_mark_connector when there is no mark attached")
Reported-by: syzbot+f968afcac117a84b7f14@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=f968afcac117a84b7f14
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The syzbot report is in syzbot's moderation queue and was not sent to
the lists; the Closes: link shows it. kernel/auditsc.c has the same
plain test of i_fsnotify_marks in two places; that change is sent to
the audit maintainers separately.

syzbot has no reproducer. Tested in QEMU (2 CPUs, the syzbot config,
kernel 8d7fe9885c62) with a test program in which threads open() and
close() one file while other threads add and remove an inotify watch
on it, with KCSAN switched on at run time and a report filter for the
functions on both sides. Without the patch all 5 instances reported a
race under this title within about 90 seconds, 4 of them this pair
(fsnotify.c:542 against mark.c:423). The same title also covers the
i_fsnotify_mask stores in fsnotify_detach_connector_from_object(),
which "fsnotify: use WRITE_ONCE() when clearing the object mask on
detach" (sent the same day) fixes; with this patch alone the instances
stopped at that pair after 98 to 159 seconds. With both patches none
of 5 instances reported anything in 10 minutes each.

AI tools assisted with the analysis, the code and the changelog.

 fs/mount.h           |    4 ++--
 fs/notify/fsnotify.c |   12 ++++++------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/fs/mount.h b/fs/mount.h
index 4d23cad..b4a019f 100644
--- a/fs/mount.h
+++ b/fs/mount.h
@@ -244,8 +244,8 @@ static inline void mnt_notify_add(struct mount *m)
 	if (!list_empty(&m->to_notify))
 		return;
 	/* Optimize the case where there are no watches */
-	if ((m->mnt_ns && m->mnt_ns->n_fsnotify_marks) ||
-	    (m->prev_ns && m->prev_ns->n_fsnotify_marks))
+	if ((m->mnt_ns && rcu_access_pointer(m->mnt_ns->n_fsnotify_marks)) ||
+	    (m->prev_ns && rcu_access_pointer(m->prev_ns->n_fsnotify_marks)))
 		list_add_tail(&m->to_notify, &notify_list);
 	else
 		m->prev_ns = m->mnt_ns;
diff --git a/fs/notify/fsnotify.c b/fs/notify/fsnotify.c
index 8657bb9..a496220 100644
--- a/fs/notify/fsnotify.c
+++ b/fs/notify/fsnotify.c
@@ -537,11 +537,11 @@ int fsnotify(__u32 mask, const void *data, int data_type, struct inode *dir,
 	 * SRCU because we have no references to any objects and do not
 	 * need SRCU to keep them "alive".
 	 */
-	if ((!sbinfo || !sbinfo->sb_marks) &&
-	    (!mnt || !mnt->mnt_fsnotify_marks) &&
-	    (!inode || !inode->i_fsnotify_marks) &&
-	    (!inode2 || !inode2->i_fsnotify_marks) &&
-	    (!mnt_data || !mnt_data->ns->n_fsnotify_marks))
+	if ((!sbinfo || !rcu_access_pointer(sbinfo->sb_marks)) &&
+	    (!mnt || !rcu_access_pointer(mnt->mnt_fsnotify_marks)) &&
+	    (!inode || !rcu_access_pointer(inode->i_fsnotify_marks)) &&
+	    (!inode2 || !rcu_access_pointer(inode2->i_fsnotify_marks)) &&
+	    (!mnt_data || !rcu_access_pointer(mnt_data->ns->n_fsnotify_marks)))
 		return 0;
 
 	if (sb)
@@ -710,7 +710,7 @@ void fsnotify_mnt(__u32 mask, struct mnt_namespace *ns, struct vfsmount *mnt)
 	 * This is an optimization as well as making sure fsnotify_init() has
 	 * been called.
 	 */
-	if (!ns->n_fsnotify_marks)
+	if (!rcu_access_pointer(ns->n_fsnotify_marks))
 		return;
 
 	fsnotify(mask, &data, FSNOTIFY_EVENT_MNT, NULL, NULL, NULL, 0);
-- 
2.53.0

