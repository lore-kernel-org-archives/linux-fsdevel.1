Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930385;
	b=y1bw5Lf+6Qmr5gl+9MuwJishrls/Si44gjA5JKqd2Z8B1WV6TFod++Y81HpTOZy4opHW
	 gssEhKTOtSjQGMyxbwdkwcHov23b/oo4k8Cd18Je7ru0Kr8fZR+Xh+8Vrly4NuIW3YRCM
	 dRSonEPBeT816IX3lw/5gj6stVQnKRGSEBPCOD+agO16DvMHSeK1b01K0s1sQJOQwPluy
	 EhU8BBaRyaVIY0/gLM4uSyLZxCdNzwbPVHBguusfVkpPY1D2X5Dry6ZZlQV0SUENqEh+S
	 MYR2GrM9TqqxzNRWNMYCsutmu+PZg8A11BzuoyoJuem7oL+QpU14yII7755XtcKKEHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930385;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=9ewItsEBDPKlpL3abYZcsxeIO5LvLMqRPLPLPoGTrcE=;
	b=4nheJkuRie0YdgBHJPL3omQGCwtTjTG1f5ppf62WlrFENDqSOtQ9CqnDkSSPqiT0BT7H
	 bynyMSrYTX8xi6ufNkjeRwb33pktUlHa8XekPhqsAq5cMONMgfa39OKXswtKKjDUrKkIJ
	 q+edCwzKVbMLogg9b4y3BPGELm3G9Js4ttlzWheltF8hr0WQIVCMTBUklYEvY/K6yaENZ
	 Pbl+AB6WTQC/flfP3Z3Pb0jXtKXzIkEasKR9im+BRJYWVyXGglcgtULlZgdD9oNDnhicQ
	 pBilAAABEZ8wTrgA2lt3tpRJHZQ5YAoSrcMBKFY/o9faM33o8z05IYgLb0J5wndepdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHPNKMbI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBF5606A334
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 19:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHPNKMbI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C089E1F00A06;
	Thu, 10 Dec 2026 19:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930385;
	bh=9ewItsEBDPKlpL3abYZcsxeIO5LvLMqRPLPLPoGTrcE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=gHPNKMbI0GARvVG4EvlCZxPZYe0t/i+KS1TNoDQrXM5c82fWyNHup9YNqas0tKxXa
	 fl7fs88F2uaX7bULVFmwJydMfnj+E/Z5fFTDAIgBarY9ZRFY9ZN9/ZJznUEzZ9OaL8
	 3jCAV37HJhmuQ1GZfftN1Uff7pbayfLHyFjofw8H4tdZxxWTHq30H8q9UCpA9PFwFp
	 koMeLK7A6rfcvGfOus/2kRy8hPF7cO9nCkHTfMqdflIFDkoxFYrfbCafR2jCzJ9rMR
	 O0JLr9Q2hUbEO7PhMU8zW1TXefZ7p3T0j16x/eKFTlKc2QefWX3+Sctt2nOsuKQfwr
	 pCND9pv7b6wHg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 5CA18780069;
	Thu, 10 Dec 2026 14:19:44 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:19:44 -0500
X-ME-Sender: <xms:UPsaa0S5rHdqdWQuMvIbMDUNWCEDpzopq9tP81qm2E2Z7WPCjDIqtA>
    <xme:UPsaa8nNPMHYm6gFK8Mjvb_r6wNGPbo8nh0ZnhqDeoCKI4mchbUzuQ468elhEueYJ
    qxkZe281Q7Q-2lt1StLaN73eIkDj6NA3WNIWQjSdor7HdjWyLaMxTSB>
X-ME-Proxy-Cause: dmFkZTEf9Z/DacRFvMPVO+FaoiFkziHWclkiVMcl0bZPbHy1J+fnbNGUgLCA7yuw9IgB+r
    egP8thqI7e1OoMTFUmUhnnEWi18rPcG04WTrRiYywQRlEj4pXSokQn/wmG2wXRat3fhbIO
    p6JjOQ2QxFO7snKTQAMtc+bfzVB5mSxvAhCrZvLrYd8A/wtAsQGRT/fst6vj0PkxF/VofY
    TA5vkfABFgi0PPrdmI8ScO+6WoEQtHOxaucWZhUK4XRDM8RuHfzF05EDn8jEo1O9BDYhJx
    NWyS1l6bMOhj2D/95XPVl8DYfMhv5FeVXtfa9jhea1mnYLExXiYuFMiwOzD3WSTOMNqMUH
    fbsmA/vdWDTuNdad8hW7jkUUq5lWh5rza2QWTqMhFsp+b68QJzWPhctY/xan/3zqlo/LAV
    01un/m+gBIEfUgDNz9ntU7/AoGTa+TDhPwy/dxMfEz/Pao/VGqdwzqc7JF0EX0yBInhfOG
    qwq9wYlWK7mw5Zg7C3aGnujNSTSxO/nFAvymFCyHlG3JQiWR41kl2CbhX/3lSTPknobv38
    9MRssLccseeLXJ02SJ9JXjNVJVZg7gUYofI0XPujNWFvyvYq+lAAi4Urz+PyRxJg+6rFZu
    14WqCVNYUgMG2ALKCV/mWrqjabqfqEcKWLGwlBL2WtqJN0nBUB1j5ZImzrVQ
