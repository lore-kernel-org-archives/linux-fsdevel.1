Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454213;
	b=kqQ6506GaoLHmAVEEiP4YfoAKnHC+i3iVxA0+L8tpJvEyxiyQ8nArn4IdVov+nFIJ6Dp
	 2zORfuexfxQSNDBUcLMNZHG00hGt7y5n1nOdu8N/qLENKEQot8XQx7UGAy0uipVjsmYxI
	 8eGT1EUPwwVlxrRqT588Vfu77w8ROJ10EEGnPrrRXHLjDPS8Qkg9172ChhJ62OCikkScy
	 li6F9SG9eoy8d7QS05Cu2ZR/WcO+I9ym4rLivu7l8xtdwJ0K258NclJZ8g4rOTypTMLxa
	 YGYBS8Qa8nt0h2u9zeks3jID/jF74T/FIUszinI9gZBmAGkmZ5VvDxiMom3d11TW01g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454213;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ZekkwAByvp2rMeUtdQHq7P3xpA/2BgZgj4Iw+KF6YfI=;
	b=5ivPxN7crmkL59D/zp0p0oQzu/swM1QzQFP2KnUc4ZE5mx6KG1BO7BQNvQ6AqNg1Jkhy
	 GwtjfP8dwga1Bat7hYVOHZwOtnH8vfj9j+x4XTHe2/7R7kTbJ+2UGT0wiW7Azn2pCW5Hj
	 F8AdkJg2HCILL/F6i5K25mh6/UTFy07a2HZMiJFX7e/XHj+M5gUEiPVcHJjH8mGrAlO8c
	 0zc0sH9Zs7yB0t9M56/idSgETY7XARTcBOVg9U9YjsnTU2Z1hmfB8FYogiSqEF4AIu8US
	 4z1n8FuREPKs480C4I8XCLoP/Fq1FAduvfFEr/RCvH0yEEiXolWevOgdCf8zsrtGNfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEnjcpgn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3FE606A33F
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 20:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEnjcpgn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39591F01569;
	Wed, 16 Dec 2026 20:50:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454213;
	bh=ZekkwAByvp2rMeUtdQHq7P3xpA/2BgZgj4Iw+KF6YfI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=kEnjcpgnfoO304+BL4kEkEQHxd88jBW8QrXILLqYsnogXMbBC9NZFZeGNk2h9vlZ4
	 84OqLF3J0i9JOvzRx9hFeo7j/f87bs6/f+5jRA4DSngymE7ed2Vq2kY/wWb/bP+8HU
	 kobmnOUbP0lH57zUynRyS+Fx5IdXOd3O70GGMaNBJYTJdIJc9Dea7NnSMCNBKphHTb
	 oISijbNpgVDl08pcmr3QCadIunCMteEyzyjJVUel6QPY1DJ63yt7v7tjuI/iMWHGVU
	 D0S5Wl7AFTE/paqNJxfvHkZfOeKCl+zLOWizFLoH1pVKGjSORUuqE9XozKBvtIo2Jb
	 /uigReJLdzUJw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 5A3EA780043;
	Wed, 16 Dec 2026 15:50:12 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:50:12 -0500
X-ME-Sender: <xms:hPkia1UIirQQ9ySOT8qc1C0PQZyFs6TMlbd4zmEjmZmMiBHC0YkiDQ>
    <xme:hPkiawa-LCLzYQZuD-qYwXHf67RzWUfaEpV3ABXc85_hn8hR3BSTWuCt1YNfbZS2w
    ZILDxDxf46dLd6An_SGHHhh8WtY_TzPSXPXm_xU6BfqMXUE9nCygg>
X-ME-Proxy-Cause: dmFkZTEAhlxutSLAQIeV/41Dv+d0nQaX5cjM0oXLPtnnt3Uwa1i9weu1lLW720lrlyHwVd
    jZJCEWXGKopoJbWmlvsB1RfsYiVEFv1i0wDK7DqClbrVNbpNY+IvHXpGQrmSm1+yJ7yiFr
    Ju9c53jpWtxdQCVYGnurlGdMk3d7Hctt6oG6MsY7x+yrSou6oZ6QuD4KUR437zn0rQ4dTv
    ++R4Egh3WHevUnbS+eVam+xncq8okaRRnezbw5VOoufexCH8QUmRCO7MQuaUpv03larX6K
    +y3sNHhVgtoLSHMm/Iyr2PHZOMmj3oP4idrhrFR3n25f1WJGPwp3Y8bw0HkIynT68LCond
    wpDYkpgoDzQD0nhMx2KoHBqaJfX2znO7eJMfgsvpEYOoLQEXh06LIDm7vbsL1wNSUIcXbw
    e3mFkynzoq81u/YEQ0BVMI/Y8A/cBwYCdbhnFHJIOB29Kyow67XO6n/bTIPP8TfyuxRyXx
    NNGR/OgFOJusC44/3Ouy8FF+bWG91w1Q0/MmqZggpmLGDm2xAcEAu9BLEjNw4cGn9DbJNx
    Li+CdMFMS3irln941HoTi+CrTn0Bcj/gMkHw/8sCz67a7OTr1jVOg8tea+VPMLpIK4lbgL
    jHcffCNeCp9WceDRw+GI/3h5LP5tKzgIBnDHhGRZNFvzO18gzLx44V0EvSzA
