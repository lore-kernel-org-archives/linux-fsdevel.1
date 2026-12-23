Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048766;
	b=QPq3vhXLFdmvjeNGGEDHQK2tneBq9ImugjKEkZJzWGxTw/jxQ/EaK0dU83zz2bvuZM2C
	 Ui0uJadh6aAw6Yu1wYxtcKbAjn2K/DI5zmq1e9Ma0Ghis+P3Ga1p/rd2IfQ+5PrxRB2TB
	 4vTmoD8HJxIyrQmclekrIxQ2OicIV/v3EuErqhxL3Lt7uqJqNX1RD5hbbFBTCHBwPGCgf
	 yg9voP8mnkW7dUzc+LiGbiLLdMLmQzw7W2IwWQQhBG0Ln/HmZawo8T/py0h5M4KwlG3Tz
	 ohWZLQevsqgUDnK6W4pIuu6hz9j/C7TN7JfN4TEmts7DjfgvJ76a/aMaiFMF4O1BXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LMusWRsivHD03eojSAviqlsweyvGkTlnbUoKVMB/OMM=;
	b=gXg7N5iI2q50lS1S4YBl1GvDBfOZpjX3OJJluZinpFdUYw8R4R1/TGBS+6pTV/XN1GCh
	 wtfaLrSXhxpEXcFiGzjLlUYm4FY5sziTtSLBVMkhEBTkXsPnjt9jP1zCzOmdAeDHpO58W
	 tYC3183gpWoqRIP15lSUsEPwuZHs9vq6n/PJm77cVwamV1B16/l3zt5PpfdObThWhXBw4
	 CwaiwupN+E5iwYZMSvahlYEPsyjTlj7iMlf+9njjZdkoWv8gOhuxXCql3cYgR7vtMayda
	 rkMSj1sXkBLs13YTlqULmBNLfxWFWnUvvGVxA2SJwJf1SPkBjbeFT6tA01AruBKbFiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8fx78ka;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD90606A33D
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD90606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8fx78ka
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3700246eec.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048766; x=1798653566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LMusWRsivHD03eojSAviqlsweyvGkTlnbUoKVMB/OMM=;
        b=R8fx78kaGB6vI80Qr01ByHLYnS1KkxGQhTANNg9X94lLA3Jfo0wf1GxIVqx4+nykQl
         tv7xmrna8uUdfqn0MFVudgd0N9sQ3ROk1LQoJHZtERd7czYjYxnsZ2F+1Q9qMoCGET4t
         /rVMZsZ2w2HKHk6ra8ch1x6pXxXM0REKDoFX1yPO+KSd5JGHhnJ7LygHlIyNVV7AwBwo
         ZpfOlwiGhjXW1pOfhNJeHMKwDkOF2dNgXgSDcrb3E1UnNhi0Yx00cFZG0+/+xblzXG+Z
         ifcAgEentKBTuYIZ/PwbiFIxw+dbZHdrGiTqmcG3nyrhRRrKGZ0DFQYFSSgSkPHio1uG
         q3Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048766; x=1798653566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMusWRsivHD03eojSAviqlsweyvGkTlnbUoKVMB/OMM=;
        b=GOJzSJurhYGXNlBMbAWWbegPcgIaJQy2E2TBlkE1RAnP3uSo2OnRccu0m3nhE86Ojr
         3O0KduKHTEeP12heUETZysBXvKcdjncmlHdwQpYcj0EXTzyJ5gHIOY66apFdfiDFtsNV
         +D5zurUoz94pHajoXOp/gtTBMc5y5OwUhZDUBSPOnjp+8WCBXP6c6o1gqiRsrDZ+FxPp
         wFNnC3quQ/Z9Sjl2r1gY4UqP9mg3vuS7OY8lhNxYHW/MBecjUKdQvmQDyr8kW/+8Sj9f
         nlq3YAAG9zIyJiDSkhbsJMZsyjvOzMwV24jolz0W58+g00eqrsmuQcN16F7pznMhbI43
         ubbg==
X-Gm-Message-State: AB4q+uEC/36gsFrNbq5cj1tkRrMFGwm3/zBOjY4TiuYSxGOBXGugi3gs
	oPbHc3b3Ov1sevnPFja9N/HCYBF3FUwJqlzwgGt7/mzg+ETnh+ygh8p9
