Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589456;
	b=yGS+p2vmyEyaUFAtZQGu9I64CGoHPw6JcebqjIzD4ZDI8T4YZDv4+6LHZPUIGxVKAh5H
	 5LsfwXLNTRD9As3cn3hB2dtEzZeRmbZYmEbXWgoyRPnNqKwcWloTKzhnaN3lvpespNkUi
	 9278CZwWxtxScHItMUe+i2kaimHjCpLam3BZ50l4FFg3QacasaB7hIe85kL9uf/qAtKcK
	 Uq1LBLEMvM5v+he/JM0Lv6rBcd+R+++pzYSJarEcwV0W8Q0SBfIZSNgXWIdaJ5hyvW7fJ
	 ILKgfJ6eWuj11b+OawRsJoUcaZRdFHFpFcgzOnOzuM5Lf7I/qkVhhgRkqT8BLdp1xDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ar1KBIT1pjsIyGaL3NOr2lbhPIsGiKDyiCcQ3w/hlQs=;
	b=zT8BMsbop1/y7wXv9SChkZ+RsCZG8dTN5raFe5XWykzoB4eO0GqE1M3s+g/s3vPBPFVN
	 SxCg2tm+QAJ8D3QI/+j9pJFfMbV6admzLRdlq+QJwVhrO4KgLlDMWSCylIDW83L5sQjQu
	 pA04naMniqIT8Kq4YDt59Ly2BMy4v5QeXvD3zexYu7XF4lqupSiByI3EXsjfNB0DxKeBk
	 InYDyAEy2e3Dg0XHwNC5CkcdbxEd2pF14fgawZowOnHzTiT6JeYxvOwWHmdP9QekkXstJ
	 mR2Xc2ON9pr0RDG20yuD3Y83FvzNeJ7ujAGOlhfoaQCv1jPpA36MA+qUeO7DGW7TOSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Edso3SOG;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EA7606A332
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EA7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Edso3SOG
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso264879a91.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797589455; x=1798194255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ar1KBIT1pjsIyGaL3NOr2lbhPIsGiKDyiCcQ3w/hlQs=;
        b=Edso3SOGbOhVBubsVnyDT7UG7jd7gi0dE8YPlWOT2Wmd3hIMsKx0TGS1Mt4ZX77VTk
         3Vd7d6Ivsqp1+6Z1UUrkaibVTQZRTzx0N7lsbQYB6hsELmpg7NjXuFj8wJ60tsqPiRPw
         s5AOZ9KsU4Cpe/PdN4vLv6J0kXsnxi/AmZZKefZw9q4xgqDo2z7LXC2iYVPn8iMR9OaQ
         DdPXljR1+BuUTZ4OrFAsWPsO0RoXpnfPO0r2KnYd4r5oK8VRbFdfN647JHn3AflfHt//
         P0qqQa2fvVGAosn2mE4SXIL1GBXtD5FubRjBDXVu0iavyS0L/ij2eL/80FiXiOtjzr7f
         cI4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589455; x=1798194255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ar1KBIT1pjsIyGaL3NOr2lbhPIsGiKDyiCcQ3w/hlQs=;
        b=XKiJ8tuzI+rFzX5Cc9k+9d1PKCYI9vhb4H9xXuF2FK5rLh4ZkWdgrpR1HsL5A6sgyy
         gvmU3DyDIV7YQAaFJ/fwHS0i1F2+5iq2sN/Izch4jE7eL/QjeNGt2a0Y0kD5zxhmVMyl
         2I4e5Fbtsrp2uvNbgRn0sSpBByopsV2rGGbtGF4KyDILHu/p16NzwVyYBaamx5I4iWkM
         3UpzbYzW4vipz8Lgixz+pMcuv0UjQ2UCQrocmqUcZVNNWfuTLnAq1RwCO8PMuPA/khYB
         Ig36kPF8+ymiNj0yaYP+Fbo/NY5P9g5OW8CIVUtFwXmvG73opA1CJkel1kkR0QZnaAfV
         bUlw==
X-Forwarded-Encrypted: i=1; AL+hErEjucbfOlVommKrtsxfjmjpuMpaOSx1uJHU63LCbJvzdNAmPQ3fUKitVv/ZcIyT9UqZK0u0yB5McylCez8/@vger.kernel.org
X-Gm-Message-State: AB4q+uFvkujW1RoHzREdUbKsmR5c9goZQv8UBO57dEcKLFFayFrBk34A
	G1m5TvA4MnR4Mu/5+G2H4vsy2DHtq6PRpHP3OVidi2YCwO9iUlTL42sNfUQJBnLPInQ=
