Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193187;
	b=tm9FsfYjwlFeQi0fb/NLho9Wwoc2KgGj4y9Z5yeAgNf3AZfMaTbZa8zO/mJw5Nd+oRll
	 7EYwsIj3dqH9j4yCIWuK+V/zwyU3p90P+nPOnR071HRGMe1mN+K40CTR7XZfZ9cWzh48D
	 prSLNzmHaoHrxgBTa+NYhNMsfoeLk1kAwdeUHCTo//BcBi/uNk+1RrISwt4wlLAzqh0Km
	 HFrlfP3+JyCwq6XqaHCLHOkhfwUUvliLwIs2YgBq3C/lbQAEClgbfSt22r0ypDvI9FiFd
	 Imp683AQRgcfQOzPOTQNqRZUC4vKxNqriG0Q4RRyawYcrGIwGcFMhIxmQTjBaW3O0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
	b=pjJcuGW7ZcRElhbALIFDgQRJOuxgrbNpjPtFJaIRUTZ/+4QuE4LBJ1OCc/W08ckhMdq6
	 nsqCZ5nZoJNqJsSdUBVvA+Tq600qamPjEdEqjiiTrqLR1/mYPw+kn3dZnoCNlWkeZwXb0
	 adase0THUH6VojVIZMWwe/zyjq9u2/I1Mf3x4DLUesegowJAT/smuLdOP0FyN8Y8LcGTc
	 Kh+eXK4MuYR55jsJ9aZ7hXnZwSPb5UFFERXRICo5v2h3vy2OI4KnoNwlBTfx2k2HgZG6W
	 sZ64f+1N0mPtSsnwJ9K08pyTDmQEsloq8ZJmZMnRi5jAlGpG58cp/bZJ0DUj7bsaywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XshmSSCo;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E42606A329
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 20:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E42606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XshmSSCo
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f2f2edb19so228888885a.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 12:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797193186; x=1797797986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
        b=XshmSSCokmy2//4U+pTyrKypwEQwBqiAbRJebvnodnN+XKm2sDM7Yajr4Ge56lnaZf
         zHgGx7Wb/kOFHNczllcWYGj7+sQtSuDgIJ1BmYESmRdHDlyXuv5TBNuJSQZ66m4ronIi
         V324Wdo5fWRLe0drOxdvhwa9DVoX4c7munqOw7D7aAFBR34n7dUwrF6BcJIdQg6voZnJ
         fPy+eN2NjkEv67rEExNVuVi7gUxKaPCi1y7v5B1yjQXXPD3ezMObxBXOhrXvcIIFJesG
         HRS1EPSg823Yvj+7bhUKUEBZhOSPLOwDl6NWQqk4/Yxs9HwgHhhZ27hFHlTDh+QA8VTk
         RSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797193186; x=1797797986;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
        b=MwJJk3BVTWECsXOmzXM/32qZaKdoaRjXsRztrFMmRkRPGTzrqQCgP2bvfppnuAyVfW
         27eYbqXqnPRa/FbnPELKo+3BELRUsBFcm5oBw7lItcOTKLNRRLpKHA106qP5mMZ6DctT
         GdNtO24IM8xxod1bCQDcGfBxz8zWEzctfDCxdJpJvgfwmosMOvctN8cuKQHodk2UxWKZ
         E5yKoL6GehAdJ+OOu+wy4RRVESTNfEJJQKUVlDA3FCpm2f6sifmPvAj7BzNP+ZLw7y3n
         AlsWPilfaqjZoBRdcH7bWjXqWUm0cTFv4ikOwFxnkhtyGS53Q5mgdE3MfH48dCarNJxL
         Y/GQ==
X-Forwarded-Encrypted: i=1; AL+hErGD36xaEUE//I2uRDfoXdeFq+SCidqyDWeY3VncbWws5P2Uh5ODPPgAYU5YrefECytuZSzLcaAtMSi4jQgi@vger.kernel.org
X-Gm-Message-State: APuU4Z+6rpJOC6kHLdhksq1E24TE8B+A3QritI0bkSm1G6b81P5VSZWK
	3mi5vB/I61xZVYH9qN7t9ZwuvceVw8axQqknOQX+2lcxvcyEAQYWjaEU
