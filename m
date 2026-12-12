Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101576;
	b=jivNObrRpFJnFW6fkOQRHN5iG/J+AB0fuaOblcBuRF6xjFOe3IVXNAoI653+fYPTWPFn
	 AsRnyB2ojHP/K+GdklyUVAg+wXTdtQQ3S2RVir5uy0doLjSztMHX00BfMQYWccHHBl5ZR
	 D3WhSU/usXi8GKwKXYryArbRGnO09BN62w/hixomJpzeGT5O/jVUYlivekvMKqQELdV1f
	 8Fw4Ixq8AiW4vLeQdI0U0phX4vSFxY/sGYLLSNtzVS1az7sK4r/GejCJ48+U3UTXY3dNx
	 GGrazh+DiCgYZYFsfbpa/t8g5wJn7e3Jf13mjck98Sk8TGK2flcQz2V7dRD52CkdGwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bH6ZdWfOcPipozzrAnbHaIqjK+u28dgwmpwU9U5jtRY=;
	b=ZG8kaTUgU1wFm7HKO0nOAG4ds7zwGqVwFF2rfgLIwfFO9//zKquLOtH3JoUs+0LtpPX/
	 mIB6s3/S1Cv/nutRLxUnk3XNpJvumsfmOqgFqp7fNg9oxfCVI82ux0PW057r42nVgNj5q
	 tP9/JkN0gD/4MV78EQBlhwOT98R+YTgeVe+W9KioN8IUrWxwZiQgpcmMbcIefyes/sr/F
	 HMmVWKzyVDe3ydIjazmcLjCIorKSAPEfkNzkzZc/hAwLUX9Clev357QXPfLxpZIHhM/th
	 B6rxU3uGCzdJPIdze9qWJcLgm3fuokJeTK1D18Coxh4kTO8hmxjavpSbaR05rQSktQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfK8nPu5;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0023606A31D
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 18:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0023606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KfK8nPu5
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso17227555e9.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 10:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797101574; x=1797706374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bH6ZdWfOcPipozzrAnbHaIqjK+u28dgwmpwU9U5jtRY=;
        b=KfK8nPu5enTYrb3AOrZCUUyy8i8CS5Ol8E5hgniMMpe36tFwR6mpyM+kqkVbqD1moZ
         eKe5mmJzUEgyKw+hix/6wtctWz8ty3jlrbXlVvVei+3Y2EEDh0gQkQiORiaWcaPjsP74
         Az2rL8ycy7DS9xtRHqHU/FivuMmAt2BUv19oEVJs8jwX342/KBRdn5pLPuHz9yR+/XtZ
         fbrT9a5t0T0TOOvC1zqtEi8CFmD/KNcC1OUS1sTXmJIKaaSiGepTlIlx4vDM/y3a+0XG
         0KPHxAcllQuyKP63UMh/xNQWVaRgX04mPUSiiJQGbDVPoYAUCsNK4IcCeLoNVdQOWnxd
         5roQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797101574; x=1797706374;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bH6ZdWfOcPipozzrAnbHaIqjK+u28dgwmpwU9U5jtRY=;
        b=I/RcQPANuPJ6PubvT5HVuj/jbnGJbDeSJTzN5mGfuwlUudMhnaATLy5wIGBWknm5SO
         +SYhXwQOOkRo6vzg4GTThcWol/dj6tNOd13V5SsVwYze6iIfqidYasoe4CemWwKLgx6O
         +9JL7DpYplHSVy6FBU7vSETKviry1Qlt80YB5iySo/1lC2trofSLYxhN0nsFjVX9WNN3
         dh9//MzlaMXe5H8KmUFLOplGFNtCm2MynqB095ccRJEs+W8ctWPoSEy7T6uvLWdZfEVo
         gDhPw7dFdVbMnXrVsXXjPNA1GzeWEZWxTTd1scNdL9bY+4sdOeOpTvP20/badVChfvDs
         cysA==
X-Forwarded-Encrypted: i=1; AL+hErEzZhM3hRP/8HshQ+UU6jRhWgz09S2X1OjkUChLhe3cMRARv+p0srmHFdMeoWlznzusUB9x97t+dktJ4V4L@vger.kernel.org
X-Gm-Message-State: APuU4Z97UOEixcvoMQOBwCG4xq9q8ksRCO1zitaSqCfeHAOU/oB6Y8KM
	59z2ZjPw6IGaHmwSFh+SP6Eq/WuPoDJ0EciyV+ZR5Ar22xivL0VstQiKOoUV57sevAm/1YjQ
