Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310978;
	b=45snKvD9W8u79AP8fdzfleukovwt+VYJ/7jsJWRCgP8IeiD0MJiMA4R4L8+FdYac6ShS
	 5dFZrpv1kRmxkkW9nsd9V5lpmnaWJZAwFc0b8lnJn6GJUPXVe6GX4ryucrhQ85Ue+AWPS
	 4OnqHb+pJwAaAFYK4d7ru4CQkbRCHmYTGLM3lIVO4b4kbqLFwyyhy9mR7gav5Ax2+RoYU
	 vIvo9e3WIj7LgxGhyu79SNM/OUAX4j3L9u9KZCWvy2BglKMXNtDQkcQNLOXQXx4UrUgXn
	 RGoMEZLinLEzoA4H9iFn+2LMP7ZuIq0O/q6JxnWdby54U6PwkJAikvVZMyfIr4wSjrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z4kI8dq89EN9fcZMRQKW3IvQrduAFHSeowJkUgS8FK0=;
	b=tAay0mLMQfqjadItv4X9A3h4p+03aMUuDyUZDEyhcnrkM4hVeYGBl+eIhWo7KvcKY5vA
	 g9iZl/Zln/XKw38n628g0PhfA/KS7T/IY8HCAB1JvjSZUMjc6Jbgn9SaYsNzKdBal0RMf
	 w6UfTN4mUhyZFOh2ZvrYOTUMU2BbJKq15SRa/9gBQgebueXFYn6uoqo/xa9exPWpK6gQ/
	 yl0P8eGMvcNrd7FtUOBwvuclTYxBVhxWgroHtI6yPVvu4yojoa8dXbrvIcKm1uV5LpKjq
	 K9ulC11QuVK34VUdsndAD25GEggDM/4kNUcPDnwl3dWrT0sEJZBmauMC1gBYM+5BA6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgw99sxz;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D882A606A320
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 18:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D882A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgw99sxz
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so37711305e9.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 10:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798310976; x=1798915776; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z4kI8dq89EN9fcZMRQKW3IvQrduAFHSeowJkUgS8FK0=;
        b=bgw99sxz3a/yACq04GExqonDPmvgG0mVJ2muFAzak0c3CCzC1hZOo8vP8QtAqohXIo
         0+dAnKLK3oKS8uqXWfecN3PxFXRboHdGilcJhhkQ4YSDk6VqRoC/W9zs2Xwpq3JyufgV
         dv8Omh9CpRkiHZPwDtL0Eq97lQqMG8/IyoDIww4Ba8fB1Dm30KwwtLFXP+tEtEt9yBVU
         Myq4FJSIIymLDlsr8JrK+y6BVvyeGVnVM+t46UD5/ZvUiHzY9h6HaBd2nTjy+/d+bvoP
         X+F7LQVLPUxC02PH87XKZWAv8E5+cTYVS07dbIqhlKqiOtSpnICobZDDnfw0+aWRKZu/
         f89A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798310976; x=1798915776;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z4kI8dq89EN9fcZMRQKW3IvQrduAFHSeowJkUgS8FK0=;
        b=S0KfqE8mEH2icXibNjQBuaRtFKVehsWCMfeXECh+GDbvW6s2IZcJZuk6Qcd6ka+mKS
         PK950j0y42sFcSKBeoLcF9tJK0J0R4nLITjkmyEqzMKukCSdiRaktgW1SX1HCtzka6ky
         gnZ6fDonvQy6BD0V+pxwn1kvYHg/gXDbNFwpM8LT5iy0IPwfNpywGjC55tiq0OQWh8UT
         IH64Rga6fikTn4cOmzUiA5AOz1P6cM1JrwA53jqJBYQ2dsHINEbOm+Zz7IO42J4w5sn6
         7CkntNFwTuWQveTNZZ1a13nad76+j4+EQN1Q4f0CHlo19wYZdJW8CYUwhBWm3BUXmZi5
         yGCw==
