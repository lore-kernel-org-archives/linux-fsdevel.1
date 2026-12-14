Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797220671;
	b=2K0wvjU1u64pDq2c87NJfVO6nEEToNMqaMX6jHBmz267oIycF73L1wEsLXwSOw92YSNv
	 zOrRaOWnO8jaQnky5iF/9+9ZqH9xw+5bbGeaZQWy8bepsSlJj58PD6aZbLVQcXbL4pOLu
	 QtWXftnqDWvNpIVMYbcKV2nfHi4K6eljgg5y0oZdGfmCBMAQ387Jwr7wdGb5AfPyC9Idh
	 2kOLrY2tpmMlkkpUaqsX8HkvewMjJ8OtPEG2J6PGYD9rbSWPOXQvwJj1Q7JLSniUH5TYl
	 1d4oNWhzdV2Dye40M2bu5BhdS/nM0Mmnt++RUujzf1H/Q9fWTAKpZCKsuSYxwBqaSDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220671;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WRfEc+yR2WaA5vM53SaLoKaBnTILKV68P4avbWiKjP8=;
	b=XvZ0K32yFaKxHvwWZTJpY6f4i9Bxfnct+67SJdusmQLu4InAHggBmFvNh76tv3Djm6gc
	 WCOSlkistzLXOD21rbSER0/sl6fckg3Z+LpdjPQcQrgCmCLa9zzCn2fS/mSvXs12eE/fE
	 AElDYJ0MWAXGXdpoPsMHY2TTYOHggS3LZQKk2sumC/qr5m/4xGGGUfY+JPwWGgVOLH5Ps
	 eAfvbONOiqBqLlhMuUFSl0iVER0yCjeeU+RXh6HYJ2H8EHa5JhfW1gdVi35zJYVrQD5XM
	 ce4vFjy9Wj1dUrfobd7T9j7f3OnOgcEJqbFF+vwBLWUddC3jWnyyRbUuH31bdtEb+Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAkb9zDo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D075606A31D;
	Mon, 14 Dec 2026 03:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAkb9zDo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797220670;
	b=v8C3ny4fCiLUuINLr2cmXdIyleIbrdUgWNZzXGmZiqlEUzT2pZUknth5tf4vzBvWpwqd
	 B40LqZIFDBFvghESWYugWyqlT9DnelHCbQUvBdKtZ1y4k10EWarhMLzPy3Oi8twKZXEie
	 SBJ5Wmp63eRRagiTtuAOdlfJmJvhnqr+Ii6JBXkMF2VVmgIr51f9ScCbOFMHRgrGfMmPh
	 e5k+YpMxB+ZHZlePfC51rVHqnupbzEEPM+vIYJvMy43RHyP4BF6D66BOts9XYMJrW/Z5w
	 OcKRVnDgCSGGo7yDZZEor4IDetA6qkZPfwWjNGzq1wNouzf6V3rS3KDZRflwdmyD45A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797220670;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WRfEc+yR2WaA5vM53SaLoKaBnTILKV68P4avbWiKjP8=;
	b=hzaMJB5Jlk3XlLy1KF0sI6l2RJ/34DNwPIBnZ5dbmGyj6oyiTc/esvA4srzbdctGtjlO
	 xQ8bsJu0dwql4bsXrFhswJwRq2vDW3VErW+tkhh9w7rqiWbgY6KEmlb9sdrS9XRqXqYV9
	 OQLp22z6xcIoPNA61X8LNieU7g44cK8fKYtZL/qZFibbEGC2zKjk/vkI7DdcIAfj5WZWR
	 n2NdWM7PGqdCAApZKDo0D+Puk+hrjK8VrTi2xdu9UhNEi+A4otjjll6yNmhvNMMOJVXxj
	 zXSeRvZIa0JAxDVApMpgrKTcbCki6ZPL8Obmv4HDIfIUcBQoafgeGA0AvfKAa4SVtLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A00D31F01563;
	Mon, 14 Dec 2026 03:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220670;
	bh=WRfEc+yR2WaA5vM53SaLoKaBnTILKV68P4avbWiKjP8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=BAkb9zDoIBi1Qx3BP/we0Ukd9TDA5nmZn3WQzaixcFYEsCjLPlFwZvspINpfDoaKp
	 8wJoqT7T5t27PdqF+SnkaJRc8uRuB1OlA1tY1k9ceVcN/xTBOEscYPIQlxS4P6IKK2
	 wLlucyJ9txGncFvkoPb446GIzJJmw4AOJXRWV1Lxbnf/PwQ+FkCJAbgGHW0MdYY+dM
	 MfhXZX9Y9bKHEE5KeMA21+j8n6IJ4GB0EuRdXpasovBW+8UuhBJZ2zntj7KX2TbLf0
	 6XsVrvs3D2silUEeKDTeE2rwbOnNpX71Qb3c7h/tLbjdj4/oLYaHuXfD1DRuqPVSdS
	 LoGBPJX+1e9og==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3047653909;
	Mon, 14 Dec 2026 03:57:49 +0000 (UTC)
From: Samridh via B4 Relay <devnull+samridh.modal.com@kernel.org>
Date: Sun, 13 Dec 2026 22:57:36 -0500
Subject: [PATCH] fuse: advance the file position of async direct I/O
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
Message-Id: <20261213-samridh-fuse-async-dio-pos-v1-1-290d1ea29082@modal.com>
X-B4-Tracking: v=1; b=H4sIADBpH2sC/yXMwQqDMAwA0F+RnA2YKrL5K+Kha9OZwVpp5piI/
 263Hd/l7aCchRWGaofMb1FJsYDqCtxs451RfDGYxvRkqEW1zyx+xrAqo9UtOvSScEmKPVFjLlf
 bBRegBEvmIJ9fPk5/63p7sHt9RziOE92uYYV+AAAA
