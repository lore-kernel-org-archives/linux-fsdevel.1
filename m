Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441528;
	b=MOnpcBuv1D+/wDY1j5bL0J2kkmjF6/GSUFZrxoHF5j02f1ZACU9gl901KwMsqA32DHxB
	 6Z8KbovSUMKGCJEOLWqIfMyQL0wnud/BmB5MqCLNoA5PZ+yhipMHD5QmAU1giF8teVAap
	 F1AFodmYmdrL0VgdPXG0SM+R18fTKhu4VxSt4v9Ifx98xHtOpONgRefd0/Da0oZIy0w9g
	 ij8sklIISfFxnFcQd9byIfA77jjyKxi8pkJTFcNcfLw+OuTqzC71KxQkUD1cQf/UQMnIo
	 eqNWPJJ3lfj369u38EjbE19h3U6waaAmTJaEeL7jZzNRSStUlyR7Bbu9ThObzr3/u1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ht+CNdQe/GtIOY18r0M+hoKj8UB1gmos0DLXWfc3i60=;
	b=m/2T/2e48hbq841sye0wJxer9fZ9iMsFtUI2ytYnDA+U8649I2QvjxZscA/2XnGu1csl
	 zbnqTjFCltoNwwiz7E3JgVMmVT2FtI1nbCpbZspUG+uOPlCTZMyBnrQac/cZj5rHUQi/t
	 XQi10Pbt0lcrBP9rJkwvVPJ2LOobTfXFZ4jtLsKqgHo8u5GaQIrAkz02zctF2ddIlPmN8
	 duCvU5EYBC4Dr2tFwaU6VhK5a45bwAopG9V0AXQLl/TQg9nPQB1C/94vI7NTq5e2xemu1
	 l9gfBLtRl/GeSHEruhFSsfP8igRwj+of4g9pRd1nrAE9yL8wL5yNQwA1x2wVtytlrag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0aWcdgU;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84306606A695
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 07:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84306606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0aWcdgU
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so350646b3a.3
        for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 23:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441528; x=1799046328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ht+CNdQe/GtIOY18r0M+hoKj8UB1gmos0DLXWfc3i60=;
        b=J0aWcdgUnp/CVItSxsYzIsqAyIFfXXc2grHmxsbA6F9fBaN70JWCicHe4SBcO7YJo8
         UID1NEAk6rqPcMqZKbIQuORLt6WdEDGzTc5kTUlJIcGflGbdFVzwKJ0UHAMp1X3Lpryf
         ZFmc+l94xzTCGHsyx/smGZibU01/POf8KWRDWqe3iFP5uD4bkEmK45oE9jwxhaNk3x6r
         XODgx5e/UJrfZWchVYFKRYY+rNVBBFdaSkskjEMADxdcpKJGyQY00bZ113ASOD5iGeKd
         PjtXysF5BG7QaaiHH6aqNytCaQPAaxR8gw1nT0xSbJaU60Jhx0OiE8k8w7VdJvpg/ZmG
         2spQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441528; x=1799046328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ht+CNdQe/GtIOY18r0M+hoKj8UB1gmos0DLXWfc3i60=;
        b=KITOVPm8DimV8guqW3eLV3kWLpu0lqtn0vVLT0kv5NeXLEls7NrW8S/jIV8kU/MMJP
         ytp3uf0Rj2HFj3jLeKzalIiT/c1iwZJ6EyessaN3dWa5KWwGJMjnbLg1ZhWgyy8fWE/c
         xT09K0jenW7tJdbRxbtGbfk2T4zfRXUhlf4PP8KSxrduUaydwbwh4pQEhVzzO630PmR3
         ShAxB8P03iN8tLV6jkpO7Er056MLWLaXUH3zI2Zysok27477tu0lVc3J+Tu9mMB2M7xI
         wqi6V9P/WnYs9/VigN0y9JAbQ1vyrZkNx7zyMpFxEKIra0stN7Y0/kdmcMvpF+T6KF4e
         0Dpw==
X-Forwarded-Encrypted: i=1; AL+hErFofG3fG4zPMErUj9N5EzTU0TmbdfGgy6okxZKlY2+rqtu+jC4Xtx26XRq1aPm88+wST5Xiv6fDFcLb3UvQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGdeMCzCxccJlLw99ZgZSkAIaaK4ZNEPXIfgTmkJEdcRHu+mr6i
	mw7c+1NrYqJ3JHhwokA/DtHo59oAGvSVPsxHybg4MW1Oro+Jkag9eKfy
