Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220814;
	b=sAPGoP7pScnSN3p5CDuw8ZigBTAKTljs33QxxZh6WakWtxcQchWI0oB8AxzzMeJy41kv
	 pyPH6z/Nqjbc++AatB4swV5OkzoVJza0LW1NnHmHLm4aT9debn5U6XK5gqarq5cqioUsG
	 VlhytCtmTk+k4c+/omjP5HSiwtqRoK/BVbl36JJi9KFcHowlZ6Gdi6e+QYdOPFAqyFrEx
	 hQskknGpfyOPLphTzT1OxHyv34EBHW3xJmg+mh8MvzzkQR69njVObt/AunU3v83awKVxG
	 pdGUuQWkoFs7HhLxdUlgiB0wQb9VGoltkxYeaKU9DMy+85pS5G3uvnV4gECSnSqplbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m034SbyDiqSF+NYcLYnFe+ii7s5ylgn3FZ0KewABISE=;
	b=kS8gvoEdz6pZ5kQb5DOaGMVYFWBDk0nlTpAUy4y5BPtdILgx1qCwyn3nPoQ9HFhssIiZ
	 VZ6Ym7g0ewsANy+wH/XPx+oZEm+H/9rRzgtWBij/jFh+Y/YaNRowlBuNPjQxJTco8bZbo
	 1dNMpsv+9vvd1T/posphlOizaqh7065q63xayjV/7XHZGchY2liwW6EcR4YFo9k1bgGp7
	 ByAeXt1pYlvplfSx3wY3+wPQCvxbdJiIsGLtBvHPHzw/YnH/OEri2GdsK64muYgZ5h1nA
	 6ZhLuYhJ7pNwimUiFxPGGR95pNqwWQz/sXexRd6gptyPM5RiLnO3peDm5m4Wb8W/I2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="UhQLR+/a";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59F8606A320
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 17:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C59F8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=UhQLR+/a
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f151f8c807so1158221f8f.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 09:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220812; x=1798825612; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m034SbyDiqSF+NYcLYnFe+ii7s5ylgn3FZ0KewABISE=;
        b=UhQLR+/asj9wAdL24w9fu2Sh89Im/8nU8sNh/XYDJKujhLa5Cx6rUbIZUMz/vMV+qu
         +Dq8xVysko7ZWh76Ks1/rZewZoSxJ2pY771nBWIaFk0Vu6HyJeOi28u7chCnPAyXbuZY
         ayfdZPucZ0t83ltrh+Eo42rpi43iUcXYT0BjtFNu9qT3xKAdveL2sQS1JGyFYm8OPJei
         vC0G2Csv3zMrAYSyXvm2EXtkDzfHcH67aMC/xfIQKRb4dG/BMMVGCRDK3Pf9Qf3+ON8M
         GrN+ZIeOrn5ETh8kNN+J1XNof3TqVmsoimuXYwXGn/NWyMvByDznBoTuSJ+FlbLEi45l
         HecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220812; x=1798825612;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m034SbyDiqSF+NYcLYnFe+ii7s5ylgn3FZ0KewABISE=;
        b=UFS5I59B38Cpy7Zcw0pzKHkXCZukJ5il62ddu7kAj4mEdkY8EaFE0P58SMDXq3eyrX
         A4qd60WlbfYP2bnGdtewBHhA/5S6zJVRm0/E1aWHqgvlTBz1s2/ikbFQOMqSkBX49Xaz
         eVuJ34yao/EacKya57gZTqw+aFnykgTKjs2mDf2YGuX6O6HboAsmcb34mpNj5Ujy1k4u
         UMD90zXZoFO/5WCqtcYM80OPfRKrHsrdapkurE1NdbChV68QhAbSyR+5Jd9qvLiwOjWw
         UC0Uz5SgAEVIxiWl/E/TiaeDzyCUZDe9SpR995tTsOMX5Gm+VvfjC5EUtQckFLAYl3ZU
         iVtA==
