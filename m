Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798895922;
	b=la1WlBrNooltXFumsQlyBeMeqGTgx2VhFqshlk5bB5rw4PvNGxZQbfXWS6l/ubN22CI+
	 arconiEUpJ/12zV3b8UoMA3GSuRlP9Fr/NL1+1LwTC8MoeqOg07u5ZS/VgXh7LuAk5eVT
	 8I35A1kYr72ME+vE2UrYavh4QUR/GPbwiIJmFQpxnq6+r2vUl6U2BJGwaSRMVezlizNS0
	 cAyh2zTEA5iGisKFRcedPTw9ib//7vieCx5lIRPo3mVjNoDqnuoY5c3oyeInLpB355MvN
	 JVc1c/7hRhIS/lX9aOtp9Gil6sXYnC1QJinhiJx7uoOFjkkCxqx7I2HlG2k0HkwATPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aCAC+Vc0IrWzS3jJLosnqjXWCyLrWzvMpF6xjHxqnPQ=;
	b=gHZOauFqW7CV0Ff5TpNnft2OahLQdzlXx/W2w8UTwGx2y9abEx4Z+4kl+lb88PRjMbEo
	 ZNlNeFR4+cLcwcrWo04KNEnWxbBrl0leMIymk9qB67EaKqXaHmh4ZPQN0V0rIqMav3xg8
	 Nb6Lx/kQzpjzdykmKQ+NqoMO37BfQm5TZq7pHqsEJt6P4QhE9BSQ/aA7gW633XXN9NIqR
	 eCiaYOUmlWlOIcxHP2KCb07/eBO2MPVrCTx8BHp0vp4aCPFv72MwUsg5RYH2xmeU5icKF
	 XmG6CtIj25v5ncm8E7VKgepSl4TxxdjGwmcy73bqXWSz2z2Duiy/99/PIUzV46RqqKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/CMvg9A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198D6606A68E;
	Sat,  2 Jan 2027 13:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/CMvg9A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798895921;
	b=aUlYGHVjUu/ojN4jawi7YJfZW2UT0jk+QbwGj1r6AojGjrWDTTzWHhSFTWudcdmU1+bd
	 nM3XkmZFeVGRGfvka9EQGqZ+ylOvi212ImwlgvEUKhPmCVo/Zh1i49YdNurr9OcCWsmlg
	 WKgZCve94w3c+6uRP+12zLhsvr1Zv8t2aoJ4uIwH7olYZeuTkNqBdeQA0LqqQ2DPzPNNE
	 iwf8mB0C1+HXgNNOqDKxWYsONsPOgY7v7BrlfPx1TJ5kjXST1dPoypHKQbDjwQW5xpk9I
	 7G7kTB1dmq/2VpnoxYbgiJnsn1GNtIgwY2SWMnLbkVoz24riIjjX/EE9WYZlVrGwpXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798895921;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aCAC+Vc0IrWzS3jJLosnqjXWCyLrWzvMpF6xjHxqnPQ=;
	b=JoHU2K9FikZy2Y183iipJrldOceddTe2F5YWx1V0v/6Jo3+cgKZgOqt4YCRmad6dwDMR
	 qNqnpSsv5+CFrlzTmwt+3107q/v+I5AQlj17kyPAEjfckxktsCBXWcIROPTw/Ye4vTihS
	 67Ku4RX1LU9IeJMCmLNh2nXEn6F0V/kMblfIay796bD0yJtnW6HMHr3vfGw8We3oP9eIZ
	 UwBM342dcauT30s5IXauS8NZuQt0NltRMDNw9t+b0kOLrWQkqcdFQl/0HXfa7CsaFWSHv
	 yTI7fiUGVKuXQqTFfDH0YGmruaAbfuF+ee9LlAkvbv5tD1XnFqQ1wA47VIWUZg7SK+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C42FF1F000CA;
	Sat,  2 Jan 2027 13:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895921;
	bh=aCAC+Vc0IrWzS3jJLosnqjXWCyLrWzvMpF6xjHxqnPQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W/CMvg9ABnQhjDJe/M11XctTkVIMq8UyB5AP4+YQlTJ1C0YCwYeTFdpfXSHisRKAl
	 bXwqsvlIeGeA6JCseWT0mIOr7jq0A6+DooDJHb8EqU9v55B72bSk26TEvUyZlEYPJD
	 xCWktYce4e5ZuwjpSvfqpTx9mCYQ2B31honl6/gwsu4m/CjYcqmi53HB7brO6sorPg
	 NpqKLRoXMlc96zfu53+9r07Ho/LDRHZ8/V0iBR/OuEcBw+BHQe/eB3r5ApdpZoIWs5
	 guNWBVhvvwhlqREVhKc0An6ESAdY4XZxbbUSravp0mmAXR8Vy2h0LU+9lYmU5xKKUk
	 pyqzuXd8C69Gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50137595A5;
	Sat,  2 Jan 2027 13:18:40 +0000 (UTC)
