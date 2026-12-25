Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210834;
	b=g+QIXi8EO7Q3+rUQSE8E3FYRFe5s9J4bJqTlEq5e75cn6s/8ji5QnYhtdayudY6seGtE
	 R2ofKJfqREHf2AXczD+i11ieDspc+9Dp3wZbFTfM+1ny8YYY0GEXEH/JFPf6ckW14YVKp
	 1BYEhmTP/gkaNA0aUlZwvOr9BwOY/wEa/il+KaOQ/BWQITlJmME6mp5oOlr74uWHht5qV
	 xg/t5oPMjuKTchNmAAzWsSzpDgimobgR/OdzZhumTga2D4ak+zv6zSc39hBOfrlHWX3oq
	 0coQ7Bj8P/2mF8kruvz6PwbAw8QpVxiQF1zq8wnvMxiahApyqP34gGAkBhvGZfKSNOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hzBVC5m6UyAxAr+e0Gh40prLJzjiSMiRx+0Zaxtlwew=;
	b=TCq9gY808fyv6TWHzgn+Ec4t4HLsmovNQsgh8Nfbo1v0yHHdeisc1HK4WGRYqg5yjpXc
	 xpQSBvINwMnPVK9Bxruan1Db+JeiVdTyJn3NgUsm9nGA5jBFyttYlX9D1oa9K1qfmuz03
	 jFOL6y5UcRNbUreQ7+kWYGkSmt70a1FJOB7ZIP3G7hESb6+tZFGMHbyiWySuKMBC0Cz4a
	 Sk0tHuvVIV1+jl6JQhnx1Vgptnc/7aMSCPAqNJ0wPrxQ+wmpoloBAOlDUv5RxSPSFeJo+
	 Jj2774ofUZisllrHjK0KCB05UpAVMnFhKEI6ABDdNMRxSuql3f4OryuMC1CDjr/5qLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGKZ7Wwx;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E40606A321
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 15:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E40606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KGKZ7Wwx
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c565597922so2787488e87.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 07:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210832; x=1798815632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzBVC5m6UyAxAr+e0Gh40prLJzjiSMiRx+0Zaxtlwew=;
        b=KGKZ7Wwx1uuCDrJWfUC+r4/6WVskCaQE8clY2dvu3F90bs6ff/vDszhV7SM8L+UYPc
         mRV2O9bsl9sAafCLpYpHgDysyWLtIgNyFWrTUgFZLvtaCgLN7oD8YBUUiAhVVGV0S4oI
         WaUWQNDZL6pdNNQwE+7JrjwB9SsJSCK/WL9phL7wPOHFOeplkaAs8YvgDTHhafD72RjD
         DTn13Yb40hcYv2BXLGtUbGmkONNlHinTHOjI2clUjO0Nt7qL5G5sAUUucPUxlrOnBZUs
         kIROO7E5fwrB2nV6KCVyMej5ACnpblgAR3D35fljKn30y9UlEc6Qz/WmSE7nwLWZ0lBq
         dPdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210832; x=1798815632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzBVC5m6UyAxAr+e0Gh40prLJzjiSMiRx+0Zaxtlwew=;
        b=hcsoaexJzdBUrZ9yHzZ1f2ouzsMjgv3UIxWKkynwcfp6aOmxb0VgUJsfys5Zu8OxE7
         gXAXiFOppKPpBdfbj/5OnzUnr475VXPGMzLXzZiVDvNLb9Y32y+anEYgHkn50E6Yi4XL
         2egPK0FZeIOTMFXLH6JSRYK8NvdtshhPOzMFv44+ycs5iuuHsgPbGGYWQ047nlTDM691
         SUWYyPs2/NvyIuNc4QhpXGSKPF6Xkz6czXxb2kUXre0Dxa2pAEMnvg0A8i1rByyYs/Nq
         JvI4mQBOEeaeLD3SPZIV1SGyxuESQZHzfCQAcgc2LKicdtiWNTUYUMti+7lKN7+TnfBa
         eRLQ==
