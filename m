Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414734;
	b=ljZSQuv7dqloRjVJfVxnJqBODnilo0PuPxpsRjN9PNDwB9bwAHqm5qMuYVJ3cjoPE3Il
	 XIrCv/J6xInATK9xYOWzDZSSB5zY+Y9xCaM9zkSv68sLKjkrm1gaMmIDaAp8Wz5x4sA+9
	 UW0QpxeBThFNZXg+Ajxf9JQzFgAbs/Gkdv/ixThAxi7N01FYrT51csLOSRidtkBgdKFeG
	 XauIAn+8UZ3LjdGkt/vsp1TY42kBteRging3/ajrAmKlpDi6ZAV0zg/Xe9zQ/6dvvxP3N
	 Y0J39bVkwNCe4qBY/vcGknU/D4NcDTy9OuPXxilOi2MOXDpSc2MzxCz6AHyA52LHh1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=NDdzTUHmo72g5RJH+FYiORBaHzD3WNghny7/DnDqqTo=;
	b=pYw56qwROJQiLpTCfkVN0u9OtK1eE4/GKlzZ6izG9IHqrvv9WoE1jKbSN/Kngrq1ftwA
	 J5hZwp36L80GVBQ12eRePuMbB7zIWdTxG2PK+PsEIP0DmXuwYLXCYRH8AQgfT5lDguRMT
	 3GDn4yEiRHerg6xDu9fp1ISI/pilFzs7cc7l5aKYGKnU606C3Gf4ohzyc+45Bq9S2f8I1
	 twG7eiY9VXGLGjUpXXGEmekgPJIBXRnWafbRS5The8YpHr5uDKb7UBaYzHE8RhXiOPBYW
	 FfzLhisNHvEfaciHmOMdvA43NoChRLw1FV9Ei7/SGtwzU8CRdMlz91jeg4IUoD1shBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qgIPSMxq;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25093606A33F
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 09:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25093606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qgIPSMxq
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48dee593f18so1322268f8f.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 01:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797414731; x=1798019531; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NDdzTUHmo72g5RJH+FYiORBaHzD3WNghny7/DnDqqTo=;
        b=qgIPSMxqC/wk3LyilgANVkJTMOvzEDrB7CvI8qh76XctVO4D0cnUXbhgSjBDNMjEF5
         KGBT/O8+KkJ+1DVvHvIGxJFaagplkyXL2XPPtNypY6KTut7qtoHw5ULGa+ROYiwQUatC
         Ciu7LyAMSvPldEKUjVqj6THHFG25Aj3QSpTUc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414731; x=1798019531;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NDdzTUHmo72g5RJH+FYiORBaHzD3WNghny7/DnDqqTo=;
        b=DzuuX7ZEhWhDRU+gjVYA2pVl7v5EyjHhcomEI+MM8sYULeY3pqWr0h35K0fhzMs6kx
         PArT6PIu1CklflMrocs5n1jO16PIUIh4jO5zQF1e5vF7lXzuioWOpV1kYLMwFjG4xA2F
         3DOj7XAh1sSjmnAfXuJe/eaXpesin4pBQp7EmLtzTmnbucVFlydqlTBT1vZqJ91ipQBZ
         PdtGz1mf+BxwLHxubRk4v/fqP++qgjQG9MyTMOJqdgFL93cvUdRJbZl5qxl24dW8H23j
         7F1+nR/WPKF6lb4PKkFqKnvC3TeXX73M1ZGlq8hYpytncdcwfMUlkPmYG65vTc/NRZh8
         58Tw==
X-Forwarded-Encrypted: i=1; AL+hErE3pSWsmLWgtDA7MSTGcI3R8RXJJvuDC44t5RT7SSeSLNkW5grvNfwaFY3eWkxBCblmRqfgvvhfsauAxNqZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEKfie/ihcfbbuKdQwKADAM4a1RcGvh6UIZE5vMdkjEAqQnFY7O
	kTIMPzeaJ9cpw6OHtbX6XF/pr8/G8Q3T0r1luPz5zq20Pch8d6/aOOW1A0Q7O9spQ3U=