From: Thomas Meng via B4 Relay <devnull+txm20.cantab.ac.uk@kernel.org>
Date: Sat, 02 Jan 2027 13:18:33 +0000
Subject: [PATCH 1/9] xfs: zero the rest of blocks that only exist in the
 CoW fork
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
Message-Id: <20270102-xfs-cow-freed-blocks-v1-1-19cd3a306c5c@cantab.ac.uk>
References: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
In-Reply-To: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 John Garry <john.garry@linux.dev>, Eddie Susalla <ejsusalla@gmail.com>, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Willy Tarreau <w@1wt.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798895917; l=2581;
 i=txm20@cantab.ac.uk; s=xfs-series; h=from:subject:message-id;
 bh=08CVBDWjwVI1JofMRWjVo0MJaXp23odKUdbVqCNeqHQ=;
 b=rk5NsVHsvNuXLedXXAYGIaejILIhp4YxnCpJKGaG1kjl373bbWd/JpTyeBZD3C8um/5VjlESX
 NeARSzi5enrCYX9biYTh9lZYPfqmP84RHgpshc12shynONw/PuB3XnR
X-Developer-Key: i=txm20@cantab.ac.uk; a=ed25519;
 pk=o3aPPy28tuG4WyITSANXyCc/wwDcWQ5hSlgPJwdntVk=
X-Endpoint-Received: by B4 Relay for txm20@cantab.ac.uk/xfs-series with
 auth_id=2094
X-Original-From: Thomas Meng <txm20@cantab.ac.uk>
Reply-To: txm20@cantab.ac.uk
Content-Transfer-Encoding: 7bit

From: Thomas Meng <txm20@cantab.ac.uk>

Because of the CoW extent size hint, the CoW fork can have an extent where
the data fork has a hole. If a buffered write only covers a part of such a
block, iomap reads the rest from that extent unless it is unwritten.

CoW fork extents are converted to written before the data is submitted. So
if a direct write to the same block is still in flight, the buffered write
reads what was in the block before it was allocated. That then becomes
part of the file.

Nothing has been written to the file at this offset yet, so report the
extent as unwritten, and iomap zeroes the rest of the block. This is also
what happens if the direct write goes to an unwritten extent in the data
fork. DAX already zeroes the rest of the block if there is no source
mapping, so it doesn't need this.

Fixes: db46e604adf8 ("xfs: merge COW handling into xfs_file_iomap_begin_delay")
Cc: <stable@vger.kernel.org> # v5.1
Signed-off-by: Thomas Meng <txm20@cantab.ac.uk>
---
 fs/xfs/xfs_iomap.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 4798ae51e..018f6956c 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -868,6 +868,22 @@ xfs_bmap_hw_atomic_write_possible(
 	return len <= xfs_inode_buftarg(ip)->bt_awu_max;
 }
 
+/*
+ * Prepare a COW fork extent over a hole in the data fork for a buffered write.
+ *
+ * Without a source mapping, iomap fills the rest of a partially written block
+ * from the extent itself if it isn't unwritten.  But COW fork extents are
+ * converted before the data is written, so if a direct write to it is still in
+ * flight that would bring back what was in the block before it was allocated.
+ * Nothing has been written to the file there yet, so it has to be zeroed.
+ */
+static inline void
+xfs_iomap_cow_over_hole(
+	struct xfs_bmbt_irec	*cmap)
+{
+	cmap->br_state = XFS_EXT_UNWRITTEN;
+}
+
 static int
 xfs_direct_write_iomap_begin(
 	struct inode		*inode,
@@ -1050,6 +1066,8 @@ xfs_direct_write_iomap_begin(
 		error = xfs_bmbt_to_iomap(ip, srcmap, &imap, flags, 0, seq);
 		if (error)
 			goto out_unlock;
+	} else if (!(flags & IOMAP_DIRECT) && !IS_DAX(inode)) {
+		xfs_iomap_cow_over_hole(&cmap);
 	}
 	seq = xfs_iomap_inode_sequence(ip, IOMAP_F_SHARED);
 	xfs_iunlock(ip, lockmode);
@@ -2128,6 +2146,7 @@ xfs_buffered_write_iomap_begin(
 	} else {
 		xfs_trim_extent(&cmap, offset_fsb,
 				imap.br_startoff - offset_fsb);
+		xfs_iomap_cow_over_hole(&cmap);
 	}
 
 	iomap_flags |= IOMAP_F_SHARED;

-- 
2.51.0


