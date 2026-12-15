Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294773;
	b=WuV051TFq8Nlh5DKM7B1DBUBZCJ+b7yNURpa16+j5d+AMm9jHs9h/xG5bJ6vee4ye8x5
	 vN6Rwn9kD7qkZti4orV74vzLpyILtA+qAmShXMZLce/q3sU1wlxdnBHWjgXiqRRm2XtpJ
	 XzRhj62PJtuauYZoIPK6m/J5Gl/3IrwNu1yCQj1LYkM6cH0HH5iBu5FFFSju65i806orM
	 KHJNR4rLAQT9osOK3QZgbMvuBNtglFOFg63sem8+GV+2Xx6v7Yz1C/aj9JQPYZXUfFnnJ
	 kUP6s1te549PHIJhHl+SOJtDAqDvuk5pxdVhoL0inw6KIgbixFUgYLlqOtvi4NVutzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BFAY487cdotb+pVadB0z2s3qkIXX3rXYfnAzppjPn6k=;
	b=grGLqPhAOJhQpmI0DfKtAWZqyCVwwzTcymh7cxgRCtIZ5BX+EZN3JT24JRX/r7/VJdzh
	 QzSl2F8eM2m8zO78qW0kOhnMneIT+pGVtwjRQ4dB1KxI11P4HwQqKaKXG8hpmvzAJkTJW
	 Yr4t82oZLsC9b83fcNd5PBQ4LtzPfKrUcGeXmiw0fIz699hDVRA1uaG/o+JY/vKcbX3LH
	 MetCd6YxzqhIaOvhM3e0b2C5WqefHF0PY135Xoc0CsJSKrw8Xowdbxj2pYaVvA9DVf88u
	 V1+SkZojCoym4EKGHmohfmayhvcxwW7XIXKw/RzyYgNA61EpxGc9DtDfmC0XIh6z6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4xZ+0fe;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640E8606A321
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 00:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640E8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4xZ+0fe
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-389abda70cbso233084eec.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 16:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797294772; x=1797899572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BFAY487cdotb+pVadB0z2s3qkIXX3rXYfnAzppjPn6k=;
        b=z4xZ+0fe6vZ1bQsE9eS4SUD+AYOGSSfzU8vlmNRqYZNjTP61Pj74eb65rjIySK+3+/
         /Luiefk8pobanYoldsovteMEIsACoPr36wzFUvKb4f9UuBEOqiFmss9X7157+JVMsvUX
         zyc/EiQE4ETvhegUnkyzRwjCdm3eScvPsRqpPCYC2zVs1ANeRFVzJgXA4JQIEFhNjcbW
         TTdE1HPJhZO1DDjR30z9qL8flcNUQ8Pj+uXRMWJgVhgFSEb70t/Im5OyfQI2lMWa7VjB
         rqcLUdDbNevzO2eR/OAgdrrlfOQ27qACMvH8I5WMJx5GlK7vbQFZSP4/4rV1hvOrmFMI
         N3cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797294772; x=1797899572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BFAY487cdotb+pVadB0z2s3qkIXX3rXYfnAzppjPn6k=;
        b=IK4bjrKZUxVMC9clJ2SD4Gdd8AZjyVUSf+PmyWmFs21fy5gLpNw7C3UvUT1p5hbaQ9
         7+FVSvn9pwQyT4lhgHdyurW/o7YNAavq++D46lPQJj8seJSaVLovEhU0rdyRVAGkLFIo
         xGZvCsG2b77qywdGobWPvmPVpApEgLKr2JjnBAmG85XBakZJmPqOln/0jCzTI8yOo9P1
         0bKXDoy/Fy0Ui1DZ7uMkLNYvoor2Kl2YF/DuqQRYHcRNULwkOgu+yy4VGRlVNfNXOfk1
         5oZhPY2+4kQEoPqgfSqnMtC5Cn4XYnoN7IbGt3t9rMB5K18WR5LTWes/N+aqbg8IVx1f
         pbtA==
X-Forwarded-Encrypted: i=1; AL+hErEhBgQGFj4ZYlwVKR3MCruRsRDh7Dszv5mOumckGh9VOgYQsQoUY4XSDTHcTanM4ZQZBvZypmMi9+TGBWXS@vger.kernel.org
X-Gm-Message-State: AB4q+uESXnN462Zqovn1AQlkMgWDrcHSRb5Zbn2DJT4zcqm1yayRX7sa
	IMSnpgS7qY1/fSYZl6pjZpzhzBnTPnu4HgGRzjWA31AXbJWnAjmbawM/
