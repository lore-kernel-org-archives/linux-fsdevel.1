Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951217;
	b=Q0BcUNm4C66ZNGoww+twX4M9Huq9lMgZKhdcRxC6kOdR9WOGyUChxacdN/lph4nTLaGB
	 SSozLuYbAgGPrqb8RB0Tm14xvp6uGvXjdERrVbEsEOo/HOdaErKYFOdOCxKN8HVeDmCXD
	 n17W5TC3+z4Rzz+ST5wlNDOVYCGVzy81QpnwVrgALd5Ze7DQbgmTl/FI+MMA7bbSTnBUr
	 xap5dueKtQfX/9QDrjjq0TQPeVuASe/DMiYQQDO2UGdyqWhzEB6lo6pSbfOtaytDRW5ox
	 52zxhugIttctjIrr6NdeO/oe7LSZP5nqVj7QKY0BOxNonuNn7wFH/aYIwS4k0aFPZ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wNeWkKJ5CsyUpUoqyo2clJWBoDMNPPaxe7wPypvrFic=;
	b=lAN2ID6zTRMRgAYkLrhCGdT1U73GvGtKKwJ6W1cKyLqjPRvXFKU/jjqh14qkv5C7tcZd
	 qiNkSZLWKa36aHnXs2AUfrFX5hyUqWV3n33YBggSGNe809RZqPUtcAuS8Far2hJFr+TQO
	 zzyTB34+XOGzAgZFh7wzNJFG92bec4snhG5xVBJcGTfqyZLFhte7YJcL5giBwtfCL19lw
	 g8R6Q8VYUcJcASZOYFUGyXvODtgEBxEddLqWvoYlxwXhH9hvzKGASAKdo+8RUzJ66mSlZ
	 iIpwiNLQH8VhplzjaKkh47Rv1pAfR/xK56Hr0HXSAyeHZwQmL9eGrWGgQSpLAbGFsJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L4r9nJrU;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C218606A6BD
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 01:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C218606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L4r9nJrU
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b315dd057bso2343687b3.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 17:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951216; x=1797556016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNeWkKJ5CsyUpUoqyo2clJWBoDMNPPaxe7wPypvrFic=;
        b=L4r9nJrU5A1R+ugRBKlMcfECNWSua3kOpHqwNp6PHqyLaPBw9Ddkj3nt9s4pofhLxp
         oIVMmPnlzrEOVbjHjY4Kvc/kTA+wseVE7VPGtgRukizMevQjNMqN78oIFffa7RRbE1Mi
         5aGDXC0bMog2ehro3EqmhTwnS1yYazivpvhLQknDPvH9VkLfJNnXxrzMhT0j3D4s0lDL
         YAkKS/I4ymGe8x5hxhbfTgJgbcwJ5ZmOP8Ait89W9qGPCdXt3rlZGCViRV23Q4rptU9P
         JB7IcvqLN7rAzOQLZjHdiTBb4JC7E4k9PrKZJZbQG1NZA16JEpGWCvD4PdcHDPPqmF0h
         hN+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951216; x=1797556016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wNeWkKJ5CsyUpUoqyo2clJWBoDMNPPaxe7wPypvrFic=;
        b=xz3UiInhi5uE/TvMnrvYD0o0vYgnNm4U3al51+0ejfRzUJASq2+PP8W6bNH6gcDBTp
         JJ4RLnsql/MaGetbu+9Cyz0xpt1L/ASJAJqT2Og9aphxwFRk3CDuZAHYA1qJHWo+VRsc
         VHtCkEqehe4w1m5FF38NtPdACl/JyfrJfw51F7BEhFBIVl0QIHgitYWuW2E9YpPijL99
         TKwUN459V8z1D2eg56kLDu28tarvxZsbd8gCb0djiHX1dUN/4/C7SnOHx7Z0g8xDeIz4
         NxlzTjnU5CQvOZQbOPTZrN45eA8EgklD/S1T++AHCS/Tv1b+SI6Ggo2cY6NpWdzQGVv5
         d1Cw==
X-Gm-Message-State: APuU4Z852AEj1bKMG908kkkQxpKy9WI4O+CYNov3b9F6hOZNvpR10qA/
	FTAg3N1w3FsNnzzIOg/FiddqyQac4gtqkyWIlIDVW1hppSEF2iXUBYOJJPkNb3nHaj0=
