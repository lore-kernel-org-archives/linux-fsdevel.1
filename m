Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418490;
	b=2pHY/0M0iJSYwkllU18qP1o0fNlf0PP3z1JXmkYKBls/FAvUDTvT/aSrH/NC43yt6aLV
	 vEh8iYngoToypwtpEHoTshcXUuusCg8UT/XPvpJbtMcf+Gr9jrygS3qTaTDaCNhFebgjy
	 qSlJbsGJILAXPU0AT2ZaqIOiMnE9ZYD8JrxmfX1p3fIHTz8URhegvoWteLuCvMga9MHc3
	 F4dlR6ZggoEML1pRvXl7nn0hMeix7ynZmgbltGCH8vUioKP91SmCVG0wgifoLuW/u5jKD
	 FDrwB5rGga4jV3lZxquDqVShV3yqJlLpncR5OM15MZFTt8vGHGIzXMc/U0FDbHir+tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I4mle4/EweUz0Ktb901N18CCWNLS8UTnYtiza9ZzuOI=;
	b=UtU+kF2XWYHUodjYh1UpXRKkkmFoZL+iLzhqepK6HTuIJoPTU2tRfa8EttkyV82PJ7jS
	 LbpINnycLYCXFHpX+2nnYLdMrsrUk4MrGrQdlNyXbXm+/FPPJooptAWu7xSSr+LI5BvDZ
	 QmFR8IE538pzMnxsKMjW3cQdAw5yGRr8oOATJrZnQAbQwcHC5SYSntH7Qs/IfIrPBK9uj
	 vsYuOd0U6Vo93uDzEr2/5R8Y7nQF0OWxUeIDLNN93X9JQ4Omg/yvXJlalGs4gvEbpaD75
	 jdADY1hpL8tASS3ODvYvunJ6o2JCYDCedotC6Ksxpvm6BXwTHhdDDVO+4VVEqh/AnDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BSj7hRZA;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8C5606A68D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 10:54:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8C5606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BSj7hRZA
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f0c6476ba5so329649b3a.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 02:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418487; x=1798023287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I4mle4/EweUz0Ktb901N18CCWNLS8UTnYtiza9ZzuOI=;
        b=BSj7hRZAUclnv0vr+o6Dg15nzpEJTYsopusnw0mIZ5eX2Kc4sYBChJIOflfTtoWpUG
         HnAW0tvEAQcPj1gymCMxXCmgqcsjRKZSrMCK5k6jR66rEC3L0IF5HYNzRiQ/iSJI4iQI
         shMeKFFm+mYq1PYNnJ3irAIVNqLjZOY44w1/XOEQiP568sEqPqI4YJqpuLHuludcHop4
         ufNnDm7hwoi0BlnDk9mZM4BwmhClirbincEA41JCnl4mSnCgbNlfYVO4ljujy90TzS4b
         mgpbro+tKIJ1seQb0G0UZOD7/BjD/YuGdeOgA9dzIjTsiOYlVxZxm27ins/QJG9947wo
         2rzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418487; x=1798023287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4mle4/EweUz0Ktb901N18CCWNLS8UTnYtiza9ZzuOI=;
        b=xUTOEHRGHMxTisHzOQrPDb1MfHuXYfS3qTrFPpBL3wTPc7JSwShBakTdcNvMn66/SV
         2Z9zU76utIvkSiHAaEh3MNubKWT0bG62KP9lAEdmboh9RnSHCc/oiBzVZ0aCXMoDmCau
         JmDzBO4+IJTKWG264BJL7s52UN8Nsj1kYyT6kzICM+cxDQ8t9mUThqMeFqjg+HjNvxLP
         j9a5p+Nw+kAjhZz1sO7Cc7SPmcji49pJbiOLZ6Kn++mup55DZveCNQ8mitzDbYenI7zP
         XPpkvIyQiN+K98NtLJRtYYKbwWht9tCYuscCGcpgGNMT68IhhQ8hA4GP9pRAl4lT98p8
         k5qw==
X-Forwarded-Encrypted: i=1; AL+hErEqg5Z8YlAAijg+pAf8F077TvVSmlDDnEIddHdD6vYvt2T5EptnF9mAw7yDmcIvqCVrrnJulIgC53evPKyi@vger.kernel.org
X-Gm-Message-State: AB4q+uF1Gf/UGIqdTkn7J36lRjdXpQ+yVHAoG8TzYGfi9zlq9R46+zXd
	yv0GAyvyShA75cS1R7iaqJD0ziEaIAHbJNmUN4/LttIsbE+5XCUgYsNuH5+5TA+YxaY=