X-Gm-Gg: AZFdTZctz/LPwaDK7A1dqQa5M3nkOzUBwy1lgO0GsmXjYR/8GCIWrhPfMZnMqU2unMT
	j2R/VS133ex+gEs4pAcz+JK7TuHGx+4gmqVyK+pk3cCjBzNC307HCeDgJWbJzlqDC0x81GIiV9m
	D4Ab1W97UhntoyxJc1yH0gCgNrydAzgLEKWUTxY5QRt28Yt9It2Q3y74VDZAaOuENi5tOgvBneD
	iphvEV4ta/+Px3q4YKRfNCrYDUwgoZkETSmv6Ovl3HYDnIvyyMPb8gDo+PU+t/+RxK51qHH2cBF
	17WmcZcbVaw/JmKMWhU36hDgu6iPoyDKKbuVkuEsnxhqk7z4vxbLAV+UHqeWalXnTR4vawuHW22
	myIRvzZAklGPAWqEjXGC6fVEQHNilcxYycPiZ3/230zLw7NkvJWM94S28YIbxUfw4WcS88T+WF+
	6cj9nqrBP0PsM9Kf13Z/ts5zJhbURYbhho6wBepSS/L9G4IStA2x24Wv8m2YvMXhgMHAbILgo5S
	vzVG6HeLk8im/bHB4PeM74nmwGa20UL2WWtdtAmzJZT7yGDAr7jgzF6E7hYhwPFUNtD94NiyxUr
	evfzSOL3mcNAu2RUMpI0aDlNEMhyCHKDdvyuf4FHsiwWD1Au1zK583R3Vt27q9eKmtQUvmISev8
	DdcqqSiNLjtfOg3PO7Yl5hR0IGc+v8TQ7X2ZjHUIGS5JYHLMF0Ajv0GDqkp6hzyOdCLuu20kV
X-Received: by 2002:a05:620a:701b:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94afdefb038mr857463585a.51.1797193186295;
        Sun, 13 Dec 2026 12:19:46 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27325ebbsm224996685a.16.2026.12.13.12.19.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 12:19:45 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	Ernest Borowski <ernest.borowski.git@proton.me>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: discard freed clusters before releasing lcnbmp_lock
Date: Sun, 13 Dec 2026 12:19:40 -0800
Message-Id: <20261213201940.32534-1-evanfengff@gmail.com>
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

On a volume mounted with the discard option, __ntfs_cluster_free()
clears the bits of the freed clusters in the cluster bitmap, releases
lcnbmp_lock and only then discards the clusters.  In between,
ntfs_cluster_alloc() can give the same clusters to another file.  When
the data of that file reaches the disk before the discard does, the
discard destroys it.

Discard the clusters before releasing lcnbmp_lock, so that they cannot
be allocated again until the discard is done.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (b327e561ac1e). Tested in QEMU (arm64, virtio-blk with
discard). One process truncates a file of 1500 one-cluster runs on a
full volume while another one writes and fsyncs 1200 one-cluster files.
Without the patch 64 to 70 of them read back as zeros after an unmount
and a mount (three rounds); with it, none. The same 1500 discard
requests are sent. Four writers and fstrim for 40 seconds, and both
tests on a kernel with KASAN and lockdep: no report, no hang.
The first hunk is next to a line that "[PATCH v9 18/18] ntfs: check and
reserve free clusters in one step" changes; the two patches do not
depend on each other.
Found and written with the help of an AI coding assistant.

 fs/ntfs/lcnalloc.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..149faf08ab0e 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -1007,10 +1007,6 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 		total_freed += to_free;
 	}
 	ntfs_inc_free_clusters(vol, real_freed);
-	if (likely(!is_rollback)) {
-		up_write(&vol->lcnbmp_lock);
-		memalloc_nofs_restore(memalloc_flags);
-	}
 
 	WARN_ON(count > 0);
 
@@ -1019,8 +1015,11 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 		u32 gran = bdev_discard_granularity(vol->sb->s_bdev);
 
 		rl = ntfs_attr_find_vcn_nolock(ni, start_vcn, ctx);
-		if (IS_ERR(rl))
+		if (IS_ERR(rl)) {
+			up_write(&vol->lcnbmp_lock);
+			memalloc_nofs_restore(memalloc_flags);
 			return real_freed;
+		}
 		rl_off = start_vcn - rl->vcn;
 		while (rl->length && total_discarded < total_freed) {
 			s64 to_discard = rl->length - rl_off;
@@ -1050,6 +1049,10 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 			rl_off = 0;
 		}
 	}
+	if (likely(!is_rollback)) {
+		up_write(&vol->lcnbmp_lock);
+		memalloc_nofs_restore(memalloc_flags);
+	}
 
 	/* We are done.  Return the number of actually freed clusters. */
 	ntfs_debug("Done.");

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.39.3 (Apple Git-146)