X-Gm-Gg: AZFdTZeVfynqoLWl+b6R5+mVpyjo6VY5ydb5QUOEelFVqaeid5erdathsIc7aEk+Zn3
	1KxlHbw0Rt0578IpMGyGVyVAxTn0Jg4H9zv13m9N5osLwQ8l1r/5b+lvA9YqdUy/EBlRLhggf9z
	639nCTAKfza94s8+NkrN2GrLqLtZ8Ojj+kZ1nAg8VZbcOUP4hQGA+4XDOzLKd8si8rsGm7F4g/Z
	gvpApYFX+NvlsOdk0j+TBZs/ivMkytLI3ClhqIqIlkqD8z32MiIBbN1U4StV5Oi/BWGwTjMFOWD
	Pi8w82CBYT85R6s885Yi99D8vdKU7roGh7j0pzJRTrF0/jPw7aSjw6v/hIEXuv2PRDcQdzLlTFm
	+eiyC4i+FFR0KkNoaZrudEmKfXcWsF7HXVLdJdZAxM7Fp3a2IqZWzzLUdinC2Y2kyTMjuf9Zphc
	fa+DDfmuOwDJnuInWgbyzmQpqFfM+hm69tEsi0daJSePcTaBekl32EhXtcg/7h6WON5Q2Fj4byP
	rvpOBJsRRUQyqT8oXHg0TysYhrZaN97ojuVk5K9fOfOB/MUHi0+sAzuRmX3t29NLA02zSSxfdtq
	MjDo3CgoLAPrBCNSt7weThxxMWC8pa0rg/UyPUZYmcHbQxI=
X-Received: by 2002:a05:600c:c109:b0:4bc:38f2:7027 with SMTP id 5b1f17b1804b1-4bc38f27160mr14111175e9.24.1797101574213;
        Sat, 12 Dec 2026 10:52:54 -0800 (PST)