X-Forwarded-Encrypted: i=1; AL+hErHxmQ1YOW3XHjNJ0D+aljE8/o2COCBSwSAO5/8VGSwLK7eIAJQLzJ5PiehWSvDVLDBC+C1EnX9Ro/9zOTZ4@vger.kernel.org
X-Gm-Message-State: AB4q+uFrsN2avW/jMiVYIVsstJ5VL8AuYZQYILRMzzFzX4T/d6DjEyhB
	yDnklGnPjka9tXCHQduaTmS5QMqbFgdYDbUbNtfG+KaK8Cd8y6qHf2NU
X-Gm-Gg: AZFdTZeTR/y7gUb3MkuVh4AykgG1HCs9Nihem6kkeWcI7cVPBJZB+NsTj3p2v4VejqH
	FGFCCT4A2Lqh7wYGnN9Z1C9qzWwnQEoyPPMVLblIriemjmH7D02w2nEYvCXixfIv7uV4aaVZ25G
	ylGVlTwJPqyqeMwJ0IZ4mX2F0kbqol1DdZOfKTJ1BXM5IvoIRqH67WTrzi/F84AHWvYez0LfC9p
	DqCKFDGq2hwNP2qzP97xHjoU7+Fa/RU+QzQUhgEJWcdMyaoqY9Jhhw/XW1HEt0aW9vE4b/362Fl
	/hqMY1xp52WfJ6fges+kMSyiERqKmxBozz3ELlYbQOf7lwasJASijSFcZP/GC3XPiEyx+FUf+3N
	nMhd7AEo7VACSdxcbPqFrFfLzGOs5onyAe7IALHW4xl/tbvSGRc9U4IvEOYGdY21PxNjlTUYzNi
	72sM6wK0lfKOM7ww3cSfhk04kG3AMlTcUZmxiwjlprZbRupqir2PmR7dY2kM1SWWtvMh65pQBw+
	9/yFnZEFSETRR6NhK/xSRFvuU8jvwdK0j5syZV/QaqkDCOaK8ffv+ad1z5AoRLf0nUe9j7520gY
	RXmHY7gr3qF/hZVnbOemN4mE6KJ1eeNrKKPekSmODa/ykoBKT+gDxFlERQKK8/DOdqb7wZ4=
X-Received: by 2002:a05:600c:83cf:b0:4bd:d5b5:db50 with SMTP id 5b1f17b1804b1-4bdd5b5e0b5mr191910105e9.10.1798310976137;
        Sat, 26 Dec 2026 10:49:36 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm50036505f8f.57.2026.12.26.10.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:49:35 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: gmaglione@redhat.com
Cc: vgoyal@redhat.com,
	stefanha@redhat.com,
	miklos@szeredi.hu,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev
Subject: [PATCH] virtiofs: Use one scatterlist per request direction
Date: Sat, 26 Dec 2026 19:49:06 +0100
Message-ID: <20261226184906.441754-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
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

virtio_fs_enqueue_req() constructs a pointer array for one-entry
scatterlists. Requests with more than six entries require separate
allocations for the pointer array and the scatterlist storage.

Initialize the scatterlist storage once. Mark the last readable
entry and, if a reply is expected, the last writable entry. Pass
one head per direction to virtqueue_add_sgs(), which counts the
entries by walking each list.

Keep six entries and two heads on the stack. Larger requests need
one allocation for SG storage per attempt. Preserve the argument
buffer, segment boundaries, mapping directions and retry handling.

I used OpenAI Codex to develop and review the SG layout, generate
failure-path tests, analyze the paired timings and draft this
message.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Tested this change alone against linux-next 1c7085b7b1c1. The
allocation saving is the motivation. The I/O timings do not
establish a throughput improvement.

An extracted model compared 9720 flattened streams and exercised
allocation failures, queue exhaustion and submission errors. In
1944 successful heap cases the number of SG allocations fell from
3888 to 1944, excluding the argument buffer. A synthetic case
with zero aggregate non-page argument length hit the existing
count warning in both models. Real reachability remains open.

Under QEMU TCG both kernels passed normal and forced guest DMA API
tests with KASAN, UBSAN, lockdep, DEBUG_SG and DMA_API_DEBUG.
A separate emulated VT-d test used a read-only virtio-blk adapter
to exercise the SG preparation code on split and packed rings.
That test did not exercise the virtio-fs IOTLB path.

