Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678942;
	b=F83X7+2YTa7WFaXByGY/zvuXT7+JBxl+jr5ctfC8vKKE0auuqxuSYZlkaD75DzTYVV3I
	 X8NZs+moo1RV/4+2M0UklOv2S9klOpUwy6o+/7RlCkV3+CEV4eJGUDGMwkpUfRsQ7sV+U
	 OVrKiXjJSHVa6IoZt7h9dOamLwzO93KdTG1sb7XRYgsxcU+xzUCbIJIAp/mWu8/mFbRqH
	 GphXdVBBPNqrxYu1/fdQSla8i+BpFzMjJBYbARfRG+VNpZ5XzoSTOP7ysTFC27dzieBQG
	 swUJkfpNdoWU+umOP6jFSVs2d7jvBtRyFxN2gcJl+uq9NLxXtlXCCOk49wzpx7XkH1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uHIhdiCoY9Hj/U5YvTQqLYh2dwWXKQjIOjx0E8XmnzU=;
	b=gaZSMZKcF19SDR7K1GEjmYuIRMAUcOEyU2T3OIyqU32gdsmKbNL31l1J8lwUlw8/K+jt
	 LzvkTyOWUSon7Y5Sh3MTKDwHVf+ZXMmBOV2T+BxP57VxqTvU2azJh2Etc7zhKKR1O1nvz
	 iwRXtq3bj+doB3Mna7171rheFI8+TxbFWRFr727zDfLR5SJdAc1TfK6teHyia2y80vVaw
	 /GCVD5ezWab8NmD6DfZo5jLtLSl8kPnhgJydEXMI3WGcIKWazP9HlaQY9H5wWAbw2op/8
	 T4PXWOhK+Gu+MGlrAGVCFt9ql1ZBUKl+Pw4JCTBbDfhO9nW0anaHKCsTrHxbMd6+ISQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNtw8hRV;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAD8606A686
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 01:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EAD8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNtw8hRV
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so3506675b3a.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 17:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678942; x=1799283742; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uHIhdiCoY9Hj/U5YvTQqLYh2dwWXKQjIOjx0E8XmnzU=;
        b=UNtw8hRVxnTXFGBHxsZ2rCvbNd25NdCncy9gXVITcTKFXaQe1RSdExhyiSy63/FqJt
         NFvQaNhJaTQKZWh1eim6c3g5VU5JVpCX6MSQF7yjLlu7hR4qv3ZvPO4HBpdVxq64qvDw
         bikkkVvbPsYXEhFVZIAJflaBYjIMtp4xp/RF69Ny7jw7OphpYKR+4QNKGyGWst0crXCE
         vyE7oKbYAl85sSoO967M+qfhkKI+QjKLbt1LMlCsskqqWv46BQQPmdEplUdmWHT4CK8l
         XwhfezSMZJ3nEcs8spQNLcQo+qlQol8nSCdSoqRU5yWm4JXi2VYsZ26F2cZksQfczqFb
         JV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678942; x=1799283742;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uHIhdiCoY9Hj/U5YvTQqLYh2dwWXKQjIOjx0E8XmnzU=;
        b=jtdxJz4HVx+oxT2hGDXLAitjDG0xMkUU4OBsAusyYQcQwsmO1RWHGYWlwGogikZubx
         Ju8wqgzOOWq+gZnMlwRulbsTQHq/VuNvtPkLRWyyNejuS5y0SNLmEKIAR8l1DCp7wdFO
         BUMzF59HNwaNIr5HiIwGEdVCOQMtKo670jYDvd03Duy8oPGYn+cZTAPJqpamCgE/99kt
         5Tab84RMgfSO7X3mtz47H33SHpACTLip4P1M+rwYWqoo3R5bTaf1SzYdw3d7QNzFyzjI
         bXSee1s8Ewd2x59LD9UpYiRvsHd4/jt0xBZ/2yypZwkr4NEktpB6gns0tYbzeIMullRO
         2Bhg==
X-Forwarded-Encrypted: i=1; AL+hErFRReX78V59hSP4Z1RQYviKNFXKG84JVR9cYTnDFDw4mj5w/pUJ/CjBY3rOUeXFPtHQ8Q1ph3BdohygX3eo@vger.kernel.org
X-Gm-Message-State: AB4q+uGAcqjq4U0JF+V7WBtsfYi9rj/OqlbZrEiKlFsd1gOCpawziyea
	wTjDMliM7oaQlnWGE6ICx+/aZdHlQDt9Acc/e9WRRHkTNF+xQBhpV4QW6CtKV+5JVZg=
