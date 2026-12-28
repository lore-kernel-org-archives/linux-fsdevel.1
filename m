Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468712;
	b=zgf9OBVT7ajerzxMF5aYf8KT+CktYmGs5iRHnd78ouHAkOvaVy5x1BQM82WOmjYA/y+x
	 SZ05SwHiNoaGyYjhg7u1aiaEg+LZ9JSeXaZQyKnKROUbwPHWJ+yf5xpabzOffeF1wo2Ab
	 OOlV3AJXAzfLFiOXXlZb5d3ljTsAPncz0Gk3h82RkKy/ZsYYDeT0X2ysqlgnvXz0qQDXI
	 PyUczQZYka9GO+otKzM6SxLR7ANo/SY+A/4MAEGS+PUYvwNOfeMfA/Qqxx3hYt+fJjUDu
	 bAQrXl+Urp/sueRzlcBGdgFlse5AsotAzqtcBntF3ONmxWAIr2+RBo9hKk9FtXqaSYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468712;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mBNjq1M2dHEol6fP0Ar8zovMhTyH2+a9auR34of3JLA=;
	b=yHM/68fmoBPNg3GvuVhcROT+ULK9v4hpEGlSxD6aGGezWoQDGsnJc/a/hSHmj5PdvEqN
	 aDNshYeHNIhJtxYZng+7pY6F0ANj58bBkymZxCTY2CqYfL2ufJs9xuki72GclLcH/6VUe
	 0AXWgKeIJ2+wj0xWaZmC+r+72Imeb1X1vkJlgv0ymYIaeWJ2VDkMY6dZ0NVNJL5ecQf2j
	 2HEBOU8bmu4LVdua/ZsYhFPb8F6BEkT8kDyKadmN08P+HakoMOuBEBdK05ypODZCLFXWF
	 xMuOHhonsReJZ7C025/NS+d2sljYC1AtbFPavDt+HoCKTyXFAX0d+0shwCv9dL4C47Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=YQZ+3XZn;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CC97606A31F;
	Mon, 28 Dec 2026 14:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=YQZ+3XZn
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id E34C3C92FC; Mon, 28 Dec 2026 23:38:29 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798468709;
	bh=vCluUnZ6iCpA5s6D86oACCi7E8bYyXBAESaaOdY7nlA=;
	h=From:To:Cc:Subject:Date:From;
	b=YQZ+3XZnrR0wU17lC/RY8wvAvYvgRRJ80y0X2Em3lzrruuGIj+Js5NFpKoubasiiC
	 G0coAYiygoCP0twI5pSfcteWASGvXFyhAKkfvt5BeIxnGAjuo1C0jC7CF7kX4+IoP/
	 4mr4GPD9OCYLCs+hnNJBA8wJAx2G5B1KKaubSmO7GZwCoMWDiypBlq9KJZ9azRlyAf
	 /p9qK0LISEk2meI41mJWM5IPXDzt1Kk40WNjnfMpx4wS3Zbit4fMKrlfrtRDqWB+db
	 tTs66QPxBx1+HPpNUifL/CNFDSrcFAlUUhGki4K7JwYlM+KSHIOA+rO2f9LTKxPX6J
	 Phn7k0/H8Y/cg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] fs/ntfs3: zero a hole that starts at a frame and ends inside it
Date: Mon, 28 Dec 2026 23:22:23 +0900
Message-ID: <20261228-ntfs3-punch-frame-1@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FALLOC_FL_PUNCH_HOLE zeroes the parts of the range that do not fill a
frame, before and behind the frames that it frees.  The part behind is
skipped unless the range starts before the last frame border in it, so
that a range inside one frame is not zeroed twice.  A range that starts
exactly at a frame border and ends inside the same frame is then not
zeroed at all: fallocate() returns 0 and the old data stays.

In a sparse file that ntfs3 has made, a frame is a cluster:

  # mount -o sparse /dev/vdb /mnt
  # yes | head -c 16384 > /mnt/f
  # fallocate -p -o 4096 -l 100 /mnt/f
  # yes | head -c 16384 | cmp /mnt/f - && echo same
  same

In a sparse file that ntfs-3g has made, a frame is 16 clusters, and a
hole of up to 65535 bytes at the start of a frame is lost the same way.

Take the part behind also when the range starts at the border.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/file.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 2e37acc6f..612dfa4cb 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -579,8 +579,8 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 				goto out;
 		}
 
-		/* Zero tail of punch. */
-		if (vbo < end_a && end_a < end) {
+		/* Zero tail of punch. The head has it if both are in one frame. */
+		if (vbo <= end_a && end_a < end) {
 			err = iomap_zero_range(inode, end_a, end - end_a, NULL,
 					       &ntfs_iomap_ops,
 					       &ntfs_iomap_folio_ops, NULL);

base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
-- 
2.54.0 (Apple Git-157)