X-ME-Proxy: <xmx:UPsaa8Ru6R19zMhoMOKYbpzTeqcPHOOKIbMoEs_UmK4qVgLX_AvBoQ>
    <xmx:UPsaa0tgyBmiHXKp3NR0p0RgVku8SPxPb7kSx3fIfhV6jhnyTqefWQ>
    <xmx:UPsaa43YAN5hXDL56K1X1It0xy6DL4l7eLxuqZ6TEd6E_ZvY2_TGbg>
    <xmx:UPsaa1XmtC-_5Fq5SD_BS8_kb53Gulcvtd2pKtH4-TrptxR-CCYqog>
    <xmx:UPsaazJMls4B-bxnvYyLRrGx3gqQRfxNY5T8-lzb3W1YvhHMPJujKWeO>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 31F80F60088; Thu, 10 Dec 2026 14:19:44 -0500 (EST)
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
X-ThreadId: AhByru_Zg9jV
Date: Thu, 10 Dec 2026 14:19:23 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Carlos Maiolino" <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Christoph Hellwig" <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>,
 "Dave Chinner" <david@fromorbit.com>, linux-fsdevel@vger.kernel.org
Message-Id: <20261210190441.31702-3-mason@kernel.org>
In-Reply-To: <20261210190441.31702-1-mason@kernel.org>
References: <20261210190441.31702-1-mason@kernel.org>
Subject: [PATCH 2/2] xfs: don't retry aligned dio after submitting data
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

XFS writes data to the wrong offset if a block-aligned direct write
hits -EAGAIN part way through.

xfs_file_dio_write_aligned() returns -EAGAIN if O_APPEND or RLIMIT_FSIZE
made the write unaligned, so XFS retries a blocking write that fails
with -EAGAIN. But -EAGAIN can also come from a ublk server, or from GUP
if the writer is killed while waiting for the mmap_lock:

    xfs_file_dio_write()
      xfs_file_dio_write_aligned()
        iomap_dio_rw()
          submits part of the data
          returns -EAGAIN
      xfs_file_dio_write_unaligned()  /* iov_iter isn't reverted */
        iomap_dio_rw()
          submits the rest at the same ki_pos

If -EAGAIN comes after all data was submitted, the retry can return 0.

The fix used here is to treat -EAGAIN as an I/O error if any data was
submitted.

Found via code inspection by an LLM, tested with a reproducer written
by an LLM and also with fstests.

Fixes: 3779fe1637ab ("xfs: recheck direct write alignment after write checks")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 fs/xfs/xfs_file.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index 1f30aa923d4a4..8a6c7b8f04e0b 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -706,6 +706,7 @@ xfs_file_dio_write_aligned(
 {
 	unsigned int		iolock = XFS_IOLOCK_SHARED;
 	unsigned int		dio_flags = 0;
+	size_t			count;
 	ssize_t			ret;
 
 	ret = xfs_ilock_iocb_for_write(iocb, &iolock);
@@ -746,8 +747,18 @@ xfs_file_dio_write_aligned(
 		dio_flags |= IOMAP_DIO_FSBLOCK_ALIGNED;
 	if (mapping_stable_writes(iocb->ki_filp->f_mapping))
 		dio_flags |= IOMAP_DIO_BOUNCE;
+
+	count = iov_iter_count(from);
 	trace_xfs_file_direct_write(iocb, from);
 	ret = iomap_dio_rw(iocb, from, next, dops, dio_flags, ac, 0);
+
+	/*
+	 * xfs_file_dio_write() starts a blocking write over on -EAGAIN.  That
+	 * only works if no data has been used yet, so return -EIO otherwise.
+	 */
+	if (ret == -EAGAIN && !(iocb->ki_flags & IOCB_NOWAIT) &&
+	    iov_iter_count(from) != count)
+		ret = -EIO;
 out_unlock:
 	if (iolock)
 		xfs_iunlock(ip, iolock);