X-Gm-Gg: AZFdTZeMu8t4h+nlt3R2nBRqEGUssbgfJRcHd0VxFRcvpki82xK5Ml0cvHBsUbtjnGV
	vcu8HvUQGE9dMCDAkXNTv/X5Ko0rUA0EGD+nNRI1R2ZcIo5Mo1Ku42szfv6dWRsW3I8Lk1zTQGs
	jDhTtUgGW/2F9FEaH5z2UUpxT7qYo1v669/+GgiYYR/YSYuzDaVhc3Tro9EJ2V0hwfR6pPGUhJC
	ga6KvX7IXy70NQiDGGk6P5DZDywogJtL1yr82jzp7hBdXANUyjNhmH31oEaTZImCCRiLjUiO9Y/
	0F07S/rPIlmkxAFIy50qI7RludmnT2I6jAxlyHAk9TB2SW6Jkf89Jc3MTfJusGKuf8XDIhj3PEu
	y2IsCf7Ur/MBar0dllXmEqgjiMCH6pjKLuEzCx6dh4+D0jSE0jKOr21vti7wEcAFzsbinwvH8GE
	rQPIhoLWLV8wlfZ1a3YCKBhFdfNx2PPitNmT+PNh1GfkRTHspkQ2y+6GNYXjrCDYtGwb7qGk76O
	bAJTlbJvZ6qT0DKd5BVqIgoh/5//SMII+Wda26x4khIG+5SQToKuy4NOhHwSRSXVDu+rTAYR1FZ
	EC7VEXFm6XK2RjS31+M8UabvSTkWgu35agbd2tvmgf3BPIli36T8Z7Bw2LsW7mFuTvmekbnScaJ
	sQ9po3tsADhJMrRo=
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr7397230eec.4.1798048765556;
        Wed, 23 Dec 2026 09:59:25 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm46524603eec.26.2026.12.23.09.59.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:25 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] xfs: drain zoned writes before realtime flag changes
Date: Thu, 24 Dec 2026 01:59:22 +0800
Message-ID: <20261223175922.94711-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

xfs_fileattr_set() checks xfs_inode_has_filedata() to decide whether
the realtime flag can be changed.  Zoned buffered writes drop their
delalloc extents on submission and only record the real extent on
completion, so xfs_inode_has_filedata() can be false and userspace can
clear FS_XFLAG_REALTIME while the write is in flight.  The zoned ioend
then completes through xfs_end_ioend_write_zoned() on an inode that is
no longer realtime, or takes the non-zoned completion path and loses
the write and the open zone reference.

On a zoned filesystem, drain buffered writeback while holding the inode
lock and MMAPLOCK before changing the realtime flag.  This waits for
all in-flight zoned ioends to record their extents and blocks new page
faults before xfs_ioctl_setattr_xflags() checks the inode.  Empty files
can clear the flag once their data is drained.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ded56cc 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -815,6 +815,22 @@ xfs_fileattr_set(
 	if (isreg)
 		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
 
+	/*
+	 * Zoned writes drop their delalloc extents when submitted and only
+	 * record the real extent on completion, so xfs_inode_has_filedata()
+	 * can be false while zoned I/O is still in flight.  The VFS already
+	 * holds the inode lock across fileattr_set, and the MMAPLOCK blocks
+	 * new page faults, so drain buffered writeback here to let all
+	 * in-flight zoned ioends finish before checking the flag below.
+	 */
+	if (isreg && fa->fsx_valid && xfs_has_zoned(mp) &&
+	    (!!(fa->fsx_xflags & FS_XFLAG_REALTIME) !=
+	     XFS_IS_REALTIME_INODE(ip))) {
+		error = filemap_write_and_wait(VFS_I(ip)->i_mapping);
+		if (error)
+			goto error_unlock;
+	}
+
 	tp = xfs_ioctl_setattr_get_trans(ip, pdqp);
 	if (IS_ERR(tp)) {
 		error = PTR_ERR(tp);
-- 
2.50.1 (Apple Git-155)