X-Change-ID: 20261213-samridh-fuse-async-dio-pos-6110289a4fcf
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
 Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org, 
 stable@vger.kernel.org, Samridh <samridh@modal.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797220669; l=3755;
 i=samridh@modal.com; s=20261208; h=from:subject:message-id;
 bh=0Plj/gQtCEuIqQQz5I68KF5p4Iv7BFDMqUmBF501g0Y=;
 b=reQrQ2Oej4Pz6UpHSQb7soAKHOmt1hhbgfAgHPlr/4OpmMujaw6i6RL1kTVAgT6LVcQIy5Eb3
 9PVErzJnKtCC+vC9uRyQv/fGvBmwuoip/XSwj0/y0wmcPNSxSdFSTYO
X-Developer-Key: i=samridh@modal.com; a=ed25519;
 pk=I3ItLRmIPxYynrapgTe5NRG+jJC28D50c6S+4At2r4I=
X-Endpoint-Received: by B4 Relay for samridh@modal.com/20261208 with
 auth_id=1789
X-Original-From: Samridh <samridh@modal.com>
Reply-To: samridh@modal.com
Content-Transfer-Encoding: 7bit

From: Samridh <samridh@modal.com>

fuse_direct_read_iter() and fuse_direct_write_iter() don't advance
iocb->ki_pos for an async kiocb. fuse_aio_complete() also calls
->ki_complete() without updating it. The block layer and iomap advance
ki_pos before completing a request.

io_uring reads and writes at offset -1 take the new file position from
ki_pos. On virtiofs with cache=never, two 4 KiB io_uring writes at the
end of a 64 KiB file leave it at 68 KiB instead of 72 KiB. The second
write lands on top of the first.

Advance ki_pos by the number of bytes transferred in both paths.

I wrote this patch with help from an AI coding assistant (Claude Code),
then reviewed and tested it.

Fixes: bcba24ccdc82 ("fuse: enable asynchronous processing direct IO")
Fixes: 23c94e1cdcbf ("fuse: Switch to using async direct IO for FOPEN_DIRECT_IO")
Cc: stable@vger.kernel.org
Signed-off-by: Samridh <samridh@modal.com>
---
Hang Zhengyang's patch [1] fixes the io_uring side. Each patch applies
without the other. This one alone fixes extending writes and the
async_dio=0 path. Queued requests also need [1].

I tested with a program that compares io_uring reads and writes at
offset -1 with read(2) and write(2). On a libfuse passthrough with
direct_io, 30 of 34 cases fail on mainline. With this patch alone none
fail when async_dio is off and 22 fail when it is on. With this patch
and [1] none fail, and the same holds on virtiofs.

[1] https://lore.kernel.org/io-uring/20261206093438.2059689-1-hang.zhengyang1010@gmail.com/
---
 fs/fuse/file.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index c64b2a8b5e04..7d55413b8bca 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -659,6 +659,17 @@ static ssize_t fuse_get_res_by_io(struct fuse_io_priv *io)
 	return io->bytes < 0 ? io->size : io->bytes;
 }
 
+/*
+ * The submitter doesn't advance ki_pos for a queued request, so do it here,
+ * like the other direct I/O implementations do before ->ki_complete().
+ */
+static void fuse_aio_ki_complete(struct fuse_io_priv *io, ssize_t res)
+{
+	if (res > 0)
+		io->iocb->ki_pos = io->offset + res;
+	io->iocb->ki_complete(io->iocb, res);
+}
+
 static void fuse_aio_invalidate_worker(struct work_struct *work)
 {
 	struct fuse_io_priv *io = container_of(work, struct fuse_io_priv, work);
@@ -668,7 +679,7 @@ static void fuse_aio_invalidate_worker(struct work_struct *work)
 	pgoff_t end = (io->offset + res - 1) >> PAGE_SHIFT;
 
 	invalidate_inode_pages2_range(mapping, start, end);
-	io->iocb->ki_complete(io->iocb, res);
+	fuse_aio_ki_complete(io, res);
 	kref_put(&io->refcnt, fuse_io_release);
 }
 
@@ -728,7 +739,7 @@ static void fuse_aio_complete(struct fuse_io_priv *io, int err, ssize_t pos)
 			return;
 		}
 
-		io->iocb->ki_complete(io->iocb, res);
+		fuse_aio_ki_complete(io, res);
 	}
 
 	kref_put(&io->refcnt, fuse_io_release);
@@ -1834,6 +1845,8 @@ static ssize_t fuse_direct_read_iter(struct kiocb *iocb, struct iov_iter *to)
 
 	if (!is_sync_kiocb(iocb)) {
 		res = __fuse_direct_IO(iocb, to, true);
+		if (res > 0)
+			iocb->ki_pos += res;
 	} else {
 		struct fuse_io_priv io = FUSE_IO_PRIV_SYNC(iocb);
 
@@ -1858,6 +1871,8 @@ static ssize_t fuse_direct_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		task_io_account_write(res);
 		if (!is_sync_kiocb(iocb)) {
 			res = __fuse_direct_IO(iocb, from, exclusive);
+			if (res > 0)
+				iocb->ki_pos = pos + res;
 		} else {
 			struct fuse_io_priv io = FUSE_IO_PRIV_SYNC(iocb);
 

---
base-commit: a316cba8eb36442d3a7a9d077cae2ff0d23d5942
change-id: 20261213-samridh-fuse-async-dio-pos-6110289a4fcf

Best regards,
--  
Samridh <samridh@modal.com>


