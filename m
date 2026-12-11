Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006020;
	b=kFNbHr0cNTWy9DpRFd5DKhtl7nm+nwDovAUr6kpO+XlFX3aLgkXGC5o6ZLBBxg2kXc66
	 LFpeeSDvpv/pJ1LiCz5YgzZjsLLqzz1c0ibllhzKd4KijCfk+RLw1wVDgykEdoOoOTCSD
	 ts7J4Cr4/Tl3c9WSQqZx8IYHSdIooCBh2EAZ8Q5wM8i52lus3Pau1arH2lwxmYhKJh+cU
	 8KPHFBS62fvF6kqsHI8cPkEmUtDhO7SSYNac9Scw5RcGEwpauAV7tKuwu6BoP2yzN0HDN
	 E9eouTHMKAQr7kTW56BxnDtLTh9OEo1xjbDnRN7yjr4MppTvrvemCS0sqlBM5juxt0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006020;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=rpBjOfGnjGEAnhaYPRxal6K6+WAN74xZYiptwk9AVJk=;
	b=x8fLNaHdcHjab4rMEmSCXOttBu5SaAhd66d0IOttFCx5qEigqmZlyMCUoWJ/TlIU67Yr
	 qxwgHaDafkLbZ834wDZg098YkBzFGwPFt23j1yVRTgKbP4QdvLg/dhyyZphNjGwtAM/hF
	 032x0+qbpDSePevlmGv0hQ/NfM7siRNRl7Zuw9hw6mDOwA2vTR6kPJfepVeJQF0fMy2HL
	 a2Yn+aerASTMx1w0G2QN65q4IGF528KbhD6TYK6RsDC3OA0oBmaZyD/wapwnGMSc9he14
	 +N7mvVuyIDLACtjJf6n1T3alTRIFAvzaTjYi0qdJkLyeqlBVEgg7LD50B1/6YkzTU/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZUNepEsm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Zprpwja9;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F82606A329
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 16:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F82606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZUNepEsm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Zprpwja9
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 7E7CC1301F89
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 11:20:19 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:20:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797006018;
	 x=1797009618; bh=rpBjOfGnjGEAnhaYPRxal6K6+WAN74xZYiptwk9AVJk=; b=
	ZUNepEsmxNX10C4LzDTk5mrYJWaaKqOr8EZzyPNAMU7bcpA3M9220wDUQ06uzizo
	xLlbp2R8lLdUOFQNA5tS0n3pNf/EAnGgSioUFltwTPMpBJEo/0hxZUJLOqqiTUNJ
	qpu2HQ696tzA+AU2Vlz6ZYWMFSjrCLqThdtfbJmaSM1EyvfqT83ssh/Xg3PbBHkq
	cAr5Qqz/OcvhcgKma4nIE1KoY3GcDT0v+cD1Y2Zpozi5xwnZLI/thguEJi8HJYMt
	VVs9HgO6Ic496T6a62oxjZ3ucDEC6lXvd/bcvuTG0nWmBOGojRW7Nrq7lnko5dWT
	v4rbzbwDrd6rnrx/P8D7XA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797006018; x=
	1797009618; bh=rpBjOfGnjGEAnhaYPRxal6K6+WAN74xZYiptwk9AVJk=; b=Z
	prpwja9Vd5MLe9Uc5pZlX9wt2tGhT1qfTDo8znJ62zcluSL1GPa/IsZxl08Yeaki
	o+TkXEUn2hQO9K6z2Cv9Ettnwt/ps/Qv0PnZrZGLXKe8iUaInQJ11KjUY6KxywrS
	vDcZaW+w86EMO15gL2rMwsYSml0XWNpalZ/i56JZ/IVPPH/oNOCKTlc2NS2vl2kg
	53PhtlwQWGawg8XjyedPTY1mdCEiRIlhq8pTfqop4iGFeLSXSEXasyD1fKzCVS0e
	oMbh6GlWK8DdH/YBFhImSneZO0azRL2Df2qXfjf7XxdTIohNzmKaLDapmwlohfVf
	rQNSJMduEkb+7B/B3crVA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797006018; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:JHqihPx8w3dxvm1cGwefpo2/tkhEzgdGQ5oO1sBmBEa0Pb0
	HOmate3v/XrzGIBf7b06hCUh4N0x/Mmb26vB8FeYY6NJc3j/9LLSljmU6o1T9IL8
	EWoc1e7pLraEevuay4+fXZXgpE2B09rp72hKOjbFp/i1B4DPSw4jxT9gZPI0hwzB
	8PXS6p9CA4K3ewUAtZHw6AwjGaydzoA1DOXsJbScs/7r31QVcpoM/Ql0OAJq4TNk
	lknE7uJ1Hg35gTB2PpRrmilIwYo0XIPQtaYaD9mEdCk6gQElDkEAsXPhyQm2BC9I
	+FzJvIjQAVmweSm5dG8DAsB487HP3PCmT7jz0/A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3t0j/OZDisYUDmkxg5dsejKwQT0ZxCkkDS+WOK5h/Gg=:uBmknbM+youwEfLMpJ7slU1gnpUYRIpB4jWc8jpXXzU=;
X-ME-Sender: <xms:wiIca8LpUA8-F-8fnuSurJGhtYSpq_NlDH6NkG7JOpyss1FasdoPZw>
    <xme:wiIca2-n3s0ujPI116uze5AlHdhy4Nd1rmhML0iG8xXR9Il0H8Mp8bY5kRe1cltre
    jdTkG1t7gpv5tVk_lOJ38GmJmr160PmUgeyo0NxgQQhKYI5PEWgaNyhmQ>