X-Forwarded-Encrypted: i=1; AL+hErG1Z5kKuB+44UlhEw/l5UT+tdDgKG820l7hcdXMTvcVn2uamnI3MBVsMWsE0Sm1kRVqejWEXEJpvhQnG5/+@vger.kernel.org
X-Gm-Message-State: AB4q+uFb1kDMDYteXzWQgzd4ogY2uZ9Had57AuQcvSjEaG15u7Maxrk7
	N9E442LcevAm3cDjtZHi1UhIZAiRYZfsGv2IgAzxbn7WKb/aluMuKeor7X/rTc8oo9M=
X-Gm-Gg: AZFdTZfBs5PsOXD6wduXCpD5ZaAmq0lY9zSG5rpMB2ikUB0fIdAeXRam8Q+Rj55vVVa
	Wk2QWwSaaRgqcdQ7kbAdfYBsDy7YpjrAtUiFvbMsZxNMKWgCDFOzlXwRuEP1wvBUmAZqfrqlLBI
	9Fodu5XxZgj3E+e5jGPUyi6FJn5M/+IZKc117x58YKUy3eIIcHvgN1bCrOFPYQ05HD+k6+JuK/Z
	jcjnwgkAWojzlM26FxHOgDoxiLk07pbIttCRXWqQCA6AbCMrA75X7mQo6TmBLP65Baad0ayw1U/
	0qFkYCDkc/p56+8u3nflHQuSkGhHIUACqeUlB/FpashYhYmUUhPOvbCAjlaR/xHvFm+7HbCJLen
	aIW9CNh+ES+39+yR4SpFmYzh4Nu90/Ybw6a3UzhekCP6PKe/3hCpsUvtAgiibL09Jbc3+J9GQT1
	qMwrgm38XnUbdjRl7x8M6rre14/T2c+ZjLSFovDD8DN7i6HIUKd8y5FfopD5ZMyV9Gmlw0RuyZW
	y9HPN3ha0ySEcASaTP4m74Grurh/E4L/UFg1h4wFrJaaWCw+5QCsKlP7tSdjkwY5x16Hwrv4qvo
	e6VX3OdGvHSNJ8GDnx5yJoHOH6/q9HLbB42jSJnZaWk/WLHO2MQa9zWfHu2T6tEvnFe1MNtcsZ/
	3ma9CpuI7W9gkHVzGF3BZ0w==
X-Received: by 2002:a05:6000:2502:b0:4ef:debc:4051 with SMTP id ffacd0b85a97d-4f00dbfcfe1mr21723810f8f.25.1798220812224;
        Fri, 25 Dec 2026 09:46:52 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm43495829f8f.23.2026.12.25.09.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:46:51 -0800 (PST)
Date: Fri, 25 Dec 2026 18:46:50 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 2/9] loop: report holes of the backing file with
 SEEK_DATA and SEEK_HOLE
Message-ID: <d908b2bc88b754c3ee1e1b0f8b26723077978e24.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

A loop device over a sparse file reports all of its range as data, so
tools that copy or verify the device read and write the holes too.

Implement ->seek_hole_data() by asking the backing file, with lo_offset
and the device size applied. The query uses a second struct file that
loop_configure() opens from the backing file's path and credentials:
llseek() moves f_pos, and the user's backing file descriptor may still
be in use. If that open fails, the device does not support the query.
The device is open while the callback runs, so the file stays valid.