X-Forwarded-Encrypted: i=1; AL+hErG8cdAfGx53xAVI8OtV6xZ5T5EcwEZnRjbHRbMSVktkcBwNxABfDsNweaopd+ARm2f2IWLTTEmA0NcwU+vY@vger.kernel.org
X-Gm-Message-State: AB4q+uGyUduALvioD5mSlftzcUzW2QnfH103UDLf0WGqgyTDruXKecda
	v2CooSQi+IoN0pkZZ0jpIVfrSIzt5FjAE9IYZoRVSJkKB9GCf/5h0o/q
X-Gm-Gg: AZFdTZeWdUAno5kI1an/hW/hE0fUs0stHANfVbAyim1mlUVH3LWENoYAQjKKIMCNl5W
	v6LIcNK8xp+xPvvILs+G2ZoItUJ3+0Le3hDdgyL/0HFznuPGOE7Lv0ZK5GMhN7mELSPb50LxvLE
	1uLYJLF4wWWsZ2o27ztNf5xjVhn+M08a8KK1jv8rmIpfNMOE6Zaq35lMZAKvJpYkI3cTooADYq3
	oDzR0USKIqxmbH2e2HGeh54rPLW2RJHvjhLoNR1+dTTX/4CfQvHcZQAMit4XFQ55zgfAqc+kxxs
	5LxqIJ4uWoyyoyR0lxPVLahtKGAb1uMjU/qA24qwDCbQ0FutY7EL4CPcRaW1LPrFS8kZC4kbG2V
	bfxFPUVShO59ls5sNVjJPGzuoQxPZFX+SHQvew3wkEsCWTVtZK9/OljyZ3e8HR5yNzVgwpnl7Iu
	GGe/oxIr8+oVyoOZtmJFbXuudt7U4O7wxGQjs4B4KDREiA6noZm/IDOBBFIqmQSe01Tvgj79STN
	WaBIJEwCRH1OsNDEA0LEJ5Wd3Qr+263hdhwRRWrfP+UUIxy77Qdjl6eUd3H6glBOJeW1CSqfdu8
	Qjrf8reYhgPtOEb13o+HevacRB5aWTlerUfJNJTM09Z7RdkeJvvMhIG6x7vFh3wk4ONajAQx/Uu
	TJzLA
X-Received: by 2002:a05:6512:130b:b0:5bf:b7d8:dc0c with SMTP id 2adb3069b0e04-5c5a3d2be47mr2972061e87.56.1798210831513;
        Fri, 25 Dec 2026 07:00:31 -0800 (PST)
Received: from xen ([2a03:ec00:b989:e414:8e0:afff:fea1:4b57])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d220dc1fsm854316e87.43.2026.12.25.07.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:00:31 -0800 (PST)
From: Mark Shishlov <marks.sislovs@gmail.com>
To: shaggy@kernel.org
Cc: brauner@kernel.org,
	sandeen@redhat.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	jfs-discussion@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mark Shishlov <marks.sislovs@gmail.com>
Subject: [PATCH v2] jfs: refuse to change nointegrity on a read-write mount
Date: Fri, 25 Dec 2026 17:00:26 +0200
Message-ID: <20261225150026.84885-1-marks.sislovs@gmail.com>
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
Content-Transfer-Encoding: 8bit

Since commit 945be8ca819e ("jfs: convert jfs to use the new mount api"),
jfs_reconfigure() copies the parsed flags into sbi->flag before it
compares the old and new JFS_NOINTEGRITY settings.  They are always
equal, so a read-write remount that changes nointegrity no longer
switches between the real log and the dummy log.  /proc/mounts reports
the new option, but the filesystem keeps using the old log.

updateSuper() looks at sbi->flag too and can write the wrong state:

 - After remounting a nointegrity mount with integrity or ro,integrity,
   a clean unmount leaves the superblock marked FM_DIRTY and the next
   read-write mount fails:

     jfs_mount: Mount Failure: File System Dirty.

 - After an error, remounting with nointegrity makes the unmount mark
   the superblock FM_CLEAN in spite of the error.

Dropping the early assignment alone would bring the log switch back, but
that isn't safe on a mount that is in use.  Nothing keeps writers out
while jfs_umount_rw() closes the log and jfs_mount_rw() opens the other
one.  With a single process writing to a file, the switch hits

  BUG at jfs_logmgr.c:1585 assert(list_empty(&log->cqueue))

in jfs_flush_journal().  It also can't work after an error, when the
superblock is dirty and jfs_mount_rw() fails with the log closed.

