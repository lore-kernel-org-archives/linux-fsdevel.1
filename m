Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688998;
	b=QaaE+FUMDVXr+4eohqzUv4nMBtmu4MaM79zCoD2s7j1KYMKRkCpVkVlxKg8VCWwKnktO
	 Xq+ZOzsLQG6CREB/ER50SpyalfxvIkmzCEevOT36TvllDOXxd9PnYPkoDwgfZmzWB5tlL
	 StoU95d0axWyVUn9xAiw9EQ1DuCrApfA/BT9DfMgWGSOuXSAAP1j3MMHwQ2lELzYRBpYr
	 zj888nhiYy+cRBhe31iDxU+jn32WmvPZ0CuqUD/171jNn5+DYwEcm7ctEgWlz+cjPkD15
	 TNxg3fcxLDYWdJ2atpuxQL+e3gQuXo8/mv83eOSZ1YL/2VLm4lBWq1/peddk6dPR25g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688998;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pK2AP6ZtIs0kvwY8uX1CEBKsN+akHbTpPlf0/z3HIxY=;
	b=uo2lwvUYLRGHH+uWmlDlailDj4z75WjE/v5e1SYjKAx8tQtCvqz+gdhXRnnUCdY3QOkh
	 Jt4U50SqgzE0D+cU0sCKC4kRu4bILfaz5k4nX0WyOvab2VMMaTTlcAbUUML1kNIukYpy6
	 21scUTtZ70LV9KS5gz8ow2fLAq9pMFv87vwzkr4jZp2oYKyTzqc/bXwxDKDRIa9++Xq84
	 BQC0frZNYXJssn2vMIn4XAQxuGvcFceZbzmxNTONyjON3uojudShzxdMWr4GIj+9YKThf
	 nPieP/KqCKnBz4xC61CR3kCvqARRuicMemcQKIlF6THck26Sr/vq4GxcEC/ZJxAGnIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=QvOzOXDn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bOSrS8Vy;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C0B606A330
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 00:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C0B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=QvOzOXDn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bOSrS8Vy
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DCBA41400116
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 19:16:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 19:16:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796688995;
	 x=1796775395; bh=pK2AP6ZtIs0kvwY8uX1CEBKsN+akHbTpPlf0/z3HIxY=; b=
	QvOzOXDnUEwsGiUutM/8Kvia+Fjk0vsKsdilVo+gWw97hdIVWiERKbQLid21770Z
	iKzQ0RGcr5/sfWkQr4rmKK2JkYObkoSbGKPFJXOB/J1H7M48EQG4macAz2xeTu59
	a+Ub0bOS5kx5PZTp7xIH7TFPFh9aMcjE0hZtSSnCaAKFfyWjN1btR0qlx0dwYwMR
	rOS60QFTYvEkV8FS5lXkMB4dWewWwl9VQ9f7xDJYCxGtRkSGaxnCzu1tmPEga6Us
	kjD93DZWzDD84mIdmD0YYhSoSFAW5OveRkAx9FGmZiQ9EBfKSBQqCsrXNkqM0lr/
	bQVAzxQ0lr3VN6wXxRPHbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796688995; x=
	1796775395; bh=pK2AP6ZtIs0kvwY8uX1CEBKsN+akHbTpPlf0/z3HIxY=; b=b
	OSrS8Vyx3NUF2+kxQvcPVtu/M5kLHb7rrdjTafmJlafR9Ce4XzgkhJhvXWK4aF8d
	6jpqGLapiZooLAelyKel9fiAzTs19RFOlw0DYdPyEesw380s3OYtjbT88LCK/FKy
	otp6HFoWIkwi8ZAJ2pd3bG60dDtS4A8mx/d10oOM9nTPc4NeHHB0dRahCgRiW3fj
	+3yrKRoOTa6fCIfpc2IATLKPkA6S73D9hoxXIl+JtmSJcnaDRkqYoYJ/nPxnpCgn
	Bffg/oGMyZ8V7FLNgKxkp2780gSp7mRU7XXNzUWFkDCglMk+xmfzfzE9nEALYtwg
	qmfpMeQ3V81GfzL1FcSyQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796688995; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:C3dCPvwmkdo0ZxAfzLr0DgmrZRPwLyU+Nrbg2j9SZqFSW70
	MZSJbUzw97x44oSd4/QIrODacUJXV8f8+a5Lj1UkdtOcaPIJvZ6q3y1mSOUpZorK
	kbV3ASwyuH6c+LVeOeS7nmnnjSqRu1faEKmij1SzPf5QBq+uz+fvlfHpQkmWce60
	GeebzTfdmgy+htzovs8IDtcOi5Xz5TCItNYpNvbDcyDmZQ7nxe9wuqKLfdoop/jS
	tJUr1GH7NSqdKgFSgr0cVUmeu2VilTwDHJl/mSeCCA814q+uXOVhoM+Vqlxxjj2K
	5obaEK8BmGV+9NfzkDh54eo9u5bN5GvqzBKT3UQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:4c9qnDdQKzG1U79Bvg3YQDmNauOIul5GMmppNti2ZYk=:paJw5b9itcNF4jIj6tc3IxnaEzTieVKEL0v5Hwj06y4=;
