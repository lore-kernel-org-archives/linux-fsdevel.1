Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798895922;
	b=wW5/1Q4V+L7M/h7RbPb2YCtDOEkMea/PAUl/cBUYP/GkeRulZbw2w3qo0Gm2I6kq620h
	 qxuSio8eHk4MaSpGVWmz4eQQt+lSx3o78hOSWQneBblzvizzQO4eiVTZ3E+mlazBRSBxJ
	 L1Of8MZsbMGERWPjYvDUERASSmOoA58trGmfLhgjX4ApCH+iiuQzjUfMzqrXZcgUvjx7E
	 aaY0TuRur0VLNWM0E4yxtsVDGEEOySP3mdYDXcglWk9DOpWh5Ehw051A2GeCfTnYuL+oi
	 V0NUXtrjhEIzHkjZKCiiIoSlNtxXNzM5k1dDp6zh7dvj3nwm4JuepvQSTCh4N0Fa0KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895922;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2iplBfdqiin9vIp1INC/BGV0ExmIUVcTTOMURauntAo=;
	b=Ut6UVCB0ng4iGqPPEGYqG95I4EyDJtlCDKDBkQdoGFtxCvelB50Zgw8EfuJflnhGGAbe
	 BVUhBziWcoJByeEaYrYgqr9J8JLN4aOwpk8sqMxacM6HM7dMOIGTVuPCnIXzEJiQR8uaF
	 Wj/aKY86TR5UNBXat7VbQHJ3B2BayCri10JBVOvM94Acf7h+7PSrm7TJWyA/4pQvML13O
	 ys+MAr+lJYdsTAlCwQ8xbtZfB6qBQw5NrMY7bXMS0vFJyzYAbOv7hSQ5x0PCcOte8aUVF
	 OSuy35YION+vOCENtkNLwAKOoBSFj8YJ5q86ATr1z9ro547OpgXuqNfmRNl3ZTRJE5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvcra+aM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C19606A69E;
	Sat,  2 Jan 2027 13:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lvcra+aM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798895922;
	b=FqcbyPr2N2IOGlRRCutD33owSCe3AkcO6rHlUHo12r49sE/sslsmhQU/p3vmqAJshSfE
	 eEHSK4o4qK9LOQg9nZTKbgut24ClBCBRF1NPVpgdTmgjXANxRZdOwPDdriaIHfcLFRUzh
	 z7vue6YzyAUZaoMcX3BIF66DuVY/5lzEpVIVM4OtYTTOaF8t7e9ECB7R2uYsMB9qU3ADt
	 T8pYBaI9063V0tol8VrWSkjwbAbpB1Eg6e5sJ+qDXYfKhEaaahYrwF8nONpcm9NUI4+gE
	 2XoxU1V7ofEjvUesWNr5OUmGkVan38mjN7yzPX9BCQp7p3ohR+1ctIFp5Aw+dAoWHrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798895922;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2iplBfdqiin9vIp1INC/BGV0ExmIUVcTTOMURauntAo=;
	b=rOXDXiIQxJ1/p3G9dFpwXrI2s5q+NDltVBKnbyAXxaGuijDEYyfxaSoivhE46xBgrkgm
	 Ocr7KS1/7Efj2PXJxU9R3d/fl4ykT17cSmLS9r7Jq+1SrL89MpG3Rjo5OJpTjy0d4DIiL
	 EyCuwPsyRnXOfXRD2UVKu/dO3qg7AIbbibnFYMXKUN7RQ/Y5/lfGJuavPBhLKpFkRQ5Kk
	 nnWhQoc5XvNYq4OFr39imB/nLpJHw2w5FYRggrwDWHTiNc0y6/98Cmr5jwM9gVW6qKAez
	 u1eIeVO3GJjjz3UEhEBo1lMCq5QrHYd+sJYBDN6mHQp4YWf4A03NOfBHTLmhrnZP8+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC65E1F000D2;
	Sat,  2 Jan 2027 13:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798895922;
	bh=2iplBfdqiin9vIp1INC/BGV0ExmIUVcTTOMURauntAo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lvcra+aMVKukePxklwViMdhwewODOjnTvwWp1TOQOhm65f+kJYIG6VRLKjmsH2ik9
	 PHn7hAtZ7XMx/Az7muSqzcvQoUfAHkr0Ka3BTJHqZozg9pv7IQKi72r5ItCOqsrceg
	 BmtYmXabaVaETnWRBfJ/y3NoYLjF3Er3XAuLmtc6mAllKs5CFjZled33SO8WCyj9eo
	 kKtM6wgMdKbIRjWGARDj8pRgCULxcXagE2P6ngf5JcyO9CLNStd5W8dLzRxoLCBsNJ
	 VBPND8U/pMed/0Hf13MTvalralYqStUQZeDCw1uVzaNPRUc2Pld/jQ9i7mgfK/QEQu
	 YnAjVQsvYhXYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 779D3595B7;
	Sat,  2 Jan 2027 13:18:41 +0000 (UTC)
