Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078411;
	b=lvUkqv5wqPGd6Tb7P8Sgwi71n+BflusvMqke3pwT8ypVBWMks1BjhX3+/ZsJ37Wo7634
	 Rn4ePwaJelW9CB3gu/Z501ubjylz+zTZOfgKtBW1xOxMnB2RAa98retHaRM072q8W36uB
	 huXqouxVaq2Kvj0omlSuccRcb+VKiZ/B5l6H9ys9XYoNUENiteeVOR9UGeFoDkZX7wzZC
	 xhMfH3AYWJVqZOcg22WzHqx8HHc3vPyVarDYY5TVQn1+TcwDrEc9lr9Bz9lcikTRnYaF1
	 rN9XkNxkdYHH1qjbd42oCJRvM4W39Q8AwyrdfM1YSZtypLw3UHJmIlRg9TikI2tRHWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fneJohRJPXtlnrveK6+jI0wAcYVzoU9WqWCSqab0FSs=;
	b=pZokNkGzPObol2ALTh59V+mPLzPtaY1gVUMvcN4qIxzzvQWlaMg6ur5qFGodGd27yWJP
	 lsJ7e4MJIPR3mn8mUrhbG1KlB8kSHc05Q5qola1/Bk2T1+LXYSrxY0sFM/i+57s8VpUaH
	 SBa/jH7SHZrsOuJmKHYkY2cLP6XGbvCfdkQKhf1/29+1Bqv/NkztIMoaZhp5BB3je8T0+
	 4D28XUT+KQOsTqIdxTR24YZxmaG1RObkZuyAQXDgM9AK1BP/cZ9iCjpDU3vYONBCmmV/K
	 6EuqvdkvJUBl7HAOlTJTtTP5nUzf0Y4LgGE0LnSfJXrzfRwGJjiA72/FbYxnmeTmMPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE06RKxZ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63686606A336
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 02:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63686606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE06RKxZ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso3985378eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 18:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078410; x=1798683210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fneJohRJPXtlnrveK6+jI0wAcYVzoU9WqWCSqab0FSs=;
        b=iE06RKxZtbskuLNYwlIy3oTRc1UDk3g0F8nomXxuTVM8Goy9d3QdWPpLCZaQIzviUm
         2zgCfrZzdutYl2/R70R7b95uLxcVRpPU+vME9J+l45Ytqf+vD3hIhB3mni/zsxkNNju9
         LRr11U8YirrJHRr4zx6xhPxN1Dsda9ADzU8w0F+sSikcZr3Row7mPhfOOnpgWsYct2CQ
         r/9HFP7oaIsed6vX1mRZY8EvcgLKvHUWkkWW5/U2EFD5a1/vpqLdFh9V0Y0tXQKAlANL
         Ei3MhCgRwICy3hpK2ZIO86TAjS1GPSnWZk4cvzK3qDDouMx3jjUz4M19g9RtVLJqPn5P
         ntiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078410; x=1798683210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fneJohRJPXtlnrveK6+jI0wAcYVzoU9WqWCSqab0FSs=;
        b=MiGRuBzfW0R8LuPB72m+rlptvqaAF+A2Kd7BV8r1APiZqjYRyw7+9g1vKaXWwgEp/u
         IoUDeirfC3pnEqsPf1j/A751UmtXiEIGkvaM0A6hn7mcLIjSCeQylYPhquAoHXI1bCwb
         oa9PSyZgU+zIHyykJY3vus2u4CUgmPrYQ3T+NFGm89LU/KqJ84ugKpc6TEQc9IXR8HQG
         O9XCRuQ06LnChby+DK9G5xzrS+AZ/9v7W28fiTt59xHKkxGI7qsg1j7bgreIcZPkJuoc
         gobxsBdDW5i/H6UdXtVW1k5dyKFsmzphOn5duhFvuaN72M+s3PoZIRrVQ85FJ+0G4bv/
         08mA==
X-Gm-Message-State: AB4q+uEjSllW4LW3WYr6Sj4ot7XT60VPyDj9RyXLUMGit9x7aFkuFv01
	ANFG4KK/DZ+a4Ico3VxtPyCPnZxhxFKBNmap8YbOVDtUqAhLTlVsdLTs