X-Gm-Gg: AZFdTZfv8L+OHVZ9fPNgSIJaql2JUwJeIYIuBmwcv/FWJWXGa88wP/Zp4YvoENtnmMr
	ZtVESXMkz6cAMdt4g7uRozuPezyvlBYcRg6KTpPkBLx+RKuOzUyVU7GHMez7ko1ZGuIUivmxN7N
	/2lw3SeUpjzABVQTNEL8jqmviqH6IGk5kKGUuhrhN2sla/4SQD/lD+xGD2liX1nFYjOhOYTRGm/
	EDCYpe3y969iBh1NXFP3FpaRmt6MH358oYSIZxFtsHsfbVvJhr3onAWj9zeCdm28hE+ML6D3WOy
	Eqda0N1dbFu3WPlDFRj507U7kJK00+yWtQIfLXTdw+QM1WaXOky8fHLTanRncoOFBSMJlZNWFLD
	L+2d+q6NZKwLjhp4MRf/FJZkFxRTd4myxzBffeErGSNW3rpB9CRt6RsILxDk7n1/5nzINjrIO9Y
	VbDhhQlbOl7E9Kvya7fxe3iJJCVPy52ygP/cfPHzX9G2qse4dEPZ2BDlW4S9KhVFgdMZya9KFlB
	GZZlH8nzYm4K09QNPLkJm1urpw1PDwX27vP56+bOlVbiBBseRrQG+FDqt1H/ngaHBke+w9mR6xY
	Ea7B8NnmjMgb0LwUfMwXKZW3uxOTc68yPbFjwy4wEQsss48N1dsdkJhBLQMG9ZbNchJ3Z+bWSSv
	tribdAehPiNMWchZms5CjrqomB68Cy+Q/qGUeKOB66lwiYPXPd+ZR+PW0dnE67uFRvucxXYBd2r
	cwEyvzrGTPRuNy67hAMshZAae5YnNLtQjOGlko6z4UEDMQtvM2KbjM/JEtQJdFAXEc8pHEAJC7D
	f3yVays8uosHyvzHvNxJw78nUOR+wcohsGiN/5tMP4k+yF4FXQX0YuhFQldqzBkxw==
X-Received: by 2002:a05:6000:388:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4ea7e8f82e5mr3061084f8f.27.1797414731482;
        Wed, 16 Dec 2026 01:52:11 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4654905f8f.40.2026.12.16.01.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:52:10 -0800 (PST)
Date: Wed, 16 Dec 2026 09:52:09 +0000
Message-ID: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim sends
 a FORGET
To: Miklos Szeredi <miklos@szeredi.hu>,
    German Maglione <gmaglione@redhat.com>,
    Vivek Goyal <vgoyal@redhat.com>,
    Stefan Hajnoczi <stefanha@redhat.com>
Cc: =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
    fuse-devel@lists.linux.dev,
    virtualization@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    liwang@kylinos.cn,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

While running memory pressure tests in VMs with a virtiofs root for
another series, I saw this warning from both kswapd and direct reclaim:

    WARNING: mm/page_alloc.c:4837 at __alloc_frozen_pages_noprof+0x1766/0x1900, CPU#1: sh/3712
    Call Trace:
     new_slab+0x1e7/0x2d0
     refill_objects+0xdf/0x2f0
     __pcs_replace_empty_main+0x215/0x430
     __kmalloc_cache_noprof+0x330/0x380
     virtio_fs_send_forget+0x39/0x90
     evict+0x133/0x2e0
     dentry_kill+0x99/0x330
     shrink_dentry_list+0x87/0xf0
     prune_dcache_sb+0x59/0x80
     super_cache_scan+0x17b/0x200
     shrink_slab+0x209/0x4a0
     shrink_node+0x29a/0x6b0
     do_try_to_free_pages+0xc0/0x3f0
     try_to_free_pages+0xe5/0x200

I reproduced this in a guest by looking up about 200k files on the
virtiofs root, then growing a SCHED_FIFO task's anonymous memory with a
SCHED_FIFO spinner on another CPU, so that the hiprio completion work
runs late and FORGETs pile up.

The reason is that virtio_fs_send_forget() allocates the FORGET request
with GFP_NOFS | __GFP_NOFAIL, and the dcache shrinker gets there through
fuse_evict_inode(). Reclaim runs with PF_MEMALLOC, so once the reserves
are empty that allocation can't reclaim anything itself and can only
loop until someone else frees memory.

