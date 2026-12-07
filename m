Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652858;
	b=uP6w7rVhXJuzJGfaCJxSNyOtv2AlMhp2H/OvW33/g5Axtf0WFDsKOumY1bh8/G+zAU92
	 LwypkpRDDEGFWfCYij2dDuXxP1pNDljIIdbG95g3506WJm8DTu3/LQn85VPQpzOhpVqwX
	 SvazxkhKfhMzLr7AVNCGAnOw7zPnkkzKmjQ1pRpJDFQiz817MnCAOPSwyg+nUozdGi9DR
	 BiSTQHwUSKzWAupwCsyiIuBtLc+zsZpT5x6CDHv7C+yjmEUGmIpX6cM2w+BwG7661yZMh
	 ZSIGuB0gJwG2pIOXN9uGbzXGhHtm05V41zum4wwLsUMWHMvDYrkQ8M75l+XHLtYJMng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DQ/N0wEUzX/lebLB1bNGuGBPxPe2JVoC9RUD8qGjG7Y=;
	b=FMyC2LXeGeo2YH9wgU5rDbmoEJ1H4KcJ6oUnRXUk1EBv+KN15/9XEf8H75jac1iHQvgh
	 ZtW6ojzhWAdPpJkbv3Q9qYIkKPSo9nsXfSV3m8HDwZsPxjFiT0XdaS/+ChnadvwGyHy3F
	 Rt7Nd4Jdb0xm8ulFospm5euzHB+HsnoV61i05gAQ9BQZ3VXxSmwdebQip+RCymIEelQxQ
	 lk+eYRLghj1O0uVpv3fjR2B4EN+7tFENxYNTgeFjTVoEWlURbo/Kx9CSNrakrPuCx4npp
	 lKffUjowyTga9TqxY7kM0y6jeTOPVaLMTdZHnEYlclfgExkr90R26h2p7YxTJB6K3tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ypdQza6g;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AA7606A322
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 14:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AA7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ypdQza6g
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0464dd6b6so20629975ad.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 06:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652856; x=1797257656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQ/N0wEUzX/lebLB1bNGuGBPxPe2JVoC9RUD8qGjG7Y=;
        b=ypdQza6gRTW9Otu1BxCMQj71E5uz7x5IY3pSTKQGZ4hTTL0jOovSQmkoKtgMd5sXct
         D6ujGApjxitRiVh94bw5dvrYKy3DaFeQOtYkvBoW5H2r4WatItAWt4Mm6+iktmnPWj+B
         avS40PPG0PjmUZeFQ4w86lz6Fn/xpHpyi4nzTQjuu2EIlh4i+CrGwqV+/xkz1DNf3LA1
         sduXn6AEN2GNix7E8iifA+rosQVl7Dw5XOYAcdcbmg6oudqfb+N3P6rXtnVzCB6UT4Je
         uCpjTrSkDQgMDN7oL4Wx180fU1Z1nvRSD+sjFswjue1uV9CHq2M/2lJ7RFPck1svtPj1
         sT5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652856; x=1797257656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQ/N0wEUzX/lebLB1bNGuGBPxPe2JVoC9RUD8qGjG7Y=;
        b=WIe2KOcTxqXVg2cS7M1eFAR7dLnbLjzjr4ar8TSi81ZXn5WVFKWvoFBe2yCoWlh4xd
         yOI4FaPYsFDQTeQbR7Iw8UGsL69gg0XjY2UiD7HcEAgsPLCSvJmCrclqLsvXdMcQDVe5
         YnkvQlEuTDhScIgoVlYgHWi6rGdJIPFkwh+2pGKcmWoCwXhFh2Gzx0ULhiYS30esFgMW
         9oYrGpVhvyoXfBu8AR7IfG857aHvNQp3dXs31ufG2460jLhmtBeRTYWvD+RAZZSFylqU
         LMbrEoEIlnhkoGgd6HLCKF5gL+plU4+AWFPw7UfEOHH2AnfV7Xm8mjGm0pePaqmznfqS
         pKZw==
X-Gm-Message-State: AB4q+uHbAmTT8aTyl0mqjJonTjWq26I4s+Ln7h7Jc07+kKwHjPOe3bjZ
	oSLu812ugeJopHz9wZgFaZtyX5pulsJlRZC65ygCZXTdrRxVenABCH8K
