Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081212;
	b=DbYynqC/kLTJd09MMZOfgUKgDiNODIN3YykkEkuRT8Imc8gAUXusR1Gnzqxh+rwhm/6Q
	 710O6jlVMPBa/N29+2++rk4iju14hMCLVv0OVAIE1A/dokuezzi7lmVP0TpHfBMS17/Bl
	 NcdPkBnzXWVYK0fdALAQMyTDKN13yTiXRtnPJBrIDVU0qek+hddl9v8F8GhxnkGisnXjG
	 g6CuXqQGRqea+zoXne8qMPb0QkicjU1O5CMMUXt8BcLOB5KfhtwvavKi2T1MRLoKqAdau
	 OZZxSOfRKkZF8QMvdFUphgw9jlNFJ7Dx7+efydAD/KWwv3f1xCuZg/74gOMFeyWpxDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C7ZVa1j85RYgSa4eyNbVPQ+gHyfL5UPm+h15/mtlxxM=;
	b=ZjT8MXL7djsnf1FFq+jC9os7E9F6YpEugm9N5SoBKSihshD1P2GamgHSlHFWbbZ8M4o2
	 m4w8Hn6dxLOj4Zx42KjvrBwCkt+vaePi9x7qn/2n/r+Vojenib7o1Aw6EBrMgP9d9FE/u
	 5aIs3dGfYNfCXD25vPVoFrq323+9FffuvegonIwcslPkG9N1MYPfjJLJfQHwKGFjBqME0
	 q5ujRj5IfVu5sMivBOjUKxnWCPvUAqPLUUNBRh9HQRYkKTHfq/ZQYmAU6eguZZ6sMTzu+
	 /NyECY9YTwTY0m80UVGj3qvf/R1qYbjKaGfjI6IAL41pGWVnVSBMFwHB4dT3GE0ZdCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y32ez10g;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B809606A339
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 03:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B809606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y32ez10g
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2486769eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 19:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081211; x=1798686011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C7ZVa1j85RYgSa4eyNbVPQ+gHyfL5UPm+h15/mtlxxM=;
        b=Y32ez10gDnywPKhINDRTPiOa1dhl/wBUYHZZ/VR74k4T99RAXNJ5Tkf0empRIQplpJ
         0w7lJT3jG1Sroz3dP+rXK5GzO79Vbp/Xxb/Ua7Ya7zNImiy7rPsZM/9VxmiG1TDhWOPU
         HWRc/BagbiwcqH65tQJ2HwTO/vDv2nmOjIlh5aD4rldJZmmNaSsHHkZ8JozEPuNOiVHa
         9sRF9FLYhBv3wgB0gSfRWAFMqlBWYRqW7sQLaEKqJx3T7OKgx1Cd3wd49DKbFs9J5AFS
         7iL1enESir7aQe9T5cX/IvBNlT5J8x8tOjRPtsBvV45KiDcguU2XaVSEyEkXXYylvBz+
         COsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081211; x=1798686011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C7ZVa1j85RYgSa4eyNbVPQ+gHyfL5UPm+h15/mtlxxM=;
        b=EaaULJn/dzyFl6z+LE8SA45Jh8BD+TznYSbi5oPNDV0sKPh43bGTZAFn/78Jy20gcR
         5a7S3YHBAftzHK+s15A+3AWoDyo/nv5XFF3xElwsWso5miRDWlvImglb+OuVHni1c5fg
         3qOZIQf7FZS6tJW8Ix6sPS8SKbshICYo6KUVH4DPd314IsM2imclVt8rOSRFt+ba6wx9
         +pNL1LP8+4T0Mr6oNMVQq6E+54lRpahyq2h8ojIsUjnkDjd3Q8Wy0WsKOvmX1G5MgLb4
         EcZavQNPUoklKDLZ65G4koo8VxyZq9Q4A21fsrQO1Ff7rzHhYduf4TMddHVfYQtAw54+
         IF5Q==
X-Gm-Message-State: AB4q+uEk5xwERKPFuwdO5Ll0njHzyPewb9tv4CT8V9EZ8YguYaSwwCN4
	6qW7OkTUyPYXPt6sHDnys8axDo/MtcgtcBL8Es8ZO8a4yRGyDlaRaW8uJHg0l0rphOHHwTNr
