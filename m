Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790578;
	b=MJTbAenAtGTdYibERo2+/YCvUdbHJ2Vb6zoL/Tml2bnUzS/+I4YGuG9isSlI0/WRnCqa
	 JBE6NK0BEHAvCNFys7PW/YEvAYYFGKbwYZsvsNdwI0vwJnTXlH/Ot2jH3RJDJxONlFQTv
	 21awPJ5Ab9EOYnwfZBrGwWbzqG/H09zpahHOyK4nrBu7BUCAKyy1QkcxzFUGF8lQ6yzxc
	 uSByAQyq/GVUGUyUUF0/VCOl3snQIwWQOIP1ajFchEJ2I6CGZjyIIIIDUYBlmB2BSQep4
	 XTo2cv3L17YZiHbCCAdmZ5dpP0suU6gskosuQjEGPYp0xSVoPyawAY9yLcfxza+vYXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V/jSME3hmipcGjoUm7W35FBU9TQr4/tP+7LdThjCpnE=;
	b=Opv+oJhQ26GSGdXF0G0MGIhP4ibd7lErk1VW7iI2vhCuhaz3LGNg6iTIWjwzj7fbbvT9
	 Nfm/hAHoWvXrx2BEcE8CXSZ2iOTlTFJBRPPLhg5jXsMso3ZfEfYdjfcRt//ghitdJkefs
	 XmT/JPU0UGdBO/gWRaDKeDFH0CJUjfBAQ5AC8cATx8bmL225SjZGNWf05wylx6hLXN6xb
	 u7Icsvt8sOhnKGuYikndY0aVzWbTEwrR4qJ8apfckjJhYgrVDeFIsP/RKTpitT6JzQSku
	 Riy8ASTxcvHYJgi4q4I+BHYJAMNrdFGvl9lieL6u6SVHxB5mXAOqDsVqBxDQsjQ6FWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuUAcOfd;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA9B606A684
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 08:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA9B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuUAcOfd
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5c708750fso5449313e87.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 00:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790575; x=1799395375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/jSME3hmipcGjoUm7W35FBU9TQr4/tP+7LdThjCpnE=;
        b=AuUAcOfdSkYAMUdWsG2DwQS8irZg7R5xtAROmCdVjQf5jMtmHbGrLpMNcmkGe1fB1d
         DtMDyNINuEUsdR2osKLwWyCZHIgIXDCFhgXKMBJOHSUCwKMkueIHJIQgGl3jZb4pzMOk
         Lay8NXB2kPuiTkLTozRxSDM+xmzYbRZRXKFL2StnXtQQT0IhP3JJEiClZDWXOzrBRVAC
         MFja5dvvKIw5Y0AojynsU+3+ARCiXeZ2bx5Mq1b6xX/qLldHzfkwco5tSBclU4QR18Xx
         H70ULx+TsDO8J24VP7jJSlr8CZVIxrtec/h+7JnMcsZFYEtxM+AQ4hJSzRRmJwpzL3LV
         GWsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790575; x=1799395375;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V/jSME3hmipcGjoUm7W35FBU9TQr4/tP+7LdThjCpnE=;
        b=VE7sUJuOqjvZiasPY/0aDtvIneR/AzgJBNXE5ThoV1Ony1oRjDWfcDzDNzLjmuP9so
         s8OyyYPwlkAYU52ICIFkRwgAKGCtPBtvr5x/kaNKTQu+2RuZG7C8HVOIXF8LyNWIx2LE
         3BhT/vv8a6iqwkM6WxKhZtXXzKh8lkbGFd4Ko2KzwWdpheSMUdLVf2gpOr+Daz6xlnYA
         XsKigXrVuje7gCF6uqcAx4rqq8ev/+7Ma9IyqZZ5PVD0ZgLWoVTl6/AC4g/dN4ySjLK/
         YxgzBn352ycHypQJ6DzWfkTYbGmMINVYwTX/H7UWYfvA/9J0nNlf11d2SwhBIjxGFcuf
         J27A==
X-Forwarded-Encrypted: i=1; AL+hErHBGAKpTYG437DzadNxNFemrVupwy2hfUWMB9bwxuBEl1RXgYtFFWaQmEez85V9Ky1KW2wIoQeZNXGHmrRo@vger.kernel.org
X-Gm-Message-State: AB4q+uFml5bDxhkPy3GfPyL9p9Fr+IdJvn9FqNTHA6rlqmUcSZtyFwEV
	qjLNZTbez4zcHcSczO+KoAv4zC4jDFzvoRpxSGv0zGBZ5MNkdH0MN2rc/GS2St1acthGOA==