X-Gm-Gg: AZFdTZcu+soYpy6bwULo2Em5h+DYFeJ6VQUYUin8nTRz2qEDihznEju0OzSXht2CwgQ
	q4Z+p/13YA8fUjGzGR3s0YFaoqupEMFBe+GXISKGNZSh7BzLWue7JxaraEVTRvaWA/7W13kNWZ4
	icxgsR6hAtBW18XqX/RiwlJT/gCXw6V70WjJij2Rz3+OdlftR0psMCByz71fFZFPmJ2oeRp0DwP
	3lfKYhzVWv3tH1MouMFynM8fmW7L9q9G8HcPAwHyvjZ89RNNXGmpL1M2Ul8cDYb+6pghv5dQADc
	ZrixtFzwVJ6ODOP1XU06k2ZBn1/Xkz7Ae1sUb9bcE8icpbwYJZVqkXF1ez6cIxaxk+dp4QB5WJO
	DWcTGDICNBU5H8u7t3kD9zcweVOKjQXUgQymCuMHVdsrmFOP7m6X3cbg8OHymDTUCiEo2fZz0Ya
	YomhnzhBQXvdAxMDR7lN3Vv3O3Isq+BZQMT9cFUY5Z73fbns4eCK69zOxuFvPqWAp9KzibqAG1l
	pLXNUaKC2XVUp/lJgN7A2Ju2KzO0dHgPV4M5T2nXk7rrXmFTk+ck2qEGOpnyA8PYTfKIubwmk0f
	wO4yB5MBp3+zjBn7Uqv8jp6SRuhVdJLDkbypRXRZOsEleRrOdQEUH2k9
X-Received: by 2002:a17:902:f543:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f1ba1c9df0mr97793175ad.48.1796652856537;
        Mon, 07 Dec 2026 06:14:16 -0800 (PST)
Received: from tmp.slrk3D6hjd ([110.180.128.73])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm52888305ad.58.2026.12.07.06.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:14:16 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu
Cc: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH 2/2] ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()
Date: Mon,  7 Dec 2026 22:12:50 +0800
Message-Id: <20261207141250.120253-3-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261207141250.120253-1-diangangli@gmail.com>
References: <20261207141250.120253-1-diangangli@gmail.com>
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

On nearly full ext4 filesystems, buffered writers can block for minutes
(300s to >3000s) in ext4_nonda_switch() while holding inode->i_rwsem,
which also blocks unlink() on the same file:

  INFO: task Executor task l:4184830 blocked for more than 327 seconds.
  Call Trace:
   <TASK>
   __schedule+0x9f9/0x10e0
   schedule+0x51/0xd0
   wb_wait_for_completion+0x52/0x80
   __writeback_inodes_sb_nr+0xa1/0xc0
   try_to_writeback_inodes_sb+0x4d/0x70
   ext4_nonda_switch+0x7b/0x80 [ext4]
   ext4_da_write_begin+0x6f/0x2f0 [ext4]
   generic_perform_write+0xfe/0x1d0
   ext4_buffered_write_iter+0x73/0xf0 [ext4]
   ext4_file_write_iter+0x6e/0x6a0 [ext4]
   new_sync_write+0x119/0x1a0
   vfs_write+0x181/0x260
   ksys_write+0x59/0xd0
   </TASK>

  INFO: task Thread-2:96674 blocked for more than 327 seconds.
  Call Trace:
   <TASK>
   __schedule+0x9f9/0x10e0
   schedule+0x51/0xd0
   rwsem_down_write_slowpath+0x293/0x520
   vfs_unlink+0x48/0x280
   do_unlinkat+0x22e/0x2d0
   __x64_sys_unlink+0x1f/0x30
   </TASK>

Commit c8afb44682fc ("ext4: flush delalloc blocks when space is low")
originally added writeback_inodes_sb_if_idle() to kick async writeback
when free space got low.  Later commit 3c4d716538f3
("writeback: queue work on stack in writeback_inodes_sb") and
commit 6e6938b6d313 ("writeback: introduce .tagged_writepages for the
WB_SYNC_NONE sync stage") made writeback_inodes_sb() wait synchronously
with tagged_writepages=1.

With tagged_writepages=1, writeback_sb_inodes() sets write_chunk to
LONG_MAX, so flushing a single large dirty file on a nearly full disk
can keep writepages() busy for minutes before waking waiters.  Since
commit 71d4f7d03214 ("ext4: remove metadata reservation checks") already
dropped per-extent metadata over-reservation, and ext4_nonda_switch()
still switches callers to non-delalloc mode below the watermark, there
is no need to wait synchronously here.

Switch ext4_nonda_switch() to wakeup_flusher_threads_bdi() so it only
kicks async writeback without blocking writers or taking s_umount.

Fixes: 3c4d716538f3 ("writeback: queue work on stack in writeback_inodes_sb")
Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 fs/ext4/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..76822cb159b9 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -3323,7 +3323,7 @@ int ext4_nonda_switch(struct super_block *sb)
 	 * Start pushing delalloc when 1/2 of free blocks are dirty.
 	 */
 	if (dirty_clusters && (free_clusters < 2 * dirty_clusters))
-		try_to_writeback_inodes_sb(sb, WB_REASON_FS_FREE_SPACE);
+		wakeup_flusher_threads_bdi(sb->s_bdi, WB_REASON_FS_FREE_SPACE);
 
 	if (2 * free_clusters < 3 * dirty_clusters ||
 	    free_clusters < (dirty_clusters + EXT4_FREECLUSTERS_WATERMARK)) {
-- 
2.39.5


