Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679209;
	b=2tc3gX/pi1sRVcEceXk6tDLtcozbOUSsjbw/3hv+/PHTPlielIGvLJRbfcVLOoyiZWef
	 PGcmrpuLnsdlRmucX4TskAFrs9c3j72iFGVwnz0FjCSCm7rWIIvzCltgAwLfU7enkHI/8
	 hYL4uYhXd09WXWG2N3c+3zHNKpOszIm8gbkDm2eZtkzSXO0PRxezevOYXulbzUO9zUZrV
	 yEDke+06uDbjBf4nUWoDVaryJXb6fg8z8FDsMNpwmFixnu+q2uuF4gWi1Q487xmpBJVCM
	 gazN0WKLU74rgQZFvu9h3Tez6xfzlCaCoBCnF64HV7MA/NouiNFHU5R5JN80iyfyfXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=RRGTyD6X7/JPtwd1kQkhQzrx1bMvnIdsDBWrWILfkJY=;
	b=mwDauKrT95U5dpWM0NjP4O0EOvY7d12fKOqy0kXMie3ele2LsuaTn6oRTefj6Kckk/Yj
	 9x0p6aUHu1JeoC9osAD4p0Hh73bXErvBfTVXuwJI4znrf2r7yuZJjtlTp2l3UM8icg9VA
	 riJ6DrowsWG4BWNaz0IEvj4626tXkAm/Gto59nUix20vH7qZGrsfGcNQ/63tNKY3XtzxL
	 J80GD3xb/Gd39Ito46UTztWhKcT2+Gfjc5DFTa2YDHphqJH37BPYs3H91fHVz0Wm1FITp
	 41N57eRqng7RWuLExbNmcD9GCAcMj8TDw2el40slbRolt1P9yFJubzU79YASU5e6dGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iY0HF3ue;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB2D606A31C
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 21:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB2D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iY0HF3ue
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so6931312eec.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 13:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679208; x=1797284008; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RRGTyD6X7/JPtwd1kQkhQzrx1bMvnIdsDBWrWILfkJY=;
        b=iY0HF3ueFkXPf307Ikve+NkqcBpGTC4wV+MlDtJ03kmtG6HDIL9oan9eiYLOU1hR4Q
         bVuS7WNs4zdbjyhgUcw/ylIhgb8EBA0tgNi947hVLptngbpKZ4Fn30/pYVSWxIvaYhOh
         OgnKp0NPgPuC/dmFX1r4XrVm/W7QBTXs3bhSVn7effc3Sp68eBJLh0VhS6P/IUV3VR2c
         e+PRe7N67X77O2GKT4SLHP0Z8LcPXOc6xcjLFtpG1dzXvj+YcNDMBgU1RCp2r+4qNk1I
         PPY6RUqDF+k+BPKO77iRlygmGWO0BrD0rAM4nRFhW60jD6dkejRocKRFx0epiOStKYqR
         OQcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679208; x=1797284008;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RRGTyD6X7/JPtwd1kQkhQzrx1bMvnIdsDBWrWILfkJY=;
        b=DAA4iSd/YsGLIuyvLiDVazC64/3vakxTsFxWpCf5WzGrO+QUlOLIlL6jD77hKrFppb
         Hwc/LwMiHBDsocGYDdu6RWrY4uF16D+ejPXHSX/Wm8sRR3xBG0mjsHUBZQsE+J6Az0pX
         S6YEDfMhEa8xUXVR/3cplj1TvgG1IYAFFoc8OIJZBjPlA430lkXPaMC1QHSuAOD1tZMN
         PUes4RU+2rrqjsPZT0ptr6O2DxrJp1pD/Lp7tLtHNwENGk6cFS5qCL7efjjdidzVSsXb
         rda/DNRDUdWREdZ0SsZI3gndScabe9Ftra0woeCmAGMapn6s1zQ761LXZRvcuPiJjdOF
         +Uxw==
X-Gm-Message-State: AB4q+uGDTcOtURrXKo3rWVrwmTYjaVrTSlmJQFyW2mcJIP2CPnKf22Wk
	NWGB3v4sdRwuIus1hbrKJFhGGI+mSlSY2od3q90OlRRb0BK37tysY6Wlb5mBtPocKTHVMJvsxnc
	i6Rh79kg=