X-Gm-Gg: AZFdTZd2+7Ac7hYcf8TRtngMaQDZLgSK1LN1vtbcpI6Kcz7g8kEoPyaRPnIdTz9L+pF
	T2v+1ZU/PXb7zRNbDi3pdkESaEcsSnHb7eb4md4r7DqLEKHuotUu+uQlr2PYxKIB7nxf15eQgna
	QwXB8CF+qljK7BcUhYlaaT/8Fwn2Zy4Y3UKwo6lmzHGOWSXVpQ8AtWTTbNzfXW6QWN8EOHInHKL
	aJlZWkM8EJ/mTorSKnR0uoQeMahO+ZTthTtCZW0B6W78XLYNnVTKAQ0ptWf+lNPuqxAi6sQIzY+
	KI8vzwn553f8F/K1JhDIcbWw/ZNhRNNXJtTtyWSn9xYeTJ2GfoP3kQY6p6NqPIFWymhFBZWUvD3
	MjEBeyfvXnbl4AFakgeTcRgYxDACFtgG6DxpayIUGRs+banSehJeptrDXPT5y4L562c8U9xxk+X
	Izc6naoS2+6D9jKkGYePsEd43kdUcWb+v9J5zi8Lt10+P+bdLB8OtCg2039HNpLeq2OQyP4NKBX
	QEvm6uocKo3SYBWlwUOO24CCe2QJ8nB8YzIgvxaX8X1aQRIt82w04FR2D9W0KcGS5r6zefjCkY9
	wODn+1ZO6fDwJmFiDQ1QHY9V+i5lWFX7pYJnITfqnwt9JjYRnpM=
X-Received: by 2002:a05:6512:2513:b0:5c5:c52c:de32 with SMTP id 2adb3069b0e04-5c5c52cdf95mr6778954e87.7.1798790575062;
        Fri, 01 Jan 2027 00:02:55 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:02:54 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: stable@vger.kernel.org
Cc: cel@kernel.org,
	jlayton@kernel.org,
	amir73il@gmail.com,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org
Subject: [PATCH 6.1.y v2] exportfs: Release the get_name() directory file synchronously
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.564-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Chuck Lever <cel@kernel.org>

[ Upstream commit 49184daab01674ca400cbef58ee101dba6dbbb9d ]

get_name() opens the parent directory with dentry_open() and
releases it with fput(). From a kernel thread, fput() defers the
final __fput() to the delayed_fput work item. NFSD threads are
kernel threads, and NFSD reaches get_name() through
exportfs_decode_fh() whenever a file handle's dentry is not
connected to the root.

On a filesystem with more directories than the dcache retains,
nearly every READDIRPLUS needs a reconnect. The deferred releases
arrive faster than the work item retires them, and each pending
file pins the directory's readdir state. On ext4 that state is the
htree fname cache for the last leaf block read. A 64-thread NFSv3
server under a parallel tree walk showed unreclaimable slab growing
by about 90 MB per second, and the same workload on a 5.15 kernel
ended in a global OOM.

Commit 5ff318f645eb ("nfsd: use __fput_sync() to avoid delayed
closing of files.") stopped NFSD's own closes from feeding the
delayed_fput queue but did not cover the exportfs reconnect path.

Release the file with __fput_sync(). get_name() opened the file
itself, read-only, on a directory, so __fput() involves nothing
that could wait on the caller.

Note for LTS backports: Kernels before v6.6 need the __fput_sync()
call guarded by current->flags & PF_KTHREAD, with a plain fput()
otherwise.

Fixes: 4a9d4b024a31 ("switch fput to task_work_add")
Cc: stable@vger.kernel.org # see above, needs adjustments for < v6.2
Reported-by: Danny Pidutti <danny_pidutti@hotmail.com>
Closes: https://lore.kernel.org/linux-fsdevel/DS4PR04MB9846BA3C16BC5ACED8B589228D952@DS4PR04MB9846.namprd04.prod.outlook.com/
Tested-by: Danny Pidutti <danny@lightningiq.io>
Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>
Signed-off-by: Chuck Lever <cel@kernel.org>
Link: https://patch.msgid.link/20261008140903.2784-1-cel@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ jiawen: Guard __fput_sync() with PF_KTHREAD as required in 6.1. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
v2:
  Resend through git send-email after v1 arrived with wrapped
  patch lines. The diff and commit-message body are unchanged.
  Restore the exact upstream title in the subject.
v1: https://lore.kernel.org/r/nh-c58308a1-524a-432f-ad8b-7e2696f7094a@google.com

Backport validation: A 6.1.196 QEMU probe called get_name() from a kthread
and observed the final __fput() before return after the fix. It did not
measure NFSD slab growth under sustained load.

 fs/exportfs/expfs.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/exportfs/expfs.c b/fs/exportfs/expfs.c
index 3204bd33e4e8..2ebdf2cc26ca 100644
--- a/fs/exportfs/expfs.c
+++ b/fs/exportfs/expfs.c
@@ -337,7 +337,14 @@ static int get_name(const struct path *path, char *name, struct dentry *child)
 	}
 
 out_close:
-	fput(file);
+	/*
+	 * @file is the read-only directory opened above, so __fput()
+	 * cannot block on anything the caller holds.
+	 */
+	if (current->flags & PF_KTHREAD)
+		__fput_sync(file);
+	else
+		fput(file);
 out:
 	return error;
 }