X-ME-Sender: <xms:Y0wXayNpzbknCYYOSRklSQxTcpELWldpIL7_hpjCbU0BwbW3UKOBqQ>
    <xme:Y0wXa8ygYKzz7UfJ1-rl4-3fSmqKrgXuypGoCl6hbk-3QQGXEyKE_Y4esAgFtAH7j
    ukTLuCPV9_OEuE3urd___JRaiapZKkg9APUKiSlbXRv1Ik64pHoUg>
X-ME-Received: <xmr:Y0wXa0r4_CEk8YpfUVh6Zchov6oM9IVF1B6h-cmTBl-Oc5jEMKbw6uRwdOPKXg2ujtjbnB1gsHGiTH_IMNb60g37UnwxaupxoCXhq33yMLCFsiVTqQ>
X-ME-Proxy-Cause: dmFkZTETcRw4UquC85p6w4pOZEa/qH3MO3zAQc3ofaU2scswoTqaptZH3Lt3xaj72qoujk
    fgy4Sw0D/TQqpo9QS6uw4FR0vnSLZLuOA6NOhYlsQzobgBls+jiT1nGIwWAYl29B/UZLSq
    dTLrICP/EKZOxt9TOLLLIocx6gzkY0TIv2oLKbovFDGe27c5ouGaK+SRkvoOxV2c/+xU3A
    Jnciqj6WepkVfmnfb18nVtQQt+Osi0xzScCSPmSWdNToe33CPCV7L4RNXqwHXjAr+hK6YN
    0tq0x9dlirSkuI6VrngIj1yMTltpcmvdriu0F+Vdei7MEp7MwwRO8ptHd79PbYsV/686hq
    4HY5saxn9KGGHn/QHD17Xp/04iB7IR6WMKNxDmsLqdOOAQT+5rSdV2k6lFsKl4Kkw1y8U6
    hhvmjrUtCyiqimVHvynNiNfZOfkCkwiSMRkZysNhSe/Dv7JlUEhaygIUQk7DuqSz1F7hEr
    Lt25XmlvNR5l9afXJKGqwEtwwUE1h/lT7ciW988Ex9JOMAW30dTuOSM2Z37tpNNVTyCWka
    aZNbn4QfGn7WYN74jvN/oEWC6kq3BVZtLxhQ15j1z3fJv2y4RvCwF221FwrKQwbNckDLPd
    hiniJyUOs2fgDMMuYAl+aR3YGJxdd5bX3SWqaPZECrCfkqE6EKYRhtwJX7NQ
X-ME-Proxy: <xmx:Y0wXa8NwrgInMQmYHX1kitKvzoBvZ85j_J04xTmi502V04O7iTkSrw>
    <xmx:Y0wXa4fL4zHtd9Iitpp3vVeIh_kzjCK2d_ec729YYrqlvsSAXrSDFA>
    <xmx:Y0wXayXES8RPJW73bdmOf8Y6HGM6DCQypkXwLKptZV9D25ktyQnD9A>
    <xmx:Y0wXa5DPMFgsm8YE8rE1qK09kVJwgTs-pY2zrZmBLtWCT5KRzr35SQ>
    <xmx:Y0wXa9sbwzisL0Pe_ji37ps3hSeA7SV5KI9a29VbbrWXPDUyPqnEtvrf>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 19:16:33 -0500 (EST)