X-Gm-Gg: AZFdTZceiIxWnaDv2YDSpYYnLy4F+dRMn1lOK01Acv0U0h2pxaVVfq0bkxjiW72KTMi
	qdIjqDi5OPI4JB5bcFup8KgOBjWHIQhBm0HVbZUu8B73zwO9wGGjsFPnZqOplyY2RH/FZTo7IQ6
	rJyCvybFPkVOLWhfrKLfFEoOr4yMLpKwug/eyr2LGZbOZyQRmsguhnLB+zRdEUzu0uE4JqFf8ag
	oj2NcKG2SRy05Sb12eMW985nuOtOYjsqEdvFnzfSwjG/qHvqWkYVfymtkP+QZzRupL8e02yS4zo
	kURkgP+KHb0TPJFAbpPSpxz1wYT0QrFOMIJkPd0kz/qiGq95Clsx6jgWsyRKxF57p8E1rKzobOx
	+2qwMFfK3IRtAsIpAzhdiEd92iOEMHGNBQLxDueK4fa3FzXgM1hLBAqcnS4mzInYEqe/vKSv8lQ
	GiL3sQEHKO0LvzLz4z3oAHdxdbioC512XIdJqNzmLtBDw3EMCE9M40fvsqlf2rhDJvOoG8BI8nw
	8u00IdH9wI+SQV1RGUSwq4ZGKCMZrzTB1dgZCEBAw260Kv493vyMmg6z5KCsssQLiXnlqTFaQmR
	pmzIcwFxU4wcRS7B6x0o0LlFy6m6oJtjvWj5ICn+EnRxDiTWAlGO0OY=
X-Received: by 2002:a17:90b:3ec6:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b96fac3cb8mr2720229a91.3.1797589454977;
        Fri, 18 Dec 2026 02:24:14 -0800 (PST)
Received: from localhost ([116.132.239.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm56502305ad.25.2026.12.18.02.24.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:14 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 3/3] ext4: clear dirty folios in ext4_iomap_writepages() on shutdown
Date: Fri, 18 Dec 2026 18:23:53 +0800
Message-Id: <20261218102353.2641547-4-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218102353.2641547-1-sunjunchao@bytedance.com>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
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

Like ext4_writepages(), ext4_iomap_writepages() currently returns -EIO
immediately on EXT4_FLAGS_SHUTDOWN without clearing pre-existing dirty
folios, bypassing iomap's standard writeback-failure cleanup.

On forced shutdown, only return early when the mapping has no dirty
folios, letting iomap_writepages() run its standard error path to
discard dirty state and delayed allocations (matching XFS).
EXT4_FLAGS_EMERGENCY_RO continues to return early without discarding
dirty folios.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/inode.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index c1928102a492..0aa78edb3e37 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4648,9 +4648,18 @@ static int ext4_iomap_writepages(struct address_space *mapping,
 		.ops = &ext4_writeback_ops,
 	};
 
+	/*
+	 * On forced shutdown, reads already return -EIO so dirty folios cannot
+	 * be read out for backup; let iomap_writepages() discard them so they
+	 * can be reclaimed. Under EMERGENCY_RO, keep them pinned for recovery.
+	 */
 	ret = ext4_emergency_state(sb);
-	if (unlikely(ret))
-		return ret;
+	if (unlikely(ret)) {
+		if (!ext4_forced_shutdown(sb) ||
+		    !mapping->nrpages ||
+		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
+			return ret;
+	}
 
 	/*
 	 * Submit the pending zeroed EOF block range if the entire
@@ -4665,11 +4674,13 @@ static int ext4_iomap_writepages(struct address_space *mapping,
 	 */
 	if (!ext4_inode_buffered_iomap(inode)) {
 		ext4_writepages_up_read(sb, alloc_ctx);
-		return 0;
+		return ret;
 	}
 
 	trace_ext4_writepages(inode, wbc);
 	ret = iomap_writepages(&wpc);
+	if (!ret)
+		ret = ext4_emergency_state(sb);
 	trace_ext4_writepages_result(inode, wbc, ret, nr - wbc->nr_to_write);
 	ext4_writepages_up_read(sb, alloc_ctx);
 
-- 
2.39.5