The I/O comparison used one vCPU on a Ryzen 7 4800H, with QEMU
and KVM nested in WSL2. Both arms used identical config, initramfs
and virtio_ring code. Both used a test build of virtiofsd 1.15.0
that replies to FUSE_DESTROY. This separate backend change avoids
a short-reply warning seen with the stock daemon on unmount.

The new KVM study used 64 comparison pairs, 32 per order, and
eight baseline pairs. QEMU and the backend were pinned to separate
WSL logical CPUs. Host data matched on all 144 boots. Each boot
used one warmup and seven timed batches per case. Host times
include a serial handshake. Guest TSC intervals cover the I/O
loop. Verification and final fsync were outside the loop.

Positive savings mean shorter host time per operation. Individual
and simultaneous intervals use ranks 24/41 and 18/47 of 64 pairs.
The latter adjust across six I/O and 80 separate exec endpoints.
Plain buffers use ordinary pages. The other cases use THP.

Workload               Saved %    Individual      Simultaneous  Wins
Read plain 128 KiB      0.156  -0.553   1.311  -3.369   2.231  36
Read THP 4 KiB         -0.175  -0.895   0.999  -1.481   2.195  31
Read THP 128 KiB       -0.124  -3.244   1.472  -4.151   2.535  31
Write plain 128 KiB     0.121  -1.434   1.938  -3.448   3.221  33
Write THP 4 KiB         0.087  -1.727   1.476  -2.807   2.256  32
Write THP 128 KiB      -0.206  -1.874   1.051  -3.519   2.986  31

All six intervals include zero. Five adjusted intervals still
allow a 2% loss. Baseline-only signed medians were -2.39% for
128 KiB THP reads and -3.07% for plain 128 KiB writes. The
earlier 16-pair KVM study showed a 6.29% median saving for 128 KiB
THP writes, with a wide interval spanning zero. That apparent gain
did not repeat. All pairs in the new study are included.

An earlier RFC [1] put SG storage in fuse_req for mapping outside
the virtqueue lock. This change keeps the existing storage lifetime.

[1] https://lore.kernel.org/virtualization/20250221170626.261687-3-eperezma@redhat.com/

