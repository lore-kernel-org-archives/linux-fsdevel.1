Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798895924;
	b=rX3b7w04KEnI7EmMEU4xgXebgVc3VzdRNnc2gA8hJnBx7MYQpM4DXuZtY+emNZR1FJ8G
	 2Sd0J133Tp3wApXgJf6E5CfQOSoZS7yqWKibJ0fIEFmOZUhWnp4TWKtR0cXDmJOqliftb
	 Em2LEvFDZVHncoM2jkVk93BgrITYW4bQJVoTKI+Xxhz+d/JAaVdm+h/VeAjIRXRpiLzR5
	 o37hk3VYv5w+Rz5UgbXGbCKfE6116qiNTqxshQQGmQ57XvEhv5N4R3YHVDAri8dILKdoC
	 h4fIK5I3Zg4wwb1S/ih7PTSA4hEH1SAUzpv615ZqtxB//tg4DBTy+G/jeC3a9d+NMeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895924;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y7T020u4h074JDqGQ5RBtkVYF+MgxH8HcahYDtyKgKo=;
	b=ZOlX8U4x2KanQR/rPJO1RO+EBVbq6gnJpHQuJFHbMI5cwqqQv/XjJcGqbV26XrSapcGU
	 CDzAlG+nPrOHaPwPFh4E0tNoDa4N/X/jd0j0YrHcKvnQj8VBJ+mDsjpJm2HwNfImb+kUT
	 mXqvtdy1CbIBlatmzkOH+F+23Eg3TLBI8+yNj5PdbudaYpHzZ+n4s5qKTc+zmwh98S0WT
	 r/CrzxsCONcKn/ffy2PHlOT9GTDdcIpDGy91TU0qtLY8jrSPcB9U1RwPzqLL8IdaZOcyK
	 HMPF/vX5WvKrNV8ezpvK/XLu5h4rvhV5lpB4YGN/I0KhOGu72dy+k/pNEyx1KmBiqOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKSuadrp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2206F606A696;
	Sat,  2 Jan 2027 13:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKSuadrp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798895924;
	b=fluep2sawzQD9I97cEWnG6Z7uZaHh3HptxctsO04hVOa4vu3dXpF7UbRX4IQC0CjJlY8
	 yFzIEMED8HDCUVNvxM8frZW0q+YnKKRUlXVRaFRHWYIe/9VQ7+phFilQAfBwAbzm5yZC9
	 XvttcmvLn15DCHuMRTL5zQMCtaOU7Nd9aKSgFFRyAePRRrLspQgJcdtEHtaspr70K2F0g
	 Iuy/lKL3mMW7znctlBRgv3rAachTKnc+szdlU2mgB1/9dNsJ887mJIrFZv+I4HkMy9Mxt
	 gTWAspr26/QC+9NvCTc0aqmoZuSiASA305RL/5zPIsxv0tQK+hYjT76z8yVWKUpaQjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798895924;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y7T020u4h074JDqGQ5RBtkVYF+MgxH8HcahYDtyKgKo=;
	b=0rpFrLBRqibcPcCTwUiCuR2JKHm6/eJnKvavPXLrazqQXiJ2YlboAMJR2+55D9EuIMoo
	 ueWCY07uHGBPUf5BPVKZrujFlSkt7JrQ9p1mrHT6JhMc69j6bzDYUzTWUxS5pyFlbnZKM
	 hLJ4qBGeFCNHGWXv3ry3tuPC3DKH1CrGegE9cvBrWagvoMmblv4heIKqEfn/O8AWOaX3e
	 LNI8vzN1yBcDvecRBvwgzNaCfYRYXivKtFxKUzPvJGMjHx2alWMyUaSLEDJiWJ1bFPcfp
	 AMBCvXMcBcB/mkeX3jpzS5Tsn6upYTv48loyu0w0G+ljQj+NehdGlorP5HUY6NekCiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 105691F00A01;
	Sat,  2 Jan 2027 13:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895923;
	bh=y7T020u4h074JDqGQ5RBtkVYF+MgxH8HcahYDtyKgKo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KKSuadrp1HWU6fZmSXVtAh/eK+FXRdSgHSg/1KXes6dsC0MueCwvMYBr9e+nPEv/h
	 j/CLpb5YIydc0YjSDpxpCGXtnavF76rhewWan/L0m3/erOdQ4ZDZpqLuv9Ryb/u9/M
	 ZQkPgYZ6IzcrSsq+JaNELGhH0PHPx1+50g3ARdrbm7cw1kLCK6M5fGHm17JxSSuNXd
	 g11mBlkg+hsve7MuYoZ3SqncGeSttnQYkBgGEs+QehontsqiZYRq7zzWS7eRZI5jp5
	 B/ZXov97l/fsB0VqjzTmFMtC+bt+0cwNmro+6Bwff9Ug6YNiyZHHSYenOmAnm+P9A0
	 ndK/FWHEPf+1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95887595C5;
	Sat,  2 Jan 2027 13:18:42 +0000 (UTC)