X-ME-Proxy-Cause: dmFkZTFcNXuweM87UDsL10krJmotrSaQSmi2AxXS5XRgjkElrsKhWgrobQXcsZ0ANqlFXi
    aa7cTYHDdheFPZhQfEtqR9V3LcpT0tEBJ4b9F73QVj2NzR1r34zpStYpvHPKrUzMxhDDEy
    qkfXAtn70OtAlKqV/tINlBkesckKfnvXTiBHUTYpzm7OS10v5EHWR7ZwQ/SB9kEd6uEjNG
    k0wSP2l3jrHt8IufEw5GJGT/kGaukMKCPN8XXcoXO2iF+/0e+SKtS88NLbiZap8bvEVKEE
    IUnX5gNe4HAHJz7UGp1diB8AGzXyzc9btzqgC1htw6H+4/pHisNYFR0Le9stWQ61RGeWE3
    5//69zTiKBDYsE8zT0P/PSo5z+H4dhLtqRsITwkcdUnoAGtjEj6f9fV6y7Xobg0n0TGpnB
    mWBHZMJ1Y7kSrskBdhGpZK47u6EZpCaPmxFtc5duRW2qKSu9WSN9UvFUl33VA3ZC/kqc4a
    ZOY4Yas2+8LW8VpdeBX848hhv3MBHDfUIzAFhnCgMO5oXWUWFSup568PsRtfgC5GwQMb8d
    CFc840/hdFFjiuDN70FaofjgWYbzuybVBMEfb5HaNP5aMnWqgfGid73IBI3CshVbeHBX+t
    gLFojN0ldxdR3OF87z5xz9dgnhMHsHTCY0iMMKr2gnbIBY91uyFQp7yZINRw
X-ME-Proxy: <xmx:wiIcaxv2LgmwDKxJ_7pNgJeJ2_EnyYKtyOA8h4i7_hbcC9XhUWYjfA>
    <xmx:wiIcayoccSfRcrASLXax7XhaANMiTOJPtAVY3tRYBshkzOtPRL1G2Q>
    <xmx:wiIcawV8qVapHjguMuOgbfOINAYW7UFDvxZOBcLcVtX0zYBqhqjpbw>
    <xmx:wiIcay3Sqjhcs5soLkQUELmk5aP71qHHEssgaRsIRrzywYF0dvvJew>
    <xmx:wiIca2Ne_2r7L8Bwy3U0x2HhmBfGu8Znj0SoHkuXZKLDFQmiC5A5wUlA>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1649FB6006E; Fri, 11 Dec 2026 11:20:18 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A5BJjS3E9Aes
Date: Fri, 11 Dec 2026 11:19:57 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Dave Chinner" <dgc@kernel.org>, "Jan Kara" <jack@suse.cz>,
 "Amir Goldstein" <amir73il@gmail.com>,
 "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261210-b4-xfs-fadvise-v1-2-2386dc16f74f@bacik.io>
In-Reply-To: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
References: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
Subject: [PATCH 2/2] xfs: don't take the IOLOCK for POSIX_FADV_WILLNEED
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

posix_fadvise(POSIX_FADV_WILLNEED) and readahead(2) wait for buffered
writes to the file, because xfs_file_fadvise() takes the IOLOCK shared.
On a file that another task kept writing to, 40 calls took 54 seconds in
an emulated guest, and 0.1 seconds without the lock.

Commit 40144e49ff84 ("xfs: Fix stale data exposure when readahead races
with hole punch") added it, but since commit 2433480a7e1d ("xfs: Convert
to use invalidate_lock") readahead and hole punch take the same lock
anyway, so remove it.

The lock also kept readahead out of unaligned direct writes that take it
exclusively.  If one of those fails half way, readahead may now have left
stale pages behind.  Aligned direct writes already have that problem.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/xfs/xfs_file.c | 27 ---------------------------
 1 file changed, 27 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f7e474161c224c..ae97e261b62952 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -34,7 +34,6 @@
 #include <linux/falloc.h>
 #include <linux/backing-dev.h>
 #include <linux/mman.h>
-#include <linux/fadvise.h>
 #include <linux/mount.h>
 #include <linux/filelock.h>
 #include <linux/bio-integrity.h>
@@ -1724,31 +1723,6 @@ xfs_file_fallocate(
 	return __xfs_file_fallocate(file, mode, offset, len, NULL);
 }
 
-STATIC int
-xfs_file_fadvise(
-	struct file	*file,
-	loff_t		start,
-	loff_t		end,
-	int		advice)
-{
-	struct xfs_inode *ip = XFS_I(file_inode(file));
-	int ret;
-	int lockflags = 0;
-
-	/*
-	 * Operations creating pages in page cache need protection from hole
-	 * punching and similar ops
-	 */
-	if (advice == POSIX_FADV_WILLNEED) {
-		lockflags = XFS_IOLOCK_SHARED;
-		xfs_ilock(ip, lockflags);
-	}
-	ret = generic_fadvise(file, start, end, advice);
-	if (lockflags)
-		xfs_iunlock(ip, lockflags);
-	return ret;
-}
-
 STATIC loff_t
 xfs_file_remap_range(
 	struct file		*file_in,
@@ -2241,7 +2215,6 @@ const struct file_operations xfs_file_operations = {
 	.fsync		= xfs_file_fsync,
 	.get_unmapped_area = thp_get_unmapped_area,
 	.fallocate	= xfs_file_fallocate,
-	.fadvise	= xfs_file_fadvise,
 	.remap_file_range = xfs_file_remap_range,
 	.fop_flags	= FOP_MMAP_SYNC | FOP_BUFFER_RASYNC |
 			  FOP_BUFFER_WASYNC | FOP_DIO_PARALLEL_WRITE |
