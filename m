Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045332;
	b=rguGPUsvyJrZ87NKIZSxvE2fmL/O3YCnFNxOeDeaZ0tJ82P+X4aUocfJh4LX4z4vW9BG
	 VvknnyNzQ+Kfg9Dexs8FRHRZuRLiXVFyH3gF/zuJ1m6KOiGIV2vBdyGr7ind5NpQyMLuk
	 LNepKYUDFhuMNr86Pc9mkYlozLsfLHKsb3ccvvegmvDOTzkTGBALC78f5YELzSDJ2w5Xv
	 Vi68p/D0oAmYiigzHY7tmohGSWboSbQdZrn6RZVgXcE2DDP7hShAG3PXsIQAXjJRYF/d+
	 V8AzFPyu16EgMVJhBuCz21BJXRiSEi216nIaapf5mCTPFks+akX9ZCGiY1RrSejdRVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MXHE4NnGUMz1FjChxpwON3iZVZiLq1Z9CU0AKeY/ibw=;
	b=xh5aJyINsCDO8JNb1BPaiyJajEwUn1JRnvvteaAda4Bb9B5E1K6TFK5HF/l5wWdGjaKn
	 e9KuOaI5KzfWdJhtEAmfraLl9mkOp4A9LNAugwQk8Qh7Z+F4/kPEzs5nLyLeboZpjN2zo
	 knfZm3+9roNcXTh5Vudr8LDoW5cVWWW0XyBPiOMVZf/XeXhNA4iX604wz7tIIw+4oIVR0
	 /dYy2IHRy9k+dB2IB0xcSLRE/fdX4dHs8hPYOHmBm8SL9d7mgyDuzjXpleRNZBxDWmwqO
	 H5ZQ0DPtRj4inCum1/xiyKj3EXvHBbVI6VV8qgZHMDgabMWVBzf+VoV6E97UgivbpwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAO10vnW;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC2F606A336
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC2F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAO10vnW
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2784848c88.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045331; x=1798650131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MXHE4NnGUMz1FjChxpwON3iZVZiLq1Z9CU0AKeY/ibw=;
        b=FAO10vnWMe+HXEz7b24IrXJVmMANsjPV7Zksmr6qmku8w8lYPUpq1QNAC4cBmvbkMa
         I3Oy9E6gP4r/cJxJknWSDAR8X+MRwWZlVcrup8q0q/m9VQF34BNpwPtmENGeyZdY9ZHM
         43MP8XswDaRJrFVePD7g7QsIeK8QKMF4rMjEalL01hyT2AOMU1xDMkYW3j2y8S+8JCMS
         5AW6CzJpxJTJpSsDMesK5tbHa+5LinHi1nghi+3i5bxqIhxghxCnIXi3Pn/VtiuMxQkS
         5naN4fN+iUOuD3zDdXGqW4ODTpIhojoOlqiE+OBjVFmHN1zyI5IHkbZMTPsYJe5hPrGu
         MIIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045331; x=1798650131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXHE4NnGUMz1FjChxpwON3iZVZiLq1Z9CU0AKeY/ibw=;
        b=aqWq0Hf8x8s8JaQPCq3EBasBg2XsmfLJv6iQ9oWY5hITp1F+PFY7nZF+iwm1Kel1WE
         CHbFW5BiYxRkbU5Ul18spq9Vi/hVNMlMbNdIZiW0OYHfUdDG/BwJkbC8kaJ+p4pBLLBk
         UmV+br20IufmbJUMfU6U1aN9mNmxXOri7We3PBE96UnFSocrrjogCHvXGj1ahCNLxmoy
         e2qRXe2teywSrOi4YWyvbS/HxVoY2QVLD9NDQn7LF6kOxLcHpmHkkFDEI6aoOg5Vi2vK
         mF/bL3k8bLaNXm/nPthpj9bc4aQHURkDl2Wy20mlsylbkrZQ4EZNW4o1e4bW91yMcXu/
         7QHw==
X-Gm-Message-State: AB4q+uE4njy7VdOHUKtfwi6f9pZd7Or9H8NRYNuTgqQQbmTUbfaZtXS2
	UDEzACnJfciVsV9TAWov9l/8IA78djAm/DkNcN9X6WPXGIeSg4UZEcb2
