Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369948;
	b=jTQyYYevx1vlMCY74/SikLqxfgqP3S1JEyk5QNR7sKYJnDIgbm4yuwfIy10LeaablBkn
	 TAhJ/we0mg/ztEXziMmx2bflSZId/X2SZz06n+6Y9U2lns4cPsqagTI1EbLgSiUjs2C5u
	 LB4iskVw8eCChhYPrE48hTwC1XHxdosdoJbx9DyUJmSjk/cGbSSJQB747rdu/rqpm3fmJ
	 xH5EWS9Me6eg86ym47G+ebiBs0JsyAjBCQtQwaRz9RNaiUMulHoE7UDqTUp/5YCOa+kHN
	 qXy03m+vkVEdRX9Q50dFOcaJL4n+KRc1iFqf6TIMAOaKhGgd/OUn4fpX4un9mQObhZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369948;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KRNFowsp7M/kEl1WVjbI/wLrS+lEQcPa2pR/kDJCkDk=;
	b=BVLNrwnXCyVIXUbd9eAZgSbwDKHxCVtInqaVfy36mPk63a+gVZ2SmPenftYV9u/Y2faP
	 1RBF1gDNrjr8vcuavRQehoMNEN8vMHOb/5FMWOJfEUDB/Tio8tHBn3a1fnXAp4LejzUAx
	 bI2FpUGqSlpPjjS5dwdO8NkFm02Ko0O7sfmWgp6tg6k07FLOq3pnr2ucsJycNWCcPVZKV
	 Xt72275mgCnqPBaPk31Jet3387FBtUAekqSdRoRQee3xByzWU+PQ2CRMCKXAnORvo4XtP
	 lBIHvzPkO7XyiBawAYUG2SNbl8u8N0Mymd+69xKHaXTbY2K8cxO+gBz4qNdv0gB3yEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y13K3l/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE672606A32F
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 07:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y13K3l/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45BE91F000C2;
	Fri,  4 Dec 2026 07:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796369948;
	bh=KRNFowsp7M/kEl1WVjbI/wLrS+lEQcPa2pR/kDJCkDk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Y13K3l/x3G4T+Lr5aM5g7WtAG1gi+aSsV1R7aEJcmLlXnDpMZhqLCCH7DYaWitNBc
	 YXpRDYpX5ek/fs2kVI5vcUd/u4EmPxBSmOs+kNbGyeTwKkG+OWGEyCbJQv4N0J6xVi
	 VXwYAHjI/wN5d1mW0q74hUy/qUjU1rWfjN1NTUVD+udtiH7sIuiR4o7PaEX/hwS3su
	 WmPSKuJPEGYN6Y+h2G0rh6OuXrNHaS37hh6myCTuJgInwAM42G+iLzGuyJ/2g/4ZcR
	 /xRGDFnJ51xhMTvxS2e0OE3MrImuVrMO4eleQV07E5xrvMN07XkBTaaiod7xVOExZ2
	 sU2fq8CRmFVSg==
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH v13 6/7] fs: let a DONTCACHE writer that syncs the range itself skip the kick
Date: Fri,  4 Dec 2026 02:38:55 -0500
Message-ID: <0516f7fddcde0fff5def0b4e6c234d0cb78e32d9.1796367526.git.snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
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

generic_write_sync() kicks DONTCACHE writeback after every
IOCB_DONTCACHE write that is not IOCB_DSYNC.  Some callers sync once,
after writing several segments.  NFSD does this for a WRITE that the
client sends as FILE_SYNC or DATA_SYNC, and that NFSD splits into a
direct middle and buffered DONTCACHE ends.  It takes IOCB_DSYNC off each
segment and runs one vfs_fsync_range() over the whole WRITE.  Each
buffered segment then kicks writeback for folios that the caller's own
sync is about to write.  With the previous commit, the write that
completes a shared folio marks it while it is still dirty, so such a
kick also writes that folio.

Add IOCB_DONTCACHE_NOKICK.  The caller sets it with IOCB_DONTCACHE when
it writes the range back itself.  generic_write_sync() then does not
kick DONTCACHE writeback for that write.  Nothing else changes: the
folios are marked as before, and the caller's sync drops them.

IOCB_DONTCACHE_NOKICK enables NFSD, in a later commit, to avoid the kick
for a split FILE_SYNC or DATA_SYNC WRITE.

Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 include/linux/fs.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5b3a100aba77b..bc79277c4bd02 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -358,6 +358,8 @@ struct readahead_control;
 /* kiocb is a read or write operation submitted by fs/aio.c. */
 #define IOCB_AIO_RW		(1 << 22)
 #define IOCB_HAS_METADATA	(1 << 23)
+/* With IOCB_DONTCACHE: the caller writes the range back itself, no kick */
+#define IOCB_DONTCACHE_NOKICK	(1 << 24)
 
 /* for use in trace events */
 #define TRACE_IOCB_STRINGS \
@@ -375,7 +377,8 @@ struct readahead_control;
 	{ IOCB_NOIO,		"NOIO" }, \
 	{ IOCB_ALLOC_CACHE,	"ALLOC_CACHE" }, \
 	{ IOCB_AIO_RW,		"AIO_RW" }, \
-	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }
+	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }, \
+	{ IOCB_DONTCACHE_NOKICK, "DONTCACHE_NOKICK" }
 
 struct kiocb {
 	struct file		*ki_filp;
@@ -2700,7 +2703,8 @@ static inline ssize_t generic_write_sync(struct kiocb *iocb, ssize_t count)
 				(iocb->ki_flags & IOCB_SYNC) ? 0 : 1);
 		if (ret)
 			return ret;
-	} else if (iocb->ki_flags & IOCB_DONTCACHE) {
+	} else if ((iocb->ki_flags & (IOCB_DONTCACHE | IOCB_DONTCACHE_NOKICK)) ==
+		   IOCB_DONTCACHE) {
 		filemap_dontcache_kick_writeback(iocb->ki_filp->f_mapping);
 	}
 
-- 
2.52.0