X-Gm-Gg: AZFdTZeAQZnlmpybAhncu9xS2+VUoDBkiIWbgHQ9tRp3JxDoDyFTSLrW/I3m4zuHUKS
	cril7d+TxOXtlqS3RYZDIe5+Mwdas+z7ZB3ujZIC76dVJIgd5YkVpEXObBpOmeW2gf6UgIJCphc
	OPGURyX4Gx2iUHvU4tEHxamje+tqMdHPE5T2RCqlxo2WFxgOoTa3vwwlKmHw9CMKKva3iiLQjOL
	yxNcP2h3PX5l3SHtWlTnQjha3vtFYEd5e9qLTUtM6Ej4V84Vf9ulxM0lbH9U4BgdkQ+a4W8oOYu
	TSb66wiAUvaZDoNKiVllU9IYDXtrLaQrSzau0X/U6Dfs5JaE0OX8LM50agt7OAbMFghoFyTRlQ/
	ylslihVPYPI5qb87XT4vbQlTDqxUdVDEyL8dkcbiSyW2U0MXH+LaqEaXwI+vF38JBUi1q21HRCv
	AapK95eEpfXD1evtzGS1Mqu3DydF37w3/3TKTBQ1mNhtkeyaEPujOEwko9Lb2I3328ML5MIkosU
	xAV3vXILZRbqt1Ze7A3Du7Y2Bz0rha4hfRvpnMkW+SNMGZ8lIKE3hX8V/xBbMXsPzWjpPGDy92N
	W7yYqZS+AcqT9vGY6grulKqzI1ZdHxxXuYFk+AUmOvF9cOribEfADKbAkh7EeJwmIMkX+9p2uuD
	gx3rI/JdfpOmDCMg=
X-Received: by 2002:a05:6a00:3c89:b0:892:e080:4edb with SMTP id d2e1a72fcca58-8f0a3905734mr1672488b3a.60.1797418486929;
        Wed, 16 Dec 2026 02:54:46 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:54:46 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	David Howells <dhowells@redhat.com>
Subject: [PATCH 1/2] src/stat_test: check stx_projid and STATX_ATTR_PROJINHERIT
Date: Wed, 16 Dec 2026 03:52:36 -0700
Message-ID: <20261216105434.1376465-2-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105434.1376465-1-adilger@dilger.ca>
References: <20261216105434.1376465-1-adilger@dilger.ca>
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

Add STATX_PROJID, stx_projid and STATX_ATTR_PROJINHERIT to statx.h,
and let stat_test check them with "stx_projid=<id>" and
"attr=[+-]projinherit".

A project ID of 0 is a valid value, so stx_projid=<id> also fails if
STATX_PROJID is not set in stx_mask.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 src/stat_test.c | 12 ++++++++++++
 src/statx.h     |  6 +++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/src/stat_test.c b/src/stat_test.c
