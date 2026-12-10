Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911415;
	b=UOH4a8Z/sNGX2M6pfC4ta/mu1+ltT9QOFsWx2N1i+ZtHiP5fdsuKrLGx32JRvqgjRJto
	 KZaD24UyoMm4I/A1voavwYcmu/9VR93MihpRx7FhJlzN3WiqyO5pAQIE3CkvppqBf0IHl
	 2Tk2utf6mGKlLgde2V32onjZ+uD8bLSIG3awjH445BWr0Kzi0IJms4FIEv5Kq5K6j98+N
	 zj6TPWop4eXkUpzsb4TkB65ZLl3Z/0/NOQ/rdeY1apN0KTxcbJ8XMghET9P1FbUhGSoTB
	 E4ik04PWge0S11IW8CiJR0hT2uRTuG39mpmtBYfbL1Z26DdrNO2XsZoVBHMgoB+rnjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911415;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CBb6MOYMHZ3Twm5h/BDOMuLlkR26HR/xXAloexFVW+8=;
	b=eIp/aGpkY4mxKkN82rhv/R9W1kI62Whpq5JK8fz76DRWJmLr+2rktmrBmM55PEOJZdHP
	 sANlBkIuiazliUnJ7Vuf4QxsBrbzkeU+Z5RSwUNTP3awfeecLtWcXeRSlQvFYtmkvo+DU
	 P0H7b03umZg+G6/2PYXpB6bNfWwwsUwW924vm3Z2j/lnAwpLaKYewLuFvx/vtuJ9Zyvq0
	 8ZdpEJB1Cnns/SH/pND1EiWBJg269/pOnx0FTJL3ol3ZNGWRSbppL4uqN3dhooQVntTJw
	 2J+oSqI1FQLYQBUg6LCUVKLKnhQJlu5rb5MBz11J26V752YNM4Mfpgi5nzr5kGgxa/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsJX8JKS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59D0606A32D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsJX8JKS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C1851F00A20;
	Thu, 10 Dec 2026 14:03:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911415;
	bh=CBb6MOYMHZ3Twm5h/BDOMuLlkR26HR/xXAloexFVW+8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gsJX8JKS1dei7qRXgJXGYwjsrQAb1l19N7x0v32pjNSxy9epE2byYIr8ZnwPg1GSi
	 yJfqs5hvwCKf07086IMUxM9d8VPuBTP8idNYn3+PSa5+g1JMOuccMiD6fg0TGjb9mv
	 RpUdbSTQXyrwe9lvn5KsWkprb6GBHKz/YXx6cTCpYB4fPobwEjfh2wVFygu7+yHJW+
	 t7+yc4HwlFalba3xuelyvWgd+7SyHMdHAEydF1I+IU2/q3vgkx9zbkjKvgxe3kXIj8
	 RBc8ygSTkuRhzd5QjWS3tWElBgxnZSnl8+8w6n3JrBqRpoRchHNtExHepKVke/L/CI
	 o/97+7hcnXuKw==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 10 Dec 2026 15:01:39 +0100
Subject: [PATCH 25/32] xfs: mark a directory when it has ended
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-work-readdir-kbuf-eofpos-v1-25-966b75e45e57@kernel.org>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3181; i=brauner@kernel.org;
 h=from:subject:message-id; bh=v/tBGxtkrm3NiTuis8QpVD0jHEYuz7NDKGo98u30xEs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGrD4WD3j+bi2oVWY4oDUm6qoKKMQuhbvJPnjj
 5eD5EfiLw+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxqw+AAKCRCOsFbVPuyx
 LWs+D/98i7SbRFwLeeCSDV8mQLRP70DkTjijKHv8kihOzzKpnyJeMZGdEHIvDWeSuTzWDT2V6UQ
 3MNV0hMBePWIdxiDkRIop5re1QkG0yEekd1OeNkR6+5N9VGfkUakc7lG8Tz3r1yTmfh9bcnHUFr
 NQMCMdH0Qpk2HFXe95ioJt0mnLHesu+7Z20gwo0hi2TgDmo5shCnnCHYIPURgjTheVBQzuGiuCS
 W/DPDbMo1C7mdUKtzTEDHnUKzFigKlCvGtB08mym8frTFzJavpPlOc8aRWfAHmmeKRNZrFGVrGd
 7qd/ztZHVq8sEy0LIeR3MRr4M5VWUc8bZ6kmNBuwdSereaQ07XG05bDjW+zNdJdK8z74XCZOV86
 Oaq/qkvXtXvg5oxBH4tiJ/oVL5syjTYE7ASIeKPcOKam7G45OAuXK4v7DjuxAzVcFoZAzGZqIPp
 sKUuIohKNXqPPv8xYqV6fOFi2Ffd3wSnouZxPfzKEUabxpCQIE0ajqknJnVZlsY596u1u5JE+We
 1PTCgXx02nTKh/YYJ8+Qoz0MGHIATOqp4ofj3jx9jIhp8rirQHkzBw4tQzoHp+JRXU4wi3xBmAx
 SkmzmEy4FPVZn/uKFl0uhdKdWQKjuMBkH7DQf+P7N5+S/vywScsCedwtr5LPg3vjrAvbF/aNJpS
 eRp3o5clAgkK+ww==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Set ctx->eof where a shortform, block or leaf directory runs out of