From: Thomas Meng via B4 Relay <devnull+txm20.cantab.ac.uk@kernel.org>
Date: Sat, 02 Jan 2027 13:18:41 +0000
Subject: [PATCH 9/9] xfs: don't cancel CoW extents that direct I/O might be
 writing to
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-xfs-cow-freed-blocks-v1-9-19cd3a306c5c@cantab.ac.uk>
References: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
In-Reply-To: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 John Garry <john.garry@linux.dev>, Eddie Susalla <ejsusalla@gmail.com>, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Willy Tarreau <w@1wt.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798895918; l=1876;
 i=txm20@cantab.ac.uk; s=xfs-series; h=from:subject:message-id;
 bh=5U0uqUDylRGUsLnNLJ0XlFTDQDL/4Ynrpsz3bR6/hls=;
 b=hILDdtn0wILHiru8uKOOisopOtUoiHEt19qoCHiueRcIZHsNUjraDWHAnr4XXYaR2GJAXxHeV
 CK1gis4Gj+1BNYwWrfvWOuYt89uNbvhgSQWqoNyY5P+e3N1hm7PmuqQ
X-Developer-Key: i=txm20@cantab.ac.uk; a=ed25519;
 pk=o3aPPy28tuG4WyITSANXyCc/wwDcWQ5hSlgPJwdntVk=
X-Endpoint-Received: by B4 Relay for txm20@cantab.ac.uk/xfs-series with
 auth_id=2094
X-Original-From: Thomas Meng <txm20@cantab.ac.uk>
Reply-To: txm20@cantab.ac.uk
Content-Transfer-Encoding: 7bit

From: Thomas Meng <txm20@cantab.ac.uk>

If writeback to the CoW fork fails, xfs_end_ioend_write() removes the
staging extents in its range and frees their blocks. But a direct write to
the same range uses the same staging extents, and can still be in flight.
It then writes to blocks that don't belong to the file any more.

So only cancel staging extents that have been converted to written if there
is no direct I/O in flight. Direct I/O is counted in i_dio_count before it
looks up its blocks under the ILOCK, so it is enough to check that with the
ILOCK held. All other callers that cancel such extents have waited for
direct I/O before, or there can't be any.

Extents that stay are like those that a failed direct write leaves behind:
the next write to the range uses them, or they are freed with the inode.

Fixes: 787eb485509f ("xfs: fix and streamline error handling in xfs_end_io")
Cc: <stable@vger.kernel.org> # v4.11
Signed-off-by: Thomas Meng <txm20@cantab.ac.uk>
---
 fs/xfs/xfs_reflink.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 7c922e065..74ea807b0 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -873,6 +873,16 @@ xfs_reflink_cancel_cow_range(
 	xfs_ilock(ip, XFS_ILOCK_EXCL);
 	xfs_trans_ijoin(tp, ip, 0);
 
+	/*
+	 * Direct writes that are in flight can be writing to extents that have
+	 * been converted already, so keep these.  All direct I/O is counted
+	 * before it looks up its blocks under the ILOCK.  This only happens
+	 * when writeback has failed: all other callers that cancel real extents
+	 * have waited for direct I/O before.
+	 */
+	if (atomic_read(&VFS_I(ip)->i_dio_count))
+		cancel_real = false;
+
 	/* Scrape out the old CoW reservations */
 	error = xfs_reflink_cancel_cow_blocks(ip, &tp, offset_fsb, end_fsb,
 			cancel_real);

-- 
2.51.0