X-Gm-Gg: AZFdTZcWjcxqyTZdZct7TYnt0wbbt9+PTAeyOT0vj8VSwmiWu3chax9Jh1H/iMLCeVX
	dCqoawBJ5+b9ePYEiZXBZvBuDRkjb9qNA41PJT76TNSgMvPEdiRLGiDV1RHyobKo3pp4hNu1I4M
	Oh9vG1SFFMr8ghMb3gdNrPNp5l3Jj0fdG2djavWam3F9chyXYjJ4STfA5qHVNALkpWetbgQwBrz
	LSbPBHdStNO3RiBchmU2GqNf3vpTxaUF5lAps+iviCcl9pfperemqekqLb+ELZ+F7tsHAhZflgD
	n0MtLJScd1PXUtGHaYS8iA3kD6PGVB8PjFp8RA0XNTBfzG8c1aYg2N4dAe4PC3U2uKvLqJHnzCj
	KMiifsI2i8wlfFeSsWSmGeXdTbEaskAZS2Ks6ohUXi6FeA1OzHJzljJ5mn8hilhBcxR3mL6lZNQ
	mNnvD27z6F37lVe33b2C5LY2YiocVbAltnk43rijvdL/DX0AMsxiQM/VhjLPDHgEyPSKvU13fGQ
	jBhwVRGHvmLbgqEcCYOI4oUXNdYuFo0LZIL1sGnoRXiUgZKaKsnuZKFp6qNCFEJQF+ZgoGU4yZ8
	sHFCs6eOW9UsztIX47haz6xnmJTWxaMAKJsUUr3+6GOLY1IpreHRDeJJLP6vg9YXuxB2wEXMI7H
	c/AtXsCsAECV39Oj2
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr11422154eec.11.1798081210966;
        Wed, 23 Dec 2026 19:00:10 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm49954874eec.6.2026.12.23.19.00.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:00:10 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] xfs: prevent realtime flag changes while zoned writes are in flight
Date: Thu, 24 Dec 2026 11:00:06 +0800
Message-ID: <20261224030007.47168-1-zhuruofan.zrf@alibaba-inc.com>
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
extents on submission and zoned direct writes only record the real
extent on completion, so xfs_inode_has_filedata() can be false and
userspace can clear FS_XFLAG_REALTIME while a zoned write is still in
flight.  The zoned ioend then completes through
xfs_end_ioend_write_zoned() on an inode that is no longer realtime, or
takes the non-zoned completion path and loses the write and the open
zone reference.

Do not wait for writeback or direct I/O while holding the inode lock
and MMAPLOCK: doing so can deadlock with zoned GC, which needs those
locks to free zones, or with direct I/O completion invalidating
dirty page cache.  Instead, in xfs_ioctl_setattr_xflags() reject the
realtime flag change under XFS_ILOCK_EXCL while the mapping still has
pages under writeback or the inode still has direct I/O in flight.
New writes and page faults cannot start while the VFS inode lock and
MMAPLOCK are held.  Once the I/O finishes, the real extent is recorded
or will make the existing filedata check reject the change.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")
Fixes: 2e2383405824 ("xfs: implement direct writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..59427e0 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -562,6 +562,18 @@ xfs_ioctl_setattr_xflags(
 		if (xfs_inode_has_filedata(ip))
 			return -EINVAL;
 
+		/*
+		 * Zoned direct I/O submits writes before recording the real
+		 * extent, and zoned buffered writeback drops the delalloc
+		 * extent before submitting the bio.  Refuse the realtime flag
+		 * change while either kind of zoned write is still in flight.
+		 */
+		if (xfs_is_zoned_inode(ip) &&
+		    (!inode_dio_finished(VFS_I(ip)) ||
+		     mapping_tagged(VFS_I(ip)->i_mapping,
+				    PAGECACHE_TAG_WRITEBACK)))
+			return -EINVAL;
+
 		/*
 		 * If S_DAX is enabled on this file, we can only switch the
 		 * device if both support fsdax, and the zoned code does not.
-- 
2.50.1 (Apple Git-155)