X-Gm-Gg: AZFdTZeSKLR0KLca0EBT4G+5p8H7w0SwywmgoMemDDxIfG+gLXqCqz9QFkd9KfRYps5
	i2jqAPjqQ+n7OnssFaw3BvXvckKEmldv5zpX39Ij24NTHwsdkNxUX1CEYIPzJ75Q1NqKWpX+8H3
	7mZa5RB0wnORSScuXqM1hJkmU41fq8Mkh+T2h3or2geLyljmohYVoeBE+wUj9RqgYxBIqHXvG4U
	RoTl3u2t7J0BFCzz0/TayuZFp3nbnmFBbx62YiMZKDfc8XWWMZcLqSBKnxK53YDrJ6hKYwUNNK2
	v6NrERLsHrL9kPSqNKeFbeFjwrEVC0ECphYufJa+Qic5IP50kvLJHOR/RZ9aBqtRX9LySNjnVU8
	ipDiYXAaanibpXV3vmPddsSs4/pQEwX9fhprLnhLbDtxXzSAGOS7I5Mx2/atWUPkhvDQosPPDa1
	etTB/XGulNznhXF5HOfGAZ/3NhVPHZWBUXT9NPxhWozWcw+CArJNm9MT06+dTfUCsqOfcuAE6k7
	tI4Sxpsw6sPNLShkZNJ7/i+me75nZ/YB2OvtH8uUjccz/s/1HD96wLHy7MKHVTeB294bRN2bWQ9
	/IQ0vmvHSt8dzXPN8RWvbvIy6Dhs/hX5n9qNTTxqEbycISfUq9RMd3PoDJhK5hoMKsU5+43gil5
	OkInF+b4Krpt1Sz4=
X-Received: by 2002:a05:7300:6da2:b0:38d:d75:c300 with SMTP id 5a478bee46e88-38d0d75ce71mr5264255eec.32.1798078410335;
        Wed, 23 Dec 2026 18:13:30 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm57846101eec.24.2026.12.23.18.13.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:13:30 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] xfs: prevent realtime flag changes while zoned writes are in flight
Date: Thu, 24 Dec 2026 10:13:25 +0800
Message-ID: <20261224021325.57820-1-zhuruofan.zrf@alibaba-inc.com>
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
the realtime flag can be changed.  Zoned writes drop their delalloc
extents on submission and only record the real extent on completion, so
xfs_inode_has_filedata() can be false and userspace can clear
FS_XFLAG_REALTIME while the write is in flight.  The zoned ioend then
completes through xfs_end_ioend_write_zoned() on an inode that is no
longer realtime, or takes the non-zoned completion path and loses the
write and the open zone reference.

Fix this without starting or waiting for buffered writeback under the
inode lock and MMAPLOCK, which can deadlock with zoned GC that needs
those locks to free zones.  Wait for in-flight direct I/O when clearing
the realtime flag on a zoned inode with no extents, and in
xfs_ioctl_setattr_xflags() reject the flag change under XFS_ILOCK_EXCL
while the mapping still has pages under writeback.  Once writeback has
finished, the real extent is recorded or will make the existing
filedata check reject the change.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ff7679f 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -562,6 +562,17 @@ xfs_ioctl_setattr_xflags(
 		if (xfs_inode_has_filedata(ip))
 			return -EINVAL;
 
+		/*
+		 * Zoned writeback drops the delalloc extent before submitting
+		 * the bio and records the real extent only on completion.
+		 * Refuse the realtime flag change while buffered writeback
+		 * for this inode is still in flight.
+		 */
+		if (xfs_is_zoned_inode(ip) &&
+		    mapping_tagged(VFS_I(ip)->i_mapping,
+				   PAGECACHE_TAG_WRITEBACK))
+			return -EINVAL;
+
 		/*
 		 * If S_DAX is enabled on this file, we can only switch the
 		 * device if both support fsdax, and the zoned code does not.
@@ -815,6 +826,25 @@ xfs_fileattr_set(
 	if (isreg)
 		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
 
+	/*
+	 * Zoned direct I/O submits writes during submission and records the
+	 * real extent only on completion, so xfs_inode_has_filedata() can be
+	 * false while direct I/O is still in flight.  When clearing the
+	 * realtime flag on a zoned inode, wait for in-flight direct I/O
+	 * before checking the flag below.  Buffered writeback is checked
+	 * under XFS_ILOCK_EXCL in xfs_ioctl_setattr_xflags().
+	 */
+	if (isreg && fa->fsx_valid && xfs_is_zoned_inode(ip) &&
+	    !(fa->fsx_xflags & FS_XFLAG_REALTIME)) {
+		bool wait_dio;
+
+		xfs_ilock(ip, XFS_ILOCK_SHARED);
+		wait_dio = !ip->i_df.if_nextents;
+		xfs_iunlock(ip, XFS_ILOCK_SHARED);
+		if (wait_dio)
+			inode_dio_wait(VFS_I(ip));
+	}
+
 	tp = xfs_ioctl_setattr_get_trans(ip, pdqp);
 	if (IS_ERR(tp)) {
 		error = PTR_ERR(tp);
-- 
2.50.1 (Apple Git-155)