From: Thomas Meng via B4 Relay <devnull+txm20.cantab.ac.uk@kernel.org>
Date: Sat, 02 Jan 2027 13:18:37 +0000
Subject: [PATCH 5/9] xfs: don't use the CoW fork for writeback to
 non-reflink files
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
Message-Id: <20270102-xfs-cow-freed-blocks-v1-5-19cd3a306c5c@cantab.ac.uk>
References: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
In-Reply-To: <20270102-xfs-cow-freed-blocks-v1-0-19cd3a306c5c@cantab.ac.uk>
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 John Garry <john.garry@linux.dev>, Eddie Susalla <ejsusalla@gmail.com>, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Willy Tarreau <w@1wt.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798895917; l=3484;
 i=txm20@cantab.ac.uk; s=xfs-series; h=from:subject:message-id;
 bh=+be8yLYv+ZtFPkAhJtUcbRLG7zhlYlkNH1gpO45RTp8=;
 b=4RLKiV3bIv8LmNfAGs3P8ZSeXiRcYm4Lab6IaOOivnrPS5ZpV90BoPqsyHlH+gfywBzVR/txq
 O2Vzkp/5OP/B3LeuUmV//xP33g+k6b5exOFQdoLkdSrRtZK6T3QhmQB
X-Developer-Key: i=txm20@cantab.ac.uk; a=ed25519;
 pk=o3aPPy28tuG4WyITSANXyCc/wwDcWQ5hSlgPJwdntVk=
X-Endpoint-Received: by B4 Relay for txm20@cantab.ac.uk/xfs-series with
 auth_id=2094
X-Original-From: Thomas Meng <txm20@cantab.ac.uk>
Reply-To: txm20@cantab.ac.uk
Content-Transfer-Encoding: 7bit

From: Thomas Meng <txm20@cantab.ac.uk>

CoW-based atomic writes also work on files without the reflink flag. They
can leave staging extents in the CoW fork, because of the CoW extent size
hint, or because the write has failed.

All other direct writes only look at the CoW fork of reflink files. In
files without the flag, they just overwrite blocks. But writeback looks at
the CoW fork of every file that has extents there. So it writes to what an
atomic write has left behind, and when it is done, the blocks in the data
fork are replaced and freed. If a direct write to the same blocks is still
in flight, it then writes to blocks that don't belong to the file any
more.

So only use the CoW fork for writeback if direct writes use it as well.
Atomic writes don't need this either: before they replace the blocks in
the data fork, they write back everything that is dirty in their range,
and wait for that.

Fixes: 9baeac3ab1f8 ("xfs: add xfs_file_dio_write_atomic()")
Cc: <stable@vger.kernel.org> # v6.16
Signed-off-by: Thomas Meng <txm20@cantab.ac.uk>
---
 fs/xfs/xfs_aops.c    | 19 +++++++++++++++++--
 fs/xfs/xfs_reflink.c |  2 ++
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_aops.c b/fs/xfs/xfs_aops.c
index 4ed11eb07..df004bc02 100644
--- a/fs/xfs/xfs_aops.c
+++ b/fs/xfs/xfs_aops.c
@@ -112,6 +112,21 @@ xfs_discard_folio(
 				folio_next_pos(folio), NULL);
 }
 
+/*
+ * Check if there can be blocks for writeback in the COW fork.
+ *
+ * Atomic writes also use the COW fork of files without the reflink flag, and
+ * can leave extents there.  But all other direct writes to these files just
+ * overwrite blocks.  So writeback has to do that as well.  If it used these
+ * extents, it would free the blocks that a direct write might be writing to.
+ */
+static inline bool
+xfs_wb_has_cow_data(
+	const struct xfs_inode	*ip)
+{
+	return xfs_is_cow_inode(ip) && xfs_inode_has_cow_data(ip);
+}
+
 /*
  * Fast revalidation of the cached writeback mapping. Return true if the current
  * mapping is valid, false otherwise.
@@ -145,7 +160,7 @@ xfs_imap_valid(
 				XFS_WPC(wpc)->data_seq, XFS_DATA_FORK);
 		return false;
 	}
-	if (xfs_inode_has_cow_data(ip) &&
+	if (xfs_wb_has_cow_data(ip) &&
 	    XFS_WPC(wpc)->cow_seq != READ_ONCE(ip->i_cowfp->if_seq)) {
 		trace_xfs_wb_cow_iomap_invalid(ip, &wpc->iomap,
 				XFS_WPC(wpc)->cow_seq, XFS_COW_FORK);
@@ -212,7 +227,7 @@ xfs_map_blocks(
 	 * Check if this is offset is covered by a COW extents, and if yes use
 	 * it directly instead of looking up anything in the data fork.
 	 */
-	if (xfs_inode_has_cow_data(ip) &&
+	if (xfs_wb_has_cow_data(ip) &&
 	    xfs_iext_lookup_extent(ip, ip->i_cowfp, offset_fsb, &icur, &imap))
 		cow_fsb = imap.br_startoff;
 	if (cow_fsb != NULLFILEOFF && cow_fsb <= offset_fsb) {
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index eb24ad322..6ef2403b3 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -80,6 +80,8 @@
  *
  * CoW-based atomic writes always replace blocks, whether they are shared or
  * not.  So they wait for other direct I/O, and keep it out until they are done.
+ * They also work on files without the reflink flag.  Nobody else uses the CoW
+ * fork of these, so it doesn't matter what an atomic write leaves there.
  *
  * When dirty pages are being written out (typically in writepage), the
  * delalloc reservations are converted into unwritten mappings by

-- 
2.51.0