X-Gm-Gg: AZFdTZdaEFpNPc0a1FVQ6wCVbi694HZSxm0vmA0BmiOMk6BVh5hUGau1EfSQtMy//JD
	ZWhqKzDaFU1YiH2ucaYwo4AsCqXlkt7G9trW39UNMomQixK/TkWICaZBFF0BSK4Ge8nvOQLcQUS
	BiP/eGmK/63AA99bmptvw/JLTNyx40pz+3ZQyb3X9RUbJ4S0n3BAlPKmDldNPc/hq1Xy4ScNy3y
	ZY7pZTe3Igw7oV4r/pdk81t3rBMl0q4/AVd4y6n6fYblVFMWvBEfXnJ4oU4+8MXRU+d8TXrfbSj
	x1mNl/BUjwxlHlyP88TN/ltiBEmaStzXynutkxjeIDby7ZaQCmdcWKIv8SvynTXrCKuLCLcTBT8
	GZvDLJhmemWUvaEh/6DpJEbWF3wZaOERseK6yXdSmJKex5MgN3kpKqSE4U0Cn/uILa+7TMU6kIU
	XtKCttPjV7GbQYjtCD134rT6JuwZ5ZsCb5+ZHzaOLGPfm36I1EgTfsAyT2wFzdnQhBwFLuQkNAd
	Tsw1tClY52DtZOOXmZ94wwFa5Li8jnl2G3j+CEBvyKqrVZmPWo4HLxO0Sq4fCsUz+7sn0tB2360
	5d5GKixh/q6kGU9NlLQR1g+dDBcj4+8vobgxxv0RGjCkyG8IjZUOnBadpTObkvF9kH8Kg7H0+JI
	O6laNWXHbN8OzX7A=
X-Received: by 2002:a05:701a:cbdb:20b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c9b8f0ccf4mr5658973c88.17.1798045330644;
        Wed, 23 Dec 2026 09:02:10 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm41530175c88.12.2026.12.23.09.02.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:10 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] xfs: dispatch zoned write completions from the ioend
Date: Thu, 24 Dec 2026 01:02:07 +0800
Message-ID: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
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

xfs_end_ioend_work() decides whether to use the zoned completion path
by re-reading XFS_XFLAG_REALTIME from the inode.  A zoned buffered
write drops its delalloc extents when submitted, before the real extent
is recorded at completion, so xfs_inode_has_filedata() can be false and
userspace can clear FS_XFLAG_REALTIME while the write is in flight.  The
ioend then takes the non-zoned path, losing the write and leaking the
open zone reference.

The zoned submission path is the only one that sets ioend->io_private,
so dispatch on that value instead.  Also reject changing the realtime
flag on a zoned inode while a cached open zone indicates outstanding
zoned I/O.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 10 ++++++++++
 fs/xfs/xfs_ioend.c |  2 +-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ea40d7e 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -562,6 +562,16 @@ xfs_ioctl_setattr_xflags(
 		if (xfs_inode_has_filedata(ip))
 			return -EINVAL;
 
+		/*
+		 * Zoned writes drop their delalloc extents on submission,
+		 * before the written extent is recorded on completion, so
+		 * xfs_inode_has_filedata() can be false while the write is
+		 * in flight.  The cached open zone keeps the inode tied to
+		 * the zoned device while I/O is outstanding.
+		 */
+		if (xfs_has_zoned(mp) && READ_ONCE(VFS_I(ip)->i_private))
+			return -EINVAL;
+
 		/*
 		 * If S_DAX is enabled on this file, we can only switch the
 		 * device if both support fsdax, and the zoned code does not.
diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
index 900e959..03c6ec3 100644
--- a/fs/xfs/xfs_ioend.c
+++ b/fs/xfs/xfs_ioend.c
@@ -284,7 +284,7 @@ xfs_end_io(
 			io_list))) {
 		list_del_init(&ioend->io_list);
 		iomap_ioend_try_merge(ioend, &tmp);
-		if (xfs_is_zoned_inode(ip))
+		if (ioend->io_private)
 			xfs_end_ioend_write_zoned(ioend);
 		else
 			xfs_end_ioend_write(ioend);
-- 
2.50.1 (Apple Git-155)