X-Gm-Gg: AZFdTZdydrS7bYaSa0zeACfsRTF7V1WjJBjt5iyci9il2LpZoUeFLIL79B+KdIL4XZA
	mmmarTl4q8LyvxXWDtFF+XRnJ7TKkG+T7nhDkPPqcVBrtOW2E39SuxGEMDzNs81mqHZuaZ1NS5Q
	YNVHMK0avsl9eg5xYpo22BLx6uUF5n7F2jX+Cm6/BYcQ2zE+TwZSiK1VPTPretGBTIUMroPfyq/
	1iVGt/+iX+5o+41F99qJfHAGpdz3/qc++FHn7gjSGEEePEbi8Pi1czdsmSyau+xSzWKvSPCSvQN
	BcYqwXL/xdg1DkjAZNC46JxRvR54HMZF46+B3OxkhXcCmMnPHLs+UyR4vDPhbN9eJGM4be5AANX
	OcKK2ntedqM6Af+1Hc6dAa4Lu8FrJZLLPwaAcmjo3MQb1zsNiSb0+riFOLBlVCYVtAnK/2pGYTF
	Mt6jjJy3ir5YMMKB4DoOUJ8Oe2Fb140J+EXkm0KSvT6zDZn7diHFdY/8OzHEbGFEGeJ8b2tEmaq
	tRRaUb31opnqPhpaVzAYUmwr9ObU9niX4YWGkGrx2ow9kreKHdCAYPjtRlzT1cZ/+A11KHAvhsk
	dXaFp5HV+R8MJibSs9avOrougWCEuDwgYG2sHSpo8ffRWfqb0Otts9Z1
X-Received: by 2002:a05:6a00:4386:b0:8f2:42b5:6a40 with SMTP id d2e1a72fcca58-8f274d78cd8mr15036806b3a.22.1798441527906;
        Sun, 27 Dec 2026 23:05:27 -0800 (PST)
Received: from tmp.wYsmGWlk34 ([121.30.148.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm19759230b3a.44.2026.12.27.23.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:27 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: tytso@mit.edu,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	adilger.kernel@dilger.ca
Cc: dlemoal@kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH v2 1/2] writeback: export wakeup_flusher_threads_bdi()
Date: Mon, 28 Dec 2026 15:05:08 +0800
Message-Id: <20261228070509.2988045-2-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261228070509.2988045-1-diangangli@gmail.com>
References: <20261228070509.2988045-1-diangangli@gmail.com>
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

From: Diangang Li <lidiangang@bytedance.com>

Commit 611f5f2bdc22 ("fs: change wakeup_flusher_threads_bdi() to a static
function") made wakeup_flusher_threads_bdi() static because it had no
callers outside fs/fs-writeback.c.

Ext4 now needs to kick asynchronous writeback on its backing_dev_info
from ext4_nonda_switch() without waiting on try_to_writeback_inodes_sb().
Make wakeup_flusher_threads_bdi() non-static again, restore its
declaration in include/linux/writeback.h, and export it with
EXPORT_SYMBOL_GPL().

Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 fs/fs-writeback.c         | 5 +++--
 include/linux/writeback.h | 2 ++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index e94a4f894343..6056320a1383 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -2658,13 +2658,14 @@ static void __wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
 		wb_start_writeback(wb, reason);
 }
 
-static void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
-				       enum wb_reason reason)
+void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
+				enum wb_reason reason)
 {
 	rcu_read_lock();
 	__wakeup_flusher_threads_bdi(bdi, reason);
 	rcu_read_unlock();
 }
+EXPORT_SYMBOL_GPL(wakeup_flusher_threads_bdi);
 
 /**
  * filemap_dontcache_kick_writeback - kick flusher for IOCB_DONTCACHE writes
diff --git a/include/linux/writeback.h b/include/linux/writeback.h
index 9e3788a01a47..72671e5459c9 100644
--- a/include/linux/writeback.h
+++ b/include/linux/writeback.h
@@ -184,6 +184,8 @@ void writeback_inodes_sb_nr(struct super_block *, unsigned long nr,
 void try_to_writeback_inodes_sb(struct super_block *sb, enum wb_reason reason);
 void sync_inodes_sb(struct super_block *);
 void wakeup_flusher_threads(enum wb_reason reason);
+void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
+				enum wb_reason reason);
 void inode_wait_for_writeback(struct inode *inode);
 int writeback_inode(struct inode *inode);
 void inode_io_list_del(struct inode *inode);
-- 
2.39.5