X-Gm-Gg: AZFdTZd7t4EvR6aGCBgJJG0yFQTiqiutmpfd0JOD6rzq0bZlhs32SlW1JyLS94XLDG3
	HhSY6okk6FqsVGgvJPqDYNNGr860OK2QlYzU6aPbzsu5UkpelWs/nBs15nZ1BevXI0Y5nAtA06p
	UQClrcIufXD5lTCusFbB4vlmg2WhOAWp8f20j7i3MwdMd2vxnjhqR1ISwn++IUWvcNyD0Buem0i
	6FTBPg7kk5xDG11alt8+lZPITD7YzZigNFDDp0d3LQXAaRM/Igjp+RVoSRp9p2vIZGfpt9Kk0Tj
	L4Z5F3piiQOPehtRUdl3xSBP+9hpFyfYVUf9/ONUUXoc5fdwOOWQzTfM/w5lvCY0grXx1CA0AGS
	WeaC5F1AfoGIfDXXCMP6LO4gJ7fo8UIvsngWuh2rpTdPNI6hgJZGUx4vPczD1zYZjPXXuWaCeYd
	dExaKJuN4tNheZOIkJY4deOVdtmuq4lMzvzqbvixDFpEiNuVF6Z0QStNKdjU18Q9IkcX7IApGKn
	CvSL1A/DsxHK/HWexWfQgdiX8E2MKajdb0TRsExxLdw9zOB6TZeyyTaiL5xFoiGXggbafIZ7/kQ
	5z0IKT5HrX8gikY06vYMZw4chsgfGOBi79zR6fO7K7RsoaRROTCnUGb+1ew4/uzvoF/ZPCQkH9H
	iFfMFvbrntA==
X-Received: by 2002:a05:6a00:a93:b0:8e1:b5e7:a95f with SMTP id d2e1a72fcca58-8f274d70649mr20407116b3a.24.1798678941736;
        Wed, 30 Dec 2026 17:02:21 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm25407472b3a.20.2026.12.30.17.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 17:02:21 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] exfat: report which option cannot be changed on remount
Date: Thu, 31 Dec 2026 01:02:13 +0000
Message-ID: <20261231010213.255074-1-xqjun0315@gmail.com>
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

When a remount tries to change a setting cached in inodes or dentries,
exfat_reconfigure() returns -EINVAL without identifying the setting.
For example, a caller that passes both errors=continue and a different
uid gets no indication from the fspick() file descriptor that uid is
the problem.

Return the name of the first changed setting from the existing checks
and report it through invalfc(). Keep the comparison order and report
the effective mask (fmask or dmask) when umask changes both. The legacy
mount(2) path gets the same diagnostic in the kernel log.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with lockdep on exFAT volumes with 512-byte
and 4096-byte sectors. Checked all nine fixed settings via fspick() and
fsconfig(), including mixed options and umask. Rejected changes still
returned EINVAL, with a diagnostic readable from the context fd. Also
checked unchanged settings, changes to errors= and legacy mount(2).

 fs/exfat/super.c | 44 +++++++++++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/fs/exfat/super.c b/fs/exfat/super.c
index b6e826e4a..b440a8706 100644
--- a/fs/exfat/super.c
+++ b/fs/exfat/super.c
@@ -789,6 +789,31 @@ static void exfat_free(struct fs_context *fc)
 		exfat_free_sbi(sbi);
 }
 
+/* Settings cached in inodes or dentries cannot change on remount. */
+static const char *exfat_changed_fixed_option(const struct exfat_mount_options *old,
+					      const struct exfat_mount_options *new)
+{
+	if (new->iocharset && strcmp(new->iocharset, old->iocharset))
+		return "iocharset";
+	if (new->keep_last_dots != old->keep_last_dots)
+		return "keep_last_dots";
+	if (new->sys_tz != old->sys_tz)
+		return "sys_tz";
+	if (new->time_offset != old->time_offset)
+		return "time_offset";
+	if (!uid_eq(new->fs_uid, old->fs_uid))
+		return "uid";
+	if (!gid_eq(new->fs_gid, old->fs_gid))
+		return "gid";
+	if (new->fs_fmask != old->fs_fmask)
+		return "fmask";
+	if (new->fs_dmask != old->fs_dmask)
+		return "dmask";
+	if (new->allow_utime != old->allow_utime)
+		return "allow_utime";
+	return NULL;
+}
+
 static int exfat_reconfigure(struct fs_context *fc)
 {
 	struct super_block *sb = fc->root->d_sb;
@@ -796,6 +821,7 @@ static int exfat_reconfigure(struct fs_context *fc)
 	struct exfat_sb_info *sbi = EXFAT_SB(sb);
 	struct exfat_mount_options *new_opts = &remount_sbi->options;
 	struct exfat_mount_options *cur_opts = &sbi->options;
+	const char *opt;
 
 	fc->sb_flags |= SB_NODIRATIME;
 
@@ -808,21 +834,9 @@ static int exfat_reconfigure(struct fs_context *fc)
 		mutex_unlock(&sbi->s_lock);
 	}
 
-	/*
-	 * Since the old settings of these mount options are cached in
-	 * inodes or dentries, they cannot be modified dynamically.
-	 */
-	if ((new_opts->iocharset &&
-	     strcmp(new_opts->iocharset, cur_opts->iocharset)) ||
-	    new_opts->keep_last_dots != cur_opts->keep_last_dots ||
-	    new_opts->sys_tz != cur_opts->sys_tz ||
-	    new_opts->time_offset != cur_opts->time_offset ||
-	    !uid_eq(new_opts->fs_uid, cur_opts->fs_uid) ||
-	    !gid_eq(new_opts->fs_gid, cur_opts->fs_gid) ||
-	    new_opts->fs_fmask != cur_opts->fs_fmask ||
-	    new_opts->fs_dmask != cur_opts->fs_dmask ||
-	    new_opts->allow_utime != cur_opts->allow_utime)
-		return -EINVAL;
+	opt = exfat_changed_fixed_option(cur_opts, new_opts);
+	if (opt)
+		return invalfc(fc, "Cannot change %s on remount", opt);
 
 	/* A shutdown turned discard off for good. */
 	if (exfat_forced_shutdown(sb))
