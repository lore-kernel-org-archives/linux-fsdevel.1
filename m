Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772753;
	b=LUbm8l9AkhXzSeT4uv0k2lWF3tso3eSNw7RCvUkpe0xG7nXeJY1Xyp6X84wI/w3TUx0f
	 qCTIop3gkOe3kziItwefx3+TgrgH8CSSBb6WT2fXdYPF5r185txvj6T8dnqSAAb9VDoRs
	 9AavuNmVkLnYDrAwjSe/YoK0lg16c8TjwZx8OH6Gbgo9Ch9nyL4mrN/BgAmkKoE9Qiywg
	 Zkn7Qcr0HO5SFFJ4T6qNJEcLfmD0/NAehmLDPcSlp9A+cTHhMofkoqHcdW9IUbY7M8oI9
	 fDMqTe+odnVFp3Ysplk9LxgYCQv4Dt5OW4YiSO0q9k1qTtZuQWDu8LKIltOwxKiXZLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=EOfY/oyQVO3eMcDfMLDoRlQ/7orTjHXg1FZf56NCpVA=;
	b=L2psSxM2mG1K9vrWYFvCc3Xk5nn38XxruhPPJr5v4GG/ZVYkL7hpOkXg5w7Er3Jwj6Bd
	 FmAy9GlGnWakv1hFSrhaNYN6sTdmEs0B5ykI14JDvzRddrRvoobiQXpLfOE42lKQuGQTl
	 GJ02EQY0e5ybvxiwt8y/34MiivGySyGvG72ByYmySoHi94cntzPaaDZIq1L4Q5oM6NDGh
	 V8NYJwb+9yx0jdijzljhhAw//DrynW4QANB415cFjDYFpeBRdEoKvxE1FhR1Oka2QPWLG
	 rOnBvEwHOlX3B9LEEIRYlFR4vjV5m6yXvMS9tm8r4fWbWkOSLocPNVkihoqYo1L4U3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eeAuxZaU;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABE9606A330
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 23:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ABE9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eeAuxZaU
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso490415eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 15:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772752; x=1797377552; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOfY/oyQVO3eMcDfMLDoRlQ/7orTjHXg1FZf56NCpVA=;
        b=eeAuxZaUoSiiSCHwgRhzZeYoHIhPAxCM5pQUt4x3px38uSjCMrQ5thzd/p19yLVrCO
         V/S3K1jDt/xS+0XqjoqCjPY2Kxu5zFUQkWyaFapbX5nWAUBKeQgg1Mz64UZtrVqm8EmE
         mqk5u9hJ2XRg491/5qsYiXMkjYt8qJvGSngz7WjylQ1el5OYuYLzoMoMkYhKJC8X7Bst
         oIkOktVNB+cFvmtchsQicJDFbymQqLurmu3NQVyHLP5Q/kY5GwidbxkbCBwS681cnMcV
         QFN7jsTr8MiVa90hbORK7nv6ukI01BwqklJCAgjY7wdZL84PPn2/TXYmA09MHxTW70r+
         OcoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772752; x=1797377552;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOfY/oyQVO3eMcDfMLDoRlQ/7orTjHXg1FZf56NCpVA=;
        b=hIS44CsD3P53Cdry0lP6qTVL4twkSap1UfNrvRm78V1SlrZ1GYSf552Sh4FyXM2J0B
         F9bjsCokg2yXy1Qa8AsxsLMgmUoOFHWzwf7e36Bf20wYihfEIeZJyLWPnmDfjh+iJoRI
         VfL2w9bSy94H5rdsRzlsZVgeZ51ErGmD6WTh19qN8FJKYpKqyuvVTcm9OIbuVbTxd553
         9/MQrvflKri1g8XyzpV6nxPd4oLLgp+znJFsHxflE8XKnZ8D7W/Q6aUWfaIhCSGog+cs
         SQEpZzZf/a3A+VPopnb0CqkO/uMIj6MoSxRzZS7KvHI0Z8Ju2gMD2sthBfBLnMS78E1H
         TCdw==
X-Gm-Message-State: AB4q+uGpqafqEgTdqKdJ8BiSXvhJxqdSU1264chVO/u96eN/vQcOmjwk
	QkLqY5B7OsenzfjHtlgS9YnHAQ+LwEKUlClY3VKc3x4kLpijuiFFKI4PokkC2jnrweHEVjbz0bh
	NcA==
X-Received: from dybts3.prod.google.com ([2002:a05:7300:f583:b0:387:491a:9d74])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:220a:b0:386:b351:d5eb
 with SMTP id 5a478bee46e88-389bc55fad8mr1297070eec.7.1796772751434; Tue, 08
 Dec 2026 15:32:31 -0800 (PST)
Date: Tue,  8 Dec 2026 23:21:56 +0000
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208232156.1868706-1-elkin@google.com>
Subject: [PATCH] affs: preserve error code on write failure in affs_write_end_ofs()
From: Elkin Cruz <elkin@google.com>
To: David Sterba <dsterba@suse.com>
Cc: linux-fsdevel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When affs_getemptyblk_ino() or affs_bread_ino() returns an ERR_PTR in bh
and jumps to err_bh:, bh = prev_bh currently executes before
if (!written) written = PTR_ERR(bh);. When written == 0, prev_bh is either:
- NULL (when boff == 0 && bidx == 0), causing affs_write_end_ofs() to
  return 0 instead of the negative error code, which leaves
  generic_perform_write() retrying the same zero-progress write in an
  infinite livelock; or
- a valid buffer_head from affs_bread_ino(inode, bidx - 1, 0) (when
  boff == 0 && bidx > 0), causing PTR_ERR(prev_bh) to truncate a kernel
  pointer into int written and return a bogus value to
  generic_perform_write() (underflowing iov_iter_revert() or advancing
  file position past the copy length).

Swap the order at err_bh: so that the error code is extracted from bh
before restoring bh = prev_bh.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 fs/affs/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/affs/file.c b/fs/affs/file.c
index 23e088a7ed4f..22f7ce88bf69 100644
--- a/fs/affs/file.c
+++ b/fs/affs/file.c
@@ -831,9 +831,9 @@ static int affs_write_end_ofs(const struct kiocb *iocb,
 	return written;
 
 err_bh:
-	bh = prev_bh;
 	if (!written)
 		written = PTR_ERR(bh);
+	bh = prev_bh;
 	goto done;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