index 95cfdc4f8c..de9ebccca7 100644
--- a/src/stat_test.c
+++ b/src/stat_test.c
@@ -49,6 +49,7 @@ enum fields {
 	stx_mtime_tv_nsec,
 	stx_mtime_tv_sec,
 	stx_nlink,
+	stx_projid,
 	stx_rdev_major,
 	stx_rdev_minor,
 	stx_size,
@@ -84,6 +85,7 @@ static const struct field field_list[nr__fields] = {
 	[stx_mtime_tv_nsec]	= { "stx_mtime.tv_nsec",	STATX_MTIME },
 	[stx_mtime_tv_sec]	= { "stx_mtime.tv_sec",		STATX_MTIME },
 	[stx_nlink]		= { "stx_nlink",		STATX_NLINK },
+	[stx_projid]		= { "stx_projid",		STATX_PROJID },
 	[stx_rdev_major]	= { "stx_rdev_major",		0 },
 	[stx_rdev_minor]	= { "stx_rdev_minor",		0 },
 	[stx_size]		= { "stx_size",			STATX_SIZE },
@@ -113,6 +115,7 @@ static const struct attr_name attr_list[] = {
 	{ "encrypted",	STATX_ATTR_ENCRYPTED },
 	{ "immutable",	STATX_ATTR_IMMUTABLE },
 	{ "nodump",	STATX_ATTR_NODUMP },
+	{ "projinherit", STATX_ATTR_PROJINHERIT },
 };
 
 static int attr_name_cmp(const void *_key, const void *_p)
@@ -155,6 +158,7 @@ void format(void)
 	fprintf(stderr, "\t\tencrypted -- The file is marked as encrypted\n");
 	fprintf(stderr, "\t\timmutable -- The file is marked as immutable\n");
 	fprintf(stderr, "\t\tnodump -- The file is marked as no-dump\n");
+	fprintf(stderr, "\t\tprojinherit -- New files in the dir inherit its project ID\n");
 	fprintf(stderr, "\tcmp_ref -- check that the reference file has identical stats\n");
 	fprintf(stderr, "\tref=<file> -- get reference stats from file\n");
 	fprintf(stderr, "\tstx_<field>=<val> -- statx field value check\n");
@@ -460,6 +464,7 @@ static void cmp_ref(const struct statx *stx, unsigned int mask)
 	cmp("%llu", stx_rdev_minor);
 	cmp("%llu", stx_dev_major);
 	cmp("%llu", stx_dev_minor);
+	cmp("%llu", stx_projid);
 }
 
 /*
@@ -489,6 +494,11 @@ static void check_field(const struct statx *stx, char *arg)
 	if (!field)
 		bad_arg("Field '%s' not supported\n", key);
 
+	/* A project ID of 0 is valid, so it must be marked as returned. */
+	if (field->mask_bit == STATX_PROJID)
+		check(stx->stx_mask & STATX_PROJID,
+		      "%s not returned in stx_mask 0x%x\n", key, stx->stx_mask);
+
 	/* Read the stat information specified by the key. */
 	switch ((enum fields)(field - field_list)) {
 	case stx_mask:		uval = stx->stx_mask;		break;
@@ -506,6 +516,7 @@ static void check_field(const struct statx *stx, char *arg)
 	case stx_rdev_minor:	uval = stx->stx_rdev_minor;	break;
 	case stx_dev_major:	uval = stx->stx_dev_major;	break;
 	case stx_dev_minor:	uval = stx->stx_dev_minor;	break;
+	case stx_projid:	uval = stx->stx_projid;		break;
 
 	case stx_atime_tv_sec:	sval = stx->stx_atime.tv_sec;	break;
 	case stx_atime_tv_nsec:	sval = stx->stx_atime.tv_nsec;	break;
@@ -562,6 +573,7 @@ static void check_field(const struct statx *stx, char *arg)
 	case stx_rdev_minor:
 	case stx_dev_major:
 	case stx_dev_minor:
+	case stx_projid:
 		ucheck = strtoull(val, &p, 0);
 		if (*p)
 			bad_arg("Field '%s' requires unsigned integer\n", key);
diff --git a/src/statx.h b/src/statx.h
index 0a27bf030b..41b2197568 100644
--- a/src/statx.h
+++ b/src/statx.h
@@ -181,7 +181,9 @@ struct statx {
 
 	/* Optimised max atomic write unit in bytes */
 	__u32	stx_atomic_write_unit_max_opt;
-	__u32	__spare2[1];
+
+	/* Project ID, used for project quota */
+	__u32	stx_projid;
 
 	/* 0xc0 */
 	__u64	__spare3[8];	/* Spare space for future expansion */
@@ -216,6 +218,7 @@ struct statx {
 #define STATX_SUBVOL		0x00008000U	/* Want/got stx_subvol */
 #define STATX_WRITE_ATOMIC	0x00010000U	/* Want/got atomic_write_* fields */
 #define STATX_DIO_READ_ALIGN	0x00020000U	/* Want/got dio read alignment info */
+#define STATX_PROJID		0x00040000U	/* Want/got stx_projid */
 
 #define STATX__RESERVED		0x80000000U	/* Reserved for future struct statx expansion */
 
@@ -252,6 +255,7 @@ struct statx {
 #define STATX_ATTR_VERITY		0x00100000 /* [I] Verity protected file */
 #define STATX_ATTR_DAX			0x00200000 /* File is currently in DAX state */
 #define STATX_ATTR_WRITE_ATOMIC		0x00400000 /* File supports atomic write operations */
+#define STATX_ATTR_PROJINHERIT		0x20000000 /* [I] Dir: new files inherit project ID */
 
 static inline
 int xfstests_statx(int dfd, const char *filename, unsigned flags,
-- 
2.43.0