entries or where the position is past its end already, and opt in with
FOP_DIR_EOF.

A directory used to end at the dataptr of the block behind its last
data block and ends at INT_MAX now. No entry starts there, that would be
in the last eight bytes of the 16G data space. generic_file_llseek()
takes it.

The places at the end of the three formats are from Linus' test patch
(cf. [1]).

[1]: https://lore.kernel.org/gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/xfs/xfs_dir2_readdir.c | 17 ++++++++++++++---
 fs/xfs/xfs_file.c         |  1 +
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/xfs/xfs_dir2_readdir.c b/fs/xfs/xfs_dir2_readdir.c
index 577f7a581043..59685460bf25 100644
--- a/fs/xfs/xfs_dir2_readdir.c
+++ b/fs/xfs/xfs_dir2_readdir.c
@@ -65,8 +65,10 @@ xfs_dir2_sf_getdents(
 	/*
 	 * If the block number in the offset is out of range, we're done.
 	 */
-	if (xfs_dir2_dataptr_to_db(geo, ctx->pos) > geo->datablk)
+	if (xfs_dir2_dataptr_to_db(geo, ctx->pos) > geo->datablk) {
+		ctx->eof = true;
 		return 0;
+	}
 
 	/*
 	 * Precalculate offsets for "." and ".." as we will always need them.
@@ -130,6 +132,7 @@ xfs_dir2_sf_getdents(
 
 	ctx->pos = xfs_dir2_db_off_to_dataptr(geo, geo->datablk + 1, 0) &
 								0x7fffffff;
+	ctx->eof = true;
 	return 0;
 }
 
@@ -154,8 +157,10 @@ xfs_dir2_block_getdents(
 	/*
 	 * If the block number in the offset is out of range, we're done.
 	 */
-	if (xfs_dir2_dataptr_to_db(geo, ctx->pos) > geo->datablk)
+	if (xfs_dir2_dataptr_to_db(geo, ctx->pos) > geo->datablk) {
+		ctx->eof = true;
 		return 0;
+	}
 
 	error = xfs_dir3_block_read(args->trans, dp, args->owner, &bp);
 	if (error)
@@ -229,6 +234,7 @@ xfs_dir2_block_getdents(
 	 */
 	ctx->pos = xfs_dir2_db_off_to_dataptr(geo, geo->datablk + 1, 0) &
 								0x7fffffff;
+	ctx->eof = true;
 out_rele:
 	xfs_trans_brelse(args->trans, bp);
 	return error;
@@ -368,8 +374,10 @@ xfs_dir2_leaf_getdents(
 	 * If the offset is at or past the largest allowed value,
 	 * give up right away.
 	 */
-	if (ctx->pos >= XFS_DIR2_MAX_DATAPTR)
+	if (ctx->pos >= XFS_DIR2_MAX_DATAPTR) {
+		ctx->eof = true;
 		return 0;
+	}
 
 	/*
 	 * Inside the loop we keep the main offset value as a byte offset
@@ -487,6 +495,9 @@ xfs_dir2_leaf_getdents(
 		bufsize = bufsize > length ? bufsize - length : 0;
 	}
 
+	/* Only a full buffer stops with a block and short of the end. */
+	ctx->eof = !error && (!bp || curoff >= XFS_DIR2_LEAF_OFFSET);
+
 	/*
 	 * All done.  Set output offset value to current offset.
 	 */
diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f7e474161c22..f11848720717 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -2250,6 +2250,7 @@ const struct file_operations xfs_file_operations = {
 };
 
 const struct file_operations xfs_dir_file_operations = {
+	.fop_flags	= FOP_DIR_EOF,
 	.open		= xfs_dir_open,
 	.read		= generic_read_dir,
 	.iterate_shared	= xfs_file_readdir,

-- 
2.53.0