X-Gm-Gg: AZFdTZeFT/dK2/KOOgJnb63c410KeGJcBFfnIIv5sSeEdc/Kv3cSX+eLR0pbQEb0pZf
	zOFvxXUgt8vdhUpOaCC+fS7IMr+G4+oYhGMsn/YeL0BHKd7zlisim25aCvH8rSwj16HfxaLylvf
	3KdFH7xAiEIH8758PmxQzijA0kn+/17aq1wS6nDW2+MnQ+q9Q0h14VtU51wQf38BJZYYiqNX39w
	mCkPDZOkjuYZ2VwMTDLwWNS3ccqkLXezyKvvcrNOHM0U7tE5wbwamWTDt4c+Y6VSXBGG2BIjJCt
	Cg7dRbxUZ88HFDOOG8Xmk8T/FHHzy42WQNkdvhze0/Bv4zZ9hl4YM+P6w0imdi/NuprUxxDgNWM
	Rjmzl/P5hRVeioviKGSHFCps5yhTLtVe6icWjSo971+GYn7NAIvjvOvzK/e1xlcD3ljPd5ZApZ7
	BcMjTn3gfKKrDu12TN4QdoTYuyX0uCU3MUEApzB/uUhXkr0dP6m5TsHZGGUmDBJR/cx89hKxp/M
	tMFKsJ7d7zm/OxYmdqxOpEK7ogarGIwVQHaWKvOM6okjSmoBBfQpPgWaEccCTswAP8vE4harDnu
	PTYnGRPhGdqAdRbU9+nVI13gb6J4nAWdjmDd2bLlnAPr3N26SDmwWcnPDvzIepC61WOuoP+cbxR
	pA6+b2XWHcMHAHbm0DklipZNJdXXODl4DUUjZrg==
X-Received: by 2002:a05:7300:5388:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-38a40b4216emr492754eec.28.1797294771964;
        Mon, 14 Dec 2026 16:32:51 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a025f0sm572379eec.15.2026.12.14.16.32.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 16:32:51 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] ntfs: discard the clusters of deleted files and punched holes
Date: Mon, 14 Dec 2026 16:32:42 -0800
Message-Id: <20261215003242.89205-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

With the mount option discard, only a truncate discards the clusters it
frees, in __ntfs_cluster_free().  The clusters of a deleted file, of a
punched hole and of a collapsed range are freed through
ntfs_cluster_free_from_rl(), which never discards, although the
documentation promises a discard "for clusters freed on file
deletion/truncation":

  # mount -t ntfs -o discard /dev/vda /mnt
  # dd if=/dev/urandom of=/mnt/f bs=1M count=8 status=none
  # sync; rm /mnt/f; sync
  # awk '{ print $12, $14 }' /sys/block/vda/stat
  0 0

Discard each run in ntfs_cluster_free_from_rl_nolock() once its bits
are cleared.  Its callers hold lcnbmp_lock, so the clusters cannot be
allocated again before the discard is done.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (b327e561ac1e). Tested in QEMU (arm64, virtio-blk with
discard) on a volume made by mkntfs, mounted with discard. Before:
rm, fallocate -p and fallocate -c send no discard. After: rm of an
8 MiB file sends 1 request for 16384 sectors, a punched 4 MiB hole
8192 sectors, a collapsed 1 MiB range 2048 sectors, rm of a file with
40 runs 40 requests; the rest of a punched or collapsed file reads
back unchanged after a remount. Without the option nothing is sent.
A file of 1500 runs deleted while another process writes and fsyncs
1200 files into the freed clusters: all 1200 read back as written.
Four writers and fstrim for 40 seconds, and all of the above on a
kernel with KASAN and lockdep: no report, no hang.
Independent of "ntfs: discard freed clusters before releasing
lcnbmp_lock" (sent 2026-12-13): the two apply in any order.
Found and written with the help of an AI coding assistant.

 fs/ntfs/lcnalloc.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..d1e8a3569f7a 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -19,6 +19,18 @@
 #include "bitmap.h"
 #include "ntfs.h"
 
+static void ntfs_discard_clusters(struct ntfs_volume *vol, s64 lcn, s64 count)
+{
+	u32 gran = bdev_discard_granularity(vol->sb->s_bdev);
+	sector_t start = ALIGN(NTFS_CLU_TO_B(vol, lcn), gran) >> SECTOR_SHIFT;
+	sector_t end = ALIGN_DOWN(NTFS_CLU_TO_B(vol, lcn + count), gran) >>
+		       SECTOR_SHIFT;
+
+	if (start < end)
+		blkdev_issue_discard(vol->sb->s_bdev, start, end - start,
+				     GFP_NOFS);
+}
+
 /*
  * ntfs_cluster_free_from_rl_nolock - free clusters from runlist
  * @vol:	mounted ntfs volume on which to free the clusters
@@ -57,6 +69,8 @@ int ntfs_cluster_free_from_rl_nolock(struct ntfs_volume *vol,
 			nr_freed += rl->length;
 		else if (!ret || ret == -ENOMEM)
 			ret = err;
+		if (!err && NVolDiscard(vol))
+			ntfs_discard_clusters(vol, rl->lcn, rl->length);
 	}
 	ntfs_inc_free_clusters(vol, nr_freed);
 	ntfs_debug("Done.");

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.39.3 (Apple Git-146)