X-ME-Proxy: <xmx:hPkia9TVyrP0OXla4I6W12EqdMspBvKmmW0tP3Zn_3dayGAfvaMlEQ>
    <xmx:hPkia9IBVBN4lo53VAkLskfhTvhgJtzhwSLSpGvXzSrFnriBPCcMLQ>
    <xmx:hPkia_GT7_q7j0Q1G6Z9yXE-SAJUDbD4j7kwF9-FibjEcEHoMJA4lA>
    <xmx:hPkiay0jhtxjrnSLyk8NC6oUwKgqAaq7Y1fjCaWh8xG0rK0am67hVg>
    <xmx:hPkia_JyHXUM-3TBwKX6_M9xbxMsALuKPHRU1BH1hsESLz1R6_nBZVze>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 153FAF6008E; Wed, 16 Dec 2026 15:50:12 -0500 (EST)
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
X-ThreadId: A3Rb3oC_hpxV
Date: Wed, 16 Dec 2026 15:49:51 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Carlos Maiolino" <cem@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 linux-xfs@vger.kernel.org
Cc: "Christian Brauner" <brauner@kernel.org>,
 "Darrick J. Wong" <djwong@kernel.org>, "Dave Chinner" <david@fromorbit.com>,
 "John Hubbard" <jhubbard@nvidia.com>, "Namjae Jeon" <linkinjeon@kernel.org>,
 "Sungjong Seo" <sj1557.seo@samsung.com>,
 "Yuezhang Mo" <yuezhang.mo@sony.com>, exfat@lists.linux.dev,
 linux-fsdevel@vger.kernel.org
Message-Id: <20261216185153.1450-2-mason@kernel.org>
In-Reply-To: <20261216185153.1450-1-mason@kernel.org>
References: <20261216185153.1450-1-mason@kernel.org>
Subject: [PATCH v2 1/2] xfs: don't retry aligned direct writes on -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

XFS corrupts file data or loses the error if a lower layer fails a
blocking, aligned direct write with -EAGAIN.

xfs_file_dio_write_aligned() returns -EAGAIN to ask for the unaligned
path if O_APPEND or RLIMIT_FSIZE has made the write unaligned. A stray
-EAGAIN, for example from a buggy driver, causes the same retry:

    xfs_file_dio_write_aligned()
      submits part of the data        /* advances the iov_iter */
      returns the stray -EAGAIN
    xfs_file_dio_write_unaligned()    /* retry at the same ki_pos */
      writes the rest to the wrong offset

If all of the data was submitted, the retry writes nothing and the error
is lost.

The fix used here is to ask for the retry by returning 0 bytes written,
so that -EAGAIN goes back to the caller like any other error. Unlike an
errno, 0 also means that the iov_iter hasn't advanced. IOCB_NOWAIT
writes still get -EAGAIN.

Fixes: 3779fe1637ab ("xfs: recheck direct write alignment after write checks")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 fs/xfs/xfs_file.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f7e474161c224..44a5133d1c3c5 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -718,11 +718,11 @@ xfs_file_dio_write_aligned(
 	/*
 	 * O_APPEND moves the position and the file size limits shorten the
 	 * write, so only now is the range final.  If it is not block aligned,
-	 * this is the wrong path for it.  Return -EAGAIN to
+	 * this is the wrong path for it.  For a blocking write, return 0 to
 	 * xfs_file_dio_write(), which picks the path.
 	 */
 	if ((iocb->ki_pos | iov_iter_count(from)) & ip->i_mount->m_blockmask) {
-		ret = -EAGAIN;
+		ret = (iocb->ki_flags & IOCB_NOWAIT) ? -EAGAIN : 0;
 		goto out_unlock;
 	}
 
@@ -969,8 +969,8 @@ xfs_file_dio_write(
 	/*
 	 * O_APPEND and the file size limits can still change the range, in
 	 * xfs_file_write_checks().  So a range that is block aligned here may
-	 * not stay so, and the write then comes back with -EAGAIN.  If we are
-	 * doing nonblocking user I/O, propagate the error.
+	 * not stay so, and the write then comes back with nothing written.
+	 * Nonblocking user I/O fails with -EAGAIN instead.
 	 */
 	if (!((iocb->ki_pos | count) & ip->i_mount->m_blockmask)) {
 		if (xfs_is_zoned_inode(ip))
@@ -979,7 +979,7 @@ xfs_file_dio_write(
 			ret = xfs_file_dio_write_aligned(ip, iocb, from,
 					&xfs_direct_write_iomap_next,
 					&xfs_dio_write_ops, NULL);
-		if (ret != -EAGAIN || (iocb->ki_flags & IOCB_NOWAIT))
+		if (ret)
 			return ret;
 	}
 