So refuse to change nointegrity if the filesystem is read-write and
stays read-write, before any other option is applied, and remove the log
switch.  The option can still be changed together with a remount to
read-only or from read-only to read-write, where the log is closed or
opened anyway and the VFS keeps writers out.

Drop the early assignment as well, so that a remount to read-only closes
the log with the flags it was opened with.  sbi->flag is then set where
the code before the conversion set it.  The exception is a remount to
read-only after an error, which returns early and now leaves sbi->flag
alone, so the unmount doesn't mark the superblock clean.

Tested in QEMU with KASAN and lockdep: changing the option on rw to rw,
rw to ro and ro to rw remounts, with concurrent writers for rw to rw,
and after an error caused by a corrupted directory page.  The on-disk
s_state was checked after each step.

Fixes: 945be8ca819e ("jfs: convert jfs to use the new mount api")
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Mark Shishlov <marks.sislovs@gmail.com>
---
Changes in v2:
 - Refuse the change on a read-write mount instead of making the log
   switch work again.  v1 crashes if files are being written during the
   remount, please don't apply it.
 - This also covers remounts after an error, which no longer set
   SB_RDONLY in mainline.
 - Update the documentation, new subject and commit message.
 - Correct the spelling of my name.

A read-write remount that changes nointegrity now fails with -EINVAL.
Since v6.13 it returned success without switching the log.

v1: https://lore.kernel.org/r/20261202210912.3437967-1-marks.sislovs@gmail.com

 Documentation/admin-guide/jfs.rst |  2 ++
 fs/jfs/super.c                    | 24 +++++++++++-------------
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/Documentation/admin-guide/jfs.rst b/Documentation/admin-guide/jfs.rst
index 9e12d936bc90..bbbd7cf1137e 100644
--- a/Documentation/admin-guide/jfs.rst
+++ b/Documentation/admin-guide/jfs.rst
@@ -32,6 +32,8 @@ integrity(*)
                 Commit metadata changes to the journal.  Use this option to
 		remount a volume where the nointegrity option was
 		previously specified in order to restore normal behavior.
+		A volume mounted read-write has to be remounted read-only
+		first, e.g. with remount,ro,integrity and then remount,rw.
 
 errors=continue
                         Keep going on a filesystem error.
diff --git a/fs/jfs/super.c b/fs/jfs/super.c
index e7b43c2860a3..faef7593b3fc 100644
--- a/fs/jfs/super.c
+++ b/fs/jfs/super.c
@@ -372,10 +372,19 @@ static int jfs_reconfigure(struct fs_context *fc)
 	if (ctx->resize && sb_emergency_ro(sb))
 		return -EROFS;
 
+	/* The log can't be switched while the filesystem is in use. */
+	if (!sb_rdonly(sb) && !readonly &&
+	    (JFS_SBI(sb)->flag & JFS_NOINTEGRITY) != (flag & JFS_NOINTEGRITY)) {
+		pr_err("JFS: can't change nointegrity on a read-write mount\n");
+		return -EINVAL;
+	}
+
 	sync_filesystem(sb);
 
-	/* Transfer results of parsing to the sbi */
-	JFS_SBI(sb)->flag = ctx->flag;
+	/*
+	 * Transfer results of parsing to the sbi.  sbi->flag is updated
+	 * below, as the log has to be closed with the old flags.
+	 */
 	JFS_SBI(sb)->uid = ctx->uid;
 	JFS_SBI(sb)->gid = ctx->gid;
 	JFS_SBI(sb)->umask = ctx->umask;
@@ -431,17 +440,6 @@ static int jfs_reconfigure(struct fs_context *fc)
 		JFS_SBI(sb)->flag = flag;
 		return rc;
 	}
-	if ((JFS_SBI(sb)->flag & JFS_NOINTEGRITY) != (flag & JFS_NOINTEGRITY)) {
-		if (!sb_rdonly(sb)) {
-			rc = jfs_umount_rw(sb);
-			if (rc)
-				return rc;
-
-			JFS_SBI(sb)->flag = flag;
-			ret = jfs_mount_rw(sb, 1);
-			return ret;
-		}
-	}
 	JFS_SBI(sb)->flag = flag;
 
 	return 0;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