A read past the end of the backing file fails with an I/O error, so
that range is data, also when the backing file was truncated after
setup. A backing file without SEEK_DATA support (-EINVAL) is all data.
A backing block device answers through its own ->seek_hole_data() and
writes back its dirty page cache first, so stacked loop devices work.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/block/loop.c | 52 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 51 insertions(+), 1 deletion(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index 0754c2b0aea0..cf44d3a36c7f 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -58,6 +58,8 @@ struct loop_device {
 	char		lo_file_name[LO_NAME_SIZE];
 
 	struct file	*lo_backing_file;
+	/* second open of the backing file, so lseek() leaves the user's f_pos */
+	struct file	*lo_seek_file;
 	unsigned int	lo_min_dio_size;
 	unsigned int	lo_dio_mem_align;
 	struct block_device *lo_device;
@@ -985,6 +987,7 @@ static int loop_configure(struct loop_device *lo, blk_mode_t mode,
 			  const struct loop_config *config)
 {
 	struct file *file = fget(config->fd);
+	struct file *seek_file;
 	struct queue_limits lim;
 	int error;
 	loff_t size;
@@ -1002,6 +1005,12 @@ static int loop_configure(struct loop_device *lo, blk_mode_t mode,
 
 	is_loop = is_loop_device(file);
 
+	/* Without it, SEEK_DATA and SEEK_HOLE are not supported. */
+	seek_file = kernel_file_open(&file->f_path, O_RDONLY | O_LARGEFILE,
+				     file->f_cred);
+	if (IS_ERR(seek_file))
+		seek_file = NULL;
+
 	/* This is safe, since we have a reference from open(). */
 	__module_get(THIS_MODULE);
 
@@ -1060,6 +1069,7 @@ static int loop_configure(struct loop_device *lo, blk_mode_t mode,
 
 	lo->lo_device = bdev;
 	loop_assign_backing_file(lo, file);
+	lo->lo_seek_file = seek_file;
 
 	lim = queue_limits_start_update(lo->lo_queue);
 	loop_update_limits(lo, &lim, config->block_size);
@@ -1111,6 +1121,8 @@ static int loop_configure(struct loop_device *lo, blk_mode_t mode,
 	if (!(mode & BLK_OPEN_EXCL))
 		bd_abort_claiming(bdev, loop_configure);
 out_putf:
+	if (seek_file)
+		fput(seek_file);
 	fput(file);
 	/* This is safe: open() is still holding a reference. */
 	module_put(THIS_MODULE);
@@ -1120,13 +1132,15 @@ static int loop_configure(struct loop_device *lo, blk_mode_t mode,
 static void __loop_clr_fd(struct loop_device *lo)
 {
 	struct queue_limits lim;
-	struct file *filp;
+	struct file *filp, *seek_file;
 	gfp_t gfp = lo->old_gfp_mask;
 	int err;
 
 	spin_lock_irq(&lo->lo_lock);
 	filp = lo->lo_backing_file;
 	lo->lo_backing_file = NULL;
+	seek_file = lo->lo_seek_file;
+	lo->lo_seek_file = NULL;
 	spin_unlock_irq(&lo->lo_lock);
 	lo->clear_limits_reported = 0;
 
@@ -1188,6 +1202,8 @@ static void __loop_clr_fd(struct loop_device *lo)
 	 * lo_mutex triggers a circular lock dependency possibility warning as
 	 * fput can take open_mutex which is usually taken before lo_mutex.
 	 */
+	if (seek_file)
+		fput(seek_file);
 	fput(filp);
 }
 
@@ -1786,6 +1802,39 @@ static void lo_release(struct gendisk *disk)
 		__loop_clr_fd(lo);
 }
 
+/* Reads past the end of the backing file fail: report that range as data. */
+static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int whence)
+{
+	struct loop_device *lo = disk->private_data;
+	loff_t offset = lo->lo_offset;
+	struct file *file;
+	loff_t ret, size;
+
+	if (READ_ONCE(lo->lo_state) != Lo_bound)
+		return -ENXIO;
+	/* Pairs with the wmb() before setting Lo_bound in loop_configure(). */
+	smp_rmb();
+	file = lo->lo_seek_file;
+	if (!file)
+		return -EOPNOTSUPP;
+
+	pos += offset;
+	ret = vfs_llseek(file, pos, whence);
+	if (ret == -EINVAL || ret == -EOPNOTSUPP)	/* no hole support */
+		ret = whence == SEEK_DATA ? pos : LLONG_MAX;
+	else if (ret == -ENXIO)
+		ret = LLONG_MAX;
+	else if (ret < 0)
+		return ret;
+
+	size = i_size_read(file->f_mapping->host);
+	if (whence == SEEK_DATA)
+		ret = max(min(ret, size), pos);
+	else if (ret >= size)
+		ret = LLONG_MAX;
+	return ret - offset;
+}
+
 static void lo_free_disk(struct gendisk *disk)
 {
 	struct loop_device *lo = disk->private_data;
@@ -1803,6 +1852,7 @@ static const struct block_device_operations lo_fops = {
 	.open =         lo_open,
 	.release =	lo_release,
 	.ioctl =	lo_ioctl,
+	.seek_hole_data = lo_seek_hole_data,
 #ifdef CONFIG_COMPAT
 	.compat_ioctl =	lo_compat_ioctl,
 #endif
-- 
2.53.0