Received: from i-use-arch-btw ([195.131.251.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469adasm149615205e9.4.2026.12.12.10.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:52:53 -0800 (PST)
From: Svechnikov Stanislav <svechnikovstanislav8@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng@xiaomi.com>
Subject: [PATCH v2] fs/ntfs3: accept $BadClus:$Bad one cluster past volume end
Date: Sat, 12 Dec 2026 21:52:43 +0300
Message-ID: <20261212185243.114317-1-svechnikovstanislav8@gmail.com>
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

Windows may create a volume whose size in sectors is not a multiple of
the cluster size.  In that case the size of the $BadClus:$Bad stream is
taken from the sector count and its allocation is rounded up to a cluster
boundary, so the stream legitimately ends one cluster past the last
cluster of the volume.

For example, a volume with 512-byte sectors and 4096-byte clusters can
report 500101401 sectors, that is 62512675 full clusters plus one
leftover sector.  Windows sizes $BadClus:$Bad as usual:

    Data size:        256,051,917,312  (500101401 sectors)
    Allocated size:   256,051,920,896  (62512676 clusters)

Such a volume is valid and both Windows and ntfs-3g mount it without
complaints.  Two strict checks reject this stream:

    commit c4a8ba334262 ("fs/ntfs3: Add rough attr alloc_size check")
    commit 20fd9f64c005 ("fs/ntfs3: reject out-of-range evcn in
                         mi_enum_attr()")

so mounting fails with:

    ntfs3(nvme0n1p1): ino=8, mi_enum_attr
    ntfs3(nvme0n1p1): Mark volume as dirty due to NTFS errors
    ntfs3(nvme0n1p1): Failed to load $BadClus (-22).

chkdsk, including "chkdsk /f /b", does not change the stream: for
Windows the volume is not corrupt.

Allow the one-cluster overshoot for the $BadClus:$Bad stream only.  All
other attributes keep the strict volume boundary checks.  The stream is
sparse and its initialized size is zero, so no cluster outside the volume
is ever read or written.

Tested on a 256 GB volume with 500101401 sectors and 4 KiB clusters: the
volume mounts, reads and writes work, umount/mount works, and dmesg is
clean.

Fixes: c4a8ba334262 ("fs/ntfs3: Add rough attr alloc_size check")
Fixes: 20fd9f64c005 ("fs/ntfs3: reject out-of-range evcn in mi_enum_attr()")
Reported-by: Jonathan Pitre <jakeld@gmail.com>
Closes: https://lore.kernel.org/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U_L6T7V5Y+FNNHaGUNQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Svechnikov Stanislav <svechnikovstanislav8@gmail.com>
Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v2:
- keep the original bitmap-based limit for all attributes other than
  $BadClus:$Bad, relax it only for that stream
- add Reported-by/Closes and Tested-by from Zhan Xusheng
- add testing details
- use thousands separators in the byte counts in the commit message
- note on tooling: the analysis and drafting of this patch were
  assisted by AI tools (OpenCode with DeepSeek V4.1 Flash, and Claude).
  I reviewed the change and tested it on real hardware.

v1: https://lore.kernel.org/ntfs3/20261210195757.9654-1-svechnikovstanislav8@gmail.com/
---
 fs/ntfs3/record.c | 37 ++++++++++++++++++++++++++++++++++---
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index d7785f9e8..ee4c073c9 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -189,6 +189,22 @@ int mi_read(struct mft_inode *mi, bool is_mft)
 	return err;
 }
 
+/*
+ * Windows may create a volume whose size in sectors is not a multiple of
+ * the cluster size.  The size of the $BadClus:$Bad stream is then taken
+ * from the sector count and rounded up to a cluster boundary, so the
+ * stream ends one cluster past the volume.  Windows and ntfs-3g accept
+ * such volumes, so tolerate that single-cluster overshoot for this stream.
+ */
+static bool is_badclus_data(const struct mft_inode *mi,
+			    const struct ATTRIB *attr)
+{
+	return mi->rno == MFT_REC_BADCLUST &&
+	       le32_to_cpu(attr->type) == ATTR_DATA &&
+	       attr->name_len == ARRAY_SIZE(BAD_NAME) &&
+	       !memcmp(attr_name(attr), BAD_NAME, sizeof(BAD_NAME));
+}
+
 /*
  * mi_enum_attr - start/continue attributes enumeration in record.
  *
@@ -202,7 +218,7 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 	u32 used = le32_to_cpu(rec->used);
 	u32 t32, off, asize, prev_type;
 	u16 t16;
-	u64 svcn, evcn, data_size, alloc_size, tot_size;
+	u64 svcn, evcn, data_size, alloc_size, tot_size, max_size, max_clst;
 
 	if (!attr) {
 		u32 total = le32_to_cpu(rec->total);
@@ -310,6 +326,21 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 	if (t32 && le16_to_cpu(attr->name_off) + t32 > t16)
 		goto out;
 
+	/*
+	 * The volume size is normally the upper bound for an attribute, and
+	 * sbi->used.bitmap.nbits is the number of clusters in the volume.
+	 * $BadClus:$Bad is the exception: its size is derived from the sector
+	 * count and rounded up to a cluster boundary, so allow it to end one
+	 * cluster past the volume.
+	 */
+	max_size = mi->sbi->volume.size;
+	max_clst = mi->sbi->used.bitmap.nbits;
+
+	if (is_badclus_data(mi, attr)) {
+		max_size = ALIGN(max_size, mi->sbi->cluster_size);
+		max_clst = max_size >> mi->sbi->cluster_bits;
+	}
+
 	/*
 	 * Check start/end vcn.  svcn == 0 with evcn == -1 (U64_MAX) is the
 	 * sentinel for an empty non-resident attribute (no allocated
@@ -338,7 +369,7 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 #endif
 	} else {
 		/* Check out of volume for normal attribute. */
-		if (evcn != U64_MAX && evcn >= mi->sbi->used.bitmap.nbits)
+		if (evcn != U64_MAX && evcn >= max_clst)
 			goto out;
 	}
 
@@ -370,7 +401,7 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 		if (attr->nres.c_unit)
 			goto out;
 
-		if (alloc_size > mi->sbi->volume.size)
+		if (alloc_size > max_size)
 			goto out;
 	}
 
-- 
2.56.1