X-Gm-Gg: AZFdTZfLBoVDftxS9ijkLPd/lFLoby5MkFg60MhSYnh+w2YAhxjLQeiKTtfYKB0Alsj
	hCU/tTR7KhvHqPYfItxxhleOcji0iVqqE2B5xd9Gvp+/N7kTGDoV65z6rYUvCVeOqiKoh8IsiiQ
	DUrO4RD4/XonM6cW6s4UDUTBIC0miqs1kwIudAd/4i/eGIyZBIIBq7W18n7ZaZ65B8bPeZpZEw6
	j3mRnwlMyg1bFGImxAfy1JpVFt93Vuw7ctN/Gg6rssY6jG0kH7ZUyx+WxkEGjF3pyHhIqlzCbPH
	DSgP2IYhmTJGdJB02m2mCHxPT+PN2vxM3Jnr+KC2tA6qzVDRNz4hLnHkENaav+isUIOMxUQuHKr
	XaHhjTaDmji/4IxOdLN38D6Y8HN3tE2mCWKb0el9QndSu3GxkUo29ow13V8WI7YBqL/9/oIBi36
	lQdOVM5YUrlPR/WyDuPV4FfdeNPcle6XhwotuuQWfTwaJvcy855wDG3JkM2coon6AnDJMwSlcia
	0ci6pbfOeYLIwhkKy+loDh3JZ0iWM7+lKsVQxOE5qyAfaZfVXnCl8VvE1im4jzUYxxJdn3u4kpM
	vPkQVzGvn9njxViC0EgfHMVeXGOAYcjU1MeZUPDY8YKyTGEIaDMTLwIklsAB7Y909yQCQdXHVAU
	gdji+uYybNfvMBJmY5HuRS26y4FtlfLuMJMF6xID5tpwj4cwvzhdbw4jiwS9X3XW6TjKjK0A=
X-Received: by 2002:a05:690c:3512:b0:8b4:dba5:f101 with SMTP id 00721157ae682-8b75eb32cd2mr5896097b3.52.1796951216686;
        Thu, 10 Dec 2026 17:06:56 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:56 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH v6 07/11] hfs: don't flush mdb_work from hfs_file_fsync()
Date: Thu, 10 Dec 2026 17:06:29 -0800
Message-ID: <20261211010633.502503-8-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

The xfstests' test-case generic/113 triggers the warning:

workqueue: WQ_MEM_RECLAIM dio/vdb:iomap_dio_complete_work is flushing
!WQ_MEM_RECLAIM events_dfl_long:flush_mdb
WARNING: kernel/workqueue.c:4043 at check_flush_dependency.part.0+0x1e3/0x4a0
Workqueue: dio/vdb iomap_dio_complete_work
Call Trace:
 __flush_work
 flush_delayed_work
 hfs_file_fsync
 vfs_fsync_range
 iomap_dio_complete
 iomap_dio_complete_work
 process_one_work
 worker_thread

The completion of an asynchronous O_DSYNC direct write is deferred
to the superblock's s_dio_done_wq, which is a WQ_MEM_RECLAIM
workqueue. It calls generic_write_sync() and, as a result,
hfs_file_fsync(). The hfs_file_fsync() calls flush_delayed_work() for
mdb_work, which is queued on system_dfl_long_wq (!WQ_MEM_RECLAIM).
A WQ_MEM_RECLAIM worker must not wait for a !WQ_MEM_RECLAIM work,
since that work may never get a worker under memory pressure.

Make hfs_file_fsync() commit the MDB directly under mdb_lock,
in the same way as hfs_sync_fs() does, instead of flushing
mdb_work. If mdb_work is still queued, it runs later and finds
nothing to commit, since hfs_mdb_commit() tests and clears the dirty
flags.

cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfs/inode.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 388fe24bf093..d0a404f05fb9 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -855,9 +855,21 @@ static int hfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 	/* sync the inode to buffers */
 	ret = write_inode_now(inode, 0);
 
-	/* sync the superblock to buffers */
+	/*
+	 * Sync the superblock to buffers. Commit the MDB directly instead of
+	 * flushing mdb_work: fsync can be called from a WQ_MEM_RECLAIM
+	 * workqueue (e.g. the direct I/O completion of an O_DSYNC AIO write),
+	 * which must not flush the !WQ_MEM_RECLAIM work. If mdb_work is still
+	 * queued, it will find nothing to commit.
+	 */
 	sb = inode->i_sb;
-	flush_delayed_work(&HFS_SB(sb)->mdb_work);
+	mutex_lock(&HFS_SB(sb)->mdb_lock);
+	is_hfs_cnid_counts_valid(sb);
+	err = hfs_mdb_commit(sb);
+	mutex_unlock(&HFS_SB(sb)->mdb_lock);
+	if (!ret)
+		ret = err;
+
 	/* .. finally sync the buffers to disk */
 	err = sync_blockdev(sb->s_bdev);
 	if (!ret)
-- 
2.53.0