A further functional run used QEMU TCG, emulated Intel VT-d,
and a synthetic vhost-user-fs peer serving one RAM file.
Both images passed split and packed queues with direct
descriptors. Per boot, ten write/read pairs transferred
290816 bytes each way. The peer checked IOTLB misses, updates,
invalidation and non-identity data translations. The guest
reported zero DMA API errors. No physical IOMMU or production
backend was tested in this run.

 fs/fuse/virtio_fs.c | 60 +++++++++++++++++++++++++--------------------------
 1 file changed, 29 insertions(+), 31 deletions(-)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index bc177448617d4d9994604cc0f4f90a40df6af2e5..5211ed3271571363993e8d07e08be083d5af6b75 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -1403,7 +1403,6 @@ static unsigned int sg_init_fuse_folios(struct scatterlist *sg,
 	unsigned int this_len;
 
 	for (i = 0; i < num_folios && total_len; i++) {
-		sg_init_table(&sg[i], 1);
 		this_len =  min(folio_descs[i].length, total_len);
 		sg_set_folio(&sg[i], folios[i], this_len, folio_descs[i].offset);
 		total_len -= this_len;
@@ -1427,7 +1426,7 @@ static unsigned int sg_init_fuse_args(struct scatterlist *sg,
 
 	len = fuse_len_args(numargs - argpages, args);
 	if (len)
-		sg_init_one(&sg[total_sgs++], argbuf, len);
+		sg_set_buf(&sg[total_sgs++], argbuf, len);
 
 	if (argpages)
 		total_sgs += sg_init_fuse_folios(&sg[total_sgs],
@@ -1450,28 +1449,25 @@ static int virtio_fs_enqueue_req(struct virtio_fs_vq *fsvq,
 				 struct fuse_req *req, bool in_flight,
 				 gfp_t gfp)
 {
-	/* requests need at least 4 elements */
-	struct scatterlist *stack_sgs[6];
-	struct scatterlist stack_sg[ARRAY_SIZE(stack_sgs)];
-	struct scatterlist **sgs = stack_sgs;
+	struct scatterlist *sgs[2];
+	struct scatterlist stack_sg[6];
 	struct scatterlist *sg = stack_sg;
 	struct virtqueue *vq;
 	struct fuse_args *args = req->args;
 	unsigned int argbuf_used = 0;
-	unsigned int out_sgs = 0;
-	unsigned int in_sgs = 0;
+	unsigned int out_nents = 0;
+	unsigned int in_nents = 0;
 	unsigned int total_sgs;
-	unsigned int i, hash;
+	unsigned int hash;
 	int ret;
 	bool notify;
 	struct fuse_pqueue *fpq;
 
 	/* Does the sglist fit on the stack? */
 	total_sgs = sg_count_fuse_req(req);
-	if (total_sgs > ARRAY_SIZE(stack_sgs)) {
-		sgs = kmalloc_objs(sgs[0], total_sgs, gfp);
+	if (total_sgs > ARRAY_SIZE(stack_sg)) {
 		sg = kmalloc_objs(sg[0], total_sgs, gfp);
-		if (!sgs || !sg) {
+		if (!sg) {
 			ret = -ENOMEM;
 			goto out;
 		}
@@ -1482,27 +1478,31 @@ static int virtio_fs_enqueue_req(struct virtio_fs_vq *fsvq,
 	if (ret < 0)
 		goto out;
 
+	/* Use one terminated scatterlist per direction. */
+	sg_init_table(sg, total_sgs);
+	sgs[0] = sg;
+
 	/* Request elements */
-	sg_init_one(&sg[out_sgs++], &req->in.h, sizeof(req->in.h));
-	out_sgs += sg_init_fuse_args(&sg[out_sgs], req,
-				     (struct fuse_arg *)args->in_args,
-				     args->in_numargs, args->in_pages,
-				     req->argbuf, &argbuf_used);
+	sg_set_buf(&sg[out_nents++], &req->in.h, sizeof(req->in.h));
+	out_nents += sg_init_fuse_args(&sg[out_nents], req,
+				       (struct fuse_arg *)args->in_args,
+				       args->in_numargs, args->in_pages,
+				       req->argbuf, &argbuf_used);
+	sg_mark_end(&sg[out_nents - 1]);
 
 	/* Reply elements */
 	if (test_bit(FR_ISREPLY, &req->flags)) {
-		sg_init_one(&sg[out_sgs + in_sgs++],
-			    &req->out.h, sizeof(req->out.h));
-		in_sgs += sg_init_fuse_args(&sg[out_sgs + in_sgs], req,
-					    args->out_args, args->out_numargs,
-					    args->out_pages,
-					    req->argbuf + argbuf_used, NULL);
+		sgs[1] = &sg[out_nents];
+		sg_set_buf(&sg[out_nents + in_nents++],
+			   &req->out.h, sizeof(req->out.h));
+		in_nents += sg_init_fuse_args(&sg[out_nents + in_nents], req,
+					      args->out_args, args->out_numargs,
+					      args->out_pages,
+					      req->argbuf + argbuf_used, NULL);
+		sg_mark_end(&sg[out_nents + in_nents - 1]);
 	}
 
-	WARN_ON(out_sgs + in_sgs != total_sgs);
-
-	for (i = 0; i < total_sgs; i++)
-		sgs[i] = &sg[i];
+	WARN_ON(out_nents + in_nents != total_sgs);
 
 	spin_lock(&fsvq->lock);
 
@@ -1515,3 +1515,3 @@ static int virtio_fs_enqueue_req(struct virtio_fs_vq *fsvq,
 	vq = fsvq->vq;
-	ret = virtqueue_add_sgs(vq, sgs, out_sgs, in_sgs, req, GFP_ATOMIC);
+	ret = virtqueue_add_sgs(vq, sgs, 1, !!in_nents, req, GFP_ATOMIC);
 	if (ret < 0) {
@@ -1558,10 +1558,8 @@ out:
 		kfree(req->argbuf);
 		req->argbuf = NULL;
 	}
-	if (sgs != stack_sgs) {
-		kfree(sgs);
+	if (sg != stack_sg)
 		kfree(sg);
-	}
 
 	return ret;
 }