X-Gm-Gg: AZFdTZf3OA7v4Fr5wpveQaRj77b25tIxxwGzLJ5kHyFcdflKIl2KEdcw5C81oRZ9tO1
	RFHzr8uCH92tosHN8zfdiiJzAGHH+f0WfOwQUXX8UNj34QluoL+Tt857OlxDv5/b5j2xwW7pxKm
	d0vJu4Etr7IaMEdkXgCLkdF6r3hH4B60SsSO2Z3Kgxr35DtdNpXMz42vW6SLhkpnQCvPpI6ePlv
	XqxzD3s/hhno+vd7nj99KRqg3xkeNGTwwrO75jnKSvISKZn7Gm6XsYG+tJ6YeTAeKdFZgHTGRUz
	kioyowXYaM0CziX5SMuVrrszo+Z7d6T4L1N/3x5AaWc8jKXdqlSDkevAcFBprG9zstfYR2dVYO2
	B9/OuN3/j1uy8zSZ//EnUQzEByeAsDkA4OjMJJWnnB1myv10at6DgK1RcwqR9LP+g4dyo3DWGj2
	+uYtiRVRQjnzb+kWZTubfJvOrFifz54Bh4l3RWL0UkQHdQMoyj/7LD03aaAnKbPTbSLCxGZGmG7
	ty/w0HBtWilSHulZg686gjkZ8wlHU0up+jlB+tadFQOqfGBMY568zDRsNjUzhgCU6Klc5HTdsRt
	vkoc7RklYlusgQL4q+tZXhlG5DBGg+SmOdmuOYM3XD+Lzi7lhtmGufl2lkcJTDPqHx/R4Iy+jjq
	lgW4F9KE1KMGV3v3TPzbhZ//crTFAKy+mmLNBqb8BL5fei1G5
X-Received: by 2002:a05:7301:710:b0:387:27c3:7fae with SMTP id 5a478bee46e88-3875215c4bdmr11281649eec.30.1796679207872;
        Mon, 07 Dec 2026 13:33:27 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm43107325eec.9.2026.12.07.13.33.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:33:27 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:33:27 -0700
Subject: [PATCH] eventfd: convert write to write_iter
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
Message-Id: <20261207-nowait-eventfd-v1-1-d9ea2777bbeb@kernel.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMOQqAMBBG4avI1Abi4AJeRSxcfnUsoiRxAfHuR
 i2/4r2LHKzAURldZLGLk8UEJHFE3dSYEUr6YGLNecK6UGY5GvEKO4wfeoWWkWdcpNAphWi1GOT
 8hlX9223tjM6/F7rvB6UyoqNyAAAA
X-Change-ID: 20261207-nowait-eventfd-eb2e65274e04
To: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, Jens Axboe <axboe@kernel.dk>
X-Mailer: b4 0.15.2

eventfd sets FMODE_NOWAIT, but only the read side is iter based. A
->write can't be attempted nonblocking, so io_uring hands every write
to a blocking eventfd to io-wq. Convert it to write_iter and treat
IOCB_NOWAIT like O_NONBLOCK, as the read side already does.

Like read, a vectored write now only needs its iovecs to add up to 8
bytes.

Cc: Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 fs/eventfd.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/fs/eventfd.c b/fs/eventfd.c
index 52426795752e..8993a9607b9d 100644
--- a/fs/eventfd.c
+++ b/fs/eventfd.c
@@ -244,16 +244,16 @@ static ssize_t eventfd_read(struct kiocb *iocb, struct iov_iter *to)
 	return sizeof(ucnt);
 }
 
-static ssize_t eventfd_write(struct file *file, const char __user *buf, size_t count,
-			     loff_t *ppos)
+static ssize_t eventfd_write(struct kiocb *iocb, struct iov_iter *from)
 {
+	struct file *file = iocb->ki_filp;
 	struct eventfd_ctx *ctx = file->private_data;
 	ssize_t res;
 	__u64 ucnt;
 
-	if (count != sizeof(ucnt))
+	if (iov_iter_count(from) != sizeof(ucnt))
 		return -EINVAL;
-	if (copy_from_user(&ucnt, buf, sizeof(ucnt)))
+	if (!copy_from_iter_full(&ucnt, sizeof(ucnt), from))
 		return -EFAULT;
 	if (ucnt == ULLONG_MAX)
 		return -EINVAL;
@@ -261,7 +261,8 @@ static ssize_t eventfd_write(struct file *file, const char __user *buf, size_t c
 	res = -EAGAIN;
 	if (ULLONG_MAX - ctx->count > ucnt)
 		res = sizeof(ucnt);
-	else if (!(file->f_flags & O_NONBLOCK)) {
+	else if (!(file->f_flags & O_NONBLOCK) &&
+		 !(iocb->ki_flags & IOCB_NOWAIT)) {
 		res = wait_event_interruptible_locked_irq(ctx->wqh,
 				ULLONG_MAX - ctx->count > ucnt);
 		if (!res)
@@ -306,7 +307,7 @@ static const struct file_operations eventfd_fops = {
 	.release	= eventfd_release,
 	.poll		= eventfd_poll,
 	.read_iter	= eventfd_read,
-	.write		= eventfd_write,
+	.write_iter	= eventfd_write,
 	.llseek		= noop_llseek,
 };
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-eventfd-eb2e65274e04

Best regards,
--  
Jens Axboe