Let's allocate the request without __GFP_NOFAIL, and if that fails, hand
the link to the hiprio dispatch worker.

Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/fuse/virtio_fs.c | 66 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 51 insertions(+), 15 deletions(-)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index 6ddb2f181a16..f6d5d6914224 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -52,6 +52,7 @@ struct virtio_fs_vq {
 	struct work_struct done_work;
 	struct list_head queued_reqs;
 	struct list_head end_reqs;	/* End these requests */
+	struct fuse_forget_link *deferred_forgets; /* Left to dispatch_work */
 	struct work_struct dispatch_work;
 	struct fuse_dev *fud;
 	bool connected;
@@ -609,6 +610,22 @@ static void virtio_fs_request_dispatch_work(struct work_struct *work)
 	}
 }
 
+static void virtio_fs_init_forget(struct virtio_fs_forget *forget,
+				  struct fuse_forget_link *link, u64 unique)
+{
+	struct virtio_fs_forget_req *req = &forget->req;
+
+	req->ih = (struct fuse_in_header){
+		.opcode = FUSE_FORGET,
+		.nodeid = link->forget_one.nodeid,
+		.unique = unique,
+		.len = sizeof(*req),
+	};
+	req->arg = (struct fuse_forget_in){
+		.nlookup = link->forget_one.nlookup,
+	};
+}
+
 /*
  * Returns 1 if queue is full and sender should wait a bit before sending
  * next request, 0 otherwise.
@@ -673,9 +690,27 @@ out:
 static void virtio_fs_hiprio_dispatch_work(struct work_struct *work)
 {
 	struct virtio_fs_forget *forget;
+	struct fuse_forget_link *link, *next;
 	struct virtio_fs_vq *fsvq = container_of(work, struct virtio_fs_vq,
 						 dispatch_work);
 	pr_debug("virtio-fs: worker %s called.\n", __func__);
+
+	spin_lock(&fsvq->lock);
+	link = fsvq->deferred_forgets;
+	fsvq->deferred_forgets = NULL;
+	spin_unlock(&fsvq->lock);
+
+	for (; link; link = next) {
+		next = link->next;
+		forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOFAIL);
+		virtio_fs_init_forget(forget, link,
+				      fuse_get_unique(&fsvq->fud->chan->iq));
+		kfree(link);
+		spin_lock(&fsvq->lock);
+		list_add_tail(&forget->list, &fsvq->queued_reqs);
+		spin_unlock(&fsvq->lock);
+	}
+
 	while (1) {
 		spin_lock(&fsvq->lock);
 		forget = list_first_entry_or_null(&fsvq->queued_reqs,
@@ -1299,25 +1334,26 @@ static struct virtio_driver virtio_fs_driver = {
 static void virtio_fs_send_forget(struct fuse_iqueue *fiq, struct fuse_forget_link *link)
 {
 	struct virtio_fs_forget *forget;
-	struct virtio_fs_forget_req *req;
 	struct virtio_fs *fs = fiq->priv;
 	struct virtio_fs_vq *fsvq = &fs->vqs[VQ_HIPRIO];
-	u64 unique = fuse_get_unique(fiq);
-
-	/* Allocate a buffer for the request */
-	forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOFAIL);
-	req = &forget->req;
 
-	req->ih = (struct fuse_in_header){
-		.opcode = FUSE_FORGET,
-		.nodeid = link->forget_one.nodeid,
-		.unique = unique,
-		.len = sizeof(*req),
-	};
-	req->arg = (struct fuse_forget_in){
-		.nlookup = link->forget_one.nlookup,
-	};
+	forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOWARN);
+	if (!forget) {
+		spin_lock(&fsvq->lock);
+		if (!fsvq->connected) {
+			spin_unlock(&fsvq->lock);
+			kfree(link);
+			return;
+		}
+		link->next = fsvq->deferred_forgets;
+		fsvq->deferred_forgets = link;
+		inc_in_flight_req(fsvq);
+		schedule_work(&fsvq->dispatch_work);
+		spin_unlock(&fsvq->lock);
+		return;
+	}
 
+	virtio_fs_init_forget(forget, link, fuse_get_unique(fiq));
 	send_forget_request(fsvq, forget, false);
 	kfree(link);
 }

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