Message-ID: <47aea60f-0427-4afd-9e79-fe3bf0be26fa@bsbernd.com>
Date: Tue, 8 Dec 2026 01:16:30 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fuse: io-uring: end the request of a pending send on
 abort
To: joberdorf@ddn.com, Joanne Koong <joannelkoong@gmail.com>,
 Miklos Szeredi <miklos@szeredi.hu>, Pavel Begunkov <asml.silence@gmail.com>,
 Luis Henriques <luis@igalia.com>
Cc: Miklos Szeredi <mszeredi@redhat.com>, Bernd Schubert <bschubert@ddn.com>,
 fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261201-fuse-uring-abort-pending-send-v1-1-3386615f48c3@ddn.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <20261201-fuse-uring-abort-pending-send-v1-1-3386615f48c3@ddn.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/1/26 17:12, Justin Oberdorf via B4 Relay wrote:
> From: Justin Oberdorf <joberdorf@ddn.com>
> 
> When a request is queued through io-uring and a ring entry is available,
> fuse_uring_queue_fuse_req() (and fuse_uring_queue_bq_req()) assigns the
> request to the entry and dispatches the send as task work in the server's
> task (fuse_uring_dispatch_ent -> io_uring_cmd_complete_in_task). Until that
> task work runs, the entry sits on ent_w_req_queue and the request is on no
> list at all (fuse_uring_add_req_to_ring_ent() detaches it; it is hashed
> into fpq->processing only by fuse_uring_send()).
> 
> A stopped server never runs that task work: SIGSTOP, a frozen cgroup, a
> debugger. That is exactly the server the request timeout is there for, and
> fuse_uring_request_expired() does see the entry (ent_list_request_expired()
> on ent_w_req_queue) and aborts the connection. But the abort ends nothing

[...]

Do you mind if we use a version that integrates into the existing timeout
infrastructure? I have the following in my branch


commit dd29a8cb3b5e163f3378ba803de474a637d3bafb
Author: Justin Oberdorf <joberdorf@ddn.com>
Date:   Sun Dec 6 16:40:50 2026 +0100

    fuse: io-uring: end the request of a pending send on abort
    
    fuse_uring_queue_fuse_req() and fuse_uring_queue_bq_req() assigned a
    request to a ring entry and dispatched the send as task work in the
    server's task. Until that task work ran, the request was on no list.
    
    A stopped server (SIGSTOP, a frozen cgroup) never ran that task work.
    The request timeout aborted the connection, but the abort did not end
    the request. The caller stayed in request_wait_answer() until the
    server was continued or killed. With FUSE_HAS_SYNCFS the caller is
    sync(2), so one stopped server blocked every sync on the host.
    
    Reproducer, with libfuse 3.18's example/passthrough_ll:
    
      echo 10 > /proc/sys/fs/fuse/default_request_timeout
      passthrough_ll -f -o io_uring -o source=/some/dir /mnt/x &
      cat /mnt/x/file          # the ring serves
      kill -STOP $!
      stat /mnt/x/file         # from another shell
    
    With this patch the stat returns ECONNABORTED after the timeout, while
    the server is still stopped.
    
    Entries whose send waits in task work get the state
    FRRS_FUSE_REQ_PENDING_SEND. The abort ends their requests and marks
    the entries FRRS_TEARDOWN. fuse_uring_send_in_task() then releases
    the entry without ending the request a second time.
    
    [Bernd:
     - put FRRS_FUSE_REQ_PENDING_SEND entries on their own list,
       ent_pending_send, instead of ent_w_req_queue
     - end their requests in fuse_uring_abort_end_queue_requests() and
       mark the entries FRRS_TEARDOWN, instead of a separate function
       that only cleared the request of the entry
     - fuse_uring_send_in_task() keeps its if/else and decides from the
       entry state, not from the stopped queue; the cmd of an aborted
       entry completes with -ECANCELED
    ]
    
    Fixes: c2c9af9a0b13 ("fuse: Allow to queue fg requests through io-uring")
    Cc: stable@vger.kernel.org
    Signed-off-by: Justin Oberdorf <joberdorf@ddn.com>

diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index c8d4652614d5..379689ccdc7d 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -199,6 +199,7 @@ static void fuse_uring_req_end(struct fuse_ring_ent *ent, struct fuse_req *req,
 /* Abort all list queued request on the given ring queue */
 static void fuse_uring_abort_end_queue_requests(struct fuse_ring_queue *queue)
 {
+	struct fuse_ring_ent *ent;
 	struct fuse_req *req;
 	LIST_HEAD(req_list);
 
@@ -206,6 +207,18 @@ static void fuse_uring_abort_end_queue_requests(struct fuse_ring_queue *queue)
 	list_for_each_entry(req, &queue->fuse_req_queue, list)
 		clear_bit(FR_PENDING, &req->flags);
 	list_splice_init(&queue->fuse_req_queue, &req_list);
+
+	/*
+	 * The send task work of these entries does not run while the server
+	 * is stopped (SIGSTOP, a frozen cgroup), and their requests are on no
+	 * other list. The entries stay for that task work, which releases
+	 * them (fuse_uring_send_in_task).
+	 */
+	list_for_each_entry(ent, &queue->ent_pending_send, list) {
+		list_add_tail(&ent->fuse_req->list, &req_list);
+		ent->fuse_req = NULL;
+		ent->state = FRRS_TEARDOWN;
+	}
 	spin_unlock(&queue->lock);
 
 	/* must not hold queue lock to avoid order issues with fi->lock */
@@ -243,7 +256,10 @@ static bool ent_list_request_expired(struct fuse_chan *fch, struct list_head *li
 	if (!ent)
 		return false;
 
+	/* NULL once an abort ended the request of a pending send */
 	req = ent->fuse_req;
+	if (!req)
+		return false;
 
 	return time_is_before_jiffies(req->create_time +
 				      fch->timeout.req_timeout);
@@ -267,6 +283,7 @@ bool fuse_uring_request_expired(struct fuse_chan *fch)
 		if (fuse_request_expired(fch, &queue->fuse_req_queue) ||
 		    fuse_request_expired(fch, &queue->fuse_req_bg_queue) ||
 		    ent_list_request_expired(fch, &queue->ent_w_req_queue) ||
+		    ent_list_request_expired(fch, &queue->ent_pending_send) ||
 		    ent_list_request_expired(fch, &queue->ent_in_userspace)) {
 			spin_unlock(&queue->lock);
 			return true;
@@ -295,6 +312,7 @@ void fuse_uring_destruct(struct fuse_chan *fch)
 		WARN_ON(!list_empty(&queue->ent_avail_queue));
 		WARN_ON(!list_empty(&queue->ent_w_req_queue));
 		WARN_ON(!list_empty(&queue->ent_commit_queue));
+		WARN_ON(!list_empty(&queue->ent_pending_send));
 		WARN_ON(!list_empty(&queue->ent_in_userspace));
 
 		list_for_each_entry_safe(ent, next, &queue->ent_released,
@@ -388,6 +406,7 @@ static struct fuse_ring_queue *fuse_uring_create_queue(struct fuse_ring *ring,
 	INIT_LIST_HEAD(&queue->ent_avail_queue);
 	INIT_LIST_HEAD(&queue->ent_commit_queue);
 	INIT_LIST_HEAD(&queue->ent_w_req_queue);
+	INIT_LIST_HEAD(&queue->ent_pending_send);
 	INIT_LIST_HEAD(&queue->ent_in_userspace);
 	INIT_LIST_HEAD(&queue->fuse_req_queue);
 	INIT_LIST_HEAD(&queue->fuse_req_bg_queue);
@@ -541,6 +560,10 @@ static void fuse_uring_log_ent_state(struct fuse_ring *ring)
 			pr_info(" ent-commit-queue ring=%p qid=%d ent=%p state=%d\n",
 				ring, qid, ent, ent->state);
 		}
+		list_for_each_entry(ent, &queue->ent_pending_send, list) {
+			pr_info(" ent-pending-send ring=%p qid=%d ent=%p state=%d\n",
+				ring, qid, ent, ent->state);
+		}
 		spin_unlock(&queue->lock);
 	}
 	ring->stop_debug_log = 1;
@@ -1793,9 +1816,22 @@ static void fuse_uring_send_in_task(struct io_tw_req tw_req, io_tw_token_t tw)
 	struct io_uring_cmd *cmd = io_uring_cmd_from_tw(tw_req);
 	struct fuse_ring_ent *ent = uring_cmd_to_ring_ent(cmd);
 	struct fuse_ring_queue *queue = ent->queue;
+	bool aborted;
 	int err;
 
-	if (!tw.cancel) {
+	/*
+	 * Claim the entry: once claimed, an abort leaves it and its request
+	 * to this path; before, the abort ends the request.
+	 */
+	spin_lock(&queue->lock);
+	aborted = ent->state == FRRS_TEARDOWN;
+	if (!aborted) {
+		ent->state = FRRS_FUSE_REQ;
+		list_move_tail(&ent->list, &queue->ent_w_req_queue);
+	}
+	spin_unlock(&queue->lock);
+
+	if (!tw.cancel && !aborted) {
 		err = fuse_uring_prepare_send(ent, ent->fuse_req, issue_flags);
 		if (err) {
 			if (!fuse_uring_get_next_fuse_req(ent, queue,
@@ -1814,7 +1850,8 @@ static void fuse_uring_send_in_task(struct io_tw_req tw_req, io_tw_token_t tw)
 
 		io_uring_cmd_done(cmd, err, issue_flags);
 
-		fuse_uring_req_end(ent, ent->fuse_req, err, issue_flags);
+		if (!aborted)
+			fuse_uring_req_end(ent, ent->fuse_req, err, issue_flags);
 		kfree(ent);
 		if (atomic_dec_and_test(&queue->ring->queue_refs))
 			wake_up_all(&queue->ring->stop_waitq);
@@ -1879,6 +1916,9 @@ void fuse_uring_queue_fuse_req(struct fuse_iqueue *fiq, struct fuse_req *req)
 	}
 
 	fuse_uring_add_req_to_ring_ent(ent, req);
+	/* sent by the server's task work; an abort before that ends the req */
+	ent->state = FRRS_FUSE_REQ_PENDING_SEND;
+	list_move_tail(&ent->list, &queue->ent_pending_send);
 	spin_unlock(&queue->lock);
 	fuse_uring_dispatch_ent(ent);
 	return;
@@ -1930,6 +1970,9 @@ bool fuse_uring_queue_bq_req(struct fuse_req *req)
 				       list);
 	if (ent && req && !fuse_uring_prep_buffer(ent, req)) {
 		fuse_uring_add_req_to_ring_ent(ent, req);
+		/* sent by the server's task work; an abort before that ends the req */
+		ent->state = FRRS_FUSE_REQ_PENDING_SEND;
+		list_move_tail(&ent->list, &queue->ent_pending_send);
 		spin_unlock(&queue->lock);
 		fuse_uring_dispatch_ent(ent);
 	} else {
diff --git a/fs/fuse/dev_uring_i.h b/fs/fuse/dev_uring_i.h
index 263d0f8b9714..8ea0cb7e30c5 100644
--- a/fs/fuse/dev_uring_i.h
+++ b/fs/fuse/dev_uring_i.h
@@ -28,6 +28,12 @@ enum fuse_ring_req_state {
 	/* The ring entry got assigned a fuse req */
 	FRRS_FUSE_REQ,
 
+	/*
+	 * The ring entry got assigned a fuse req and the send is pending as
+	 * task work in the server's task (fuse_uring_dispatch_ent)
+	 */
+	FRRS_FUSE_REQ_PENDING_SEND,
+
 	/* The ring entry is in or on the way to user space */
 	FRRS_USERSPACE,
 
@@ -123,6 +129,9 @@ struct fuse_ring_queue {
 	struct list_head ent_w_req_queue;
 	struct list_head ent_commit_queue;
 
+	/* entries in state FRRS_FUSE_REQ_PENDING_SEND */
+	struct list_head ent_pending_send;
+
 	/* entries in userspace */
 	struct list_head ent_in_userspace;
 


Thanks,
Bernd
