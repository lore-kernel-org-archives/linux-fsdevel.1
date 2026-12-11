Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005923;
	b=WC6RUnIw001J7Rq3GOrB3WgCx73/Ka4ASOwLnSdRLhE4bCVSFLc7i58MVXm+aEZ88Eq4
	 2gvkYlTxvq5g6mFzGlAnOE+rO00a0rEuNHUk3lRm+I7K5dZejM+AlB+6aMaMm9Nw+0FTU
	 Yu0K4QNgBV1wev1cRgFq/UTa6fNdTRop6+vCbtTMQPLnVGQ+BZ6vJMA+AxvzB2uP+h8cW
	 SehMpEgimma1+iCI2E7lJxXELH3CE2xGx01H43jVK6upqIKqHz93bQ6dVZeyK6ZPgU+LM
	 Xvp7vDZCHvZUY+iw0wq2a1PrVKLDqSEbc2Z5FCsOWol0hGt8TgTVNpIPJvSdZ+vAQFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005923;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=d9RHzj8n61l1rwWvLPL61kbCvabtwLzDhlHRQEvwLRo=;
	b=3ayS2x8W5BYzccarTrwfhTWWVsTKAB2Pw87WKo59DP0rN17FxElPH2hmSdAc9lZxaCd9
	 2ChYA1zk+YqYKtgz86xykcG/FPop7q7VkxBipbID8RyaHCJYs7cyk5kR+29qlcny5+Czq
	 u7MG+/JITJdgUs8i8yegzHGvIS/zYk9iCOt+tF2ckBbUk1ElFad3pCvHY3z1IM57qJeCN
	 u86cV6BL/aSaGhKSxFbkkQRpVEgMO7CGiEMnRdlYFCYo66+up05QeRQ6Q8OZ8GbqLYzqO
	 ZHRNJybJ34BvuRmPkWU/Kma/tbkML19HS8CKA0btultEyZN1ratjaAoDeS+2OhYdBKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="inHt/raV";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="w+/kFDKg";
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CAA606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 16:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=inHt/raV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=w+/kFDKg
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id A6BE91301F6F
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 11:18:41 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:18:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797005921; x=1797009521; bh=d9
	RHzj8n61l1rwWvLPL61kbCvabtwLzDhlHRQEvwLRo=; b=inHt/raVjuvf/D35nm
	DLjfYNlsPlTHOZHyFCpGxbzVxFSptsFozEUK3Lrp1VcvUMM1PaSyzmB8oHPDqW+i
	mYvF1tr+Qehq5eHm8bqi0S7SklAhoAwQXC9QWyZtqWVBK7KbfiscclJSHAJkBPk0
	m3I7eg1/k6ebJeioP0kyLdq2b/UJCYU17Xrvoa3RJ/w4hCVTui8JkTF06ASOBf2l
	6C+XZwJ2w/1e3UvRES6J119WLAPgOfdrBSyNfKNj175MjfTpVkTI4tLUZQP8l1ND
	lPzt7yJQwyAB3DZpa8XfAV7oo/7/woxyDCKZd1BY3PLOTBdYcKUE+Fw2Bt1QSPB+
	NvVQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797005921; x=1797009521; bh=d9RHzj8n61l1rwWvLPL61kbCvabt
	wLzDhlHRQEvwLRo=; b=w+/kFDKggvEWSdoCg6tXAJXHvno4TqnNCPY8iPRD1bqF
	HbNqJ+LXseX+K2ry3XvhNTKLslcwSI0NxzAUOLLq1x3UF7C5U0i/Qe+YvJGNBQGy
	BLXnMRg7C9lD8gFfgSaUGwDTs/5P5+PdSgzUip2gBcW3zZRKW1i8YaaRuEnxzmtG
	h2HBHlS2MRIiZHT8R9wMkD8E9UDeXHWVN8qWS6rkMTudGjF5YTRONQoV5SwGtT/e
	7Lw1DKgiCQ4YN6zjdkno80xtdMn5OSQCG07mDdqzY/RpyooBTC5G+hQ0O5vff5CC
	StC+aX7g4o6QUw/PlhrUuCq0IQtWsSlTWRAAeqb5DA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797005921; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:QqFqDuWq+PxXWGlxMh+czSn8uJ1k0FbI/HCqRXfpy3h7Odh
	Qgpy8cI5sNDfbFA3w0lZMSGMIYezQl6+n1Z6WeS4LhUQ3OX7mYG0ed5KTFoWuczc
	2BHcyQva6Ei87alh84N+ho5zcfIOVn87+aqu883gntG25aNlSFPvBCQtVb982YSE
	GSaGFajOiVTo9TDtDloVCH9UlQ1N2Jpy6MPJ3eQBY+5MWlGhnNWas6qwO3MF0Kaz
	NnsoAzyybEXgtBH9H9WZq5ErqtGByuxlTP6VcXifol53jira/wYwCSKhjFGMCwvC
	LgypDYZDwBHMnqOmdAwA8gAunfZshZITesFe0Aw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:XrsKcZPz77riu6QtKWGM2vNzkRE4gjra/x7BJ/fIoAo=:bswaUL/pjdvc95sQnFSkoWzXmqJ70WnGKR93prNeEQM=;
X-ME-Sender: <xms:YCIcayTLkkIRZe_nLpCAvYdTv4ZlDoRSN2yP4sIPTe04u6UO46HfsA>
    <xme:YCIcaymqwZMyuL2vvcuFhstoOvgY5RXrrAWD0ubMfuhqvFEecLDQ5gQQtjtXpN9xV
    LLrSCXI0tKWpcRl-ew5ovVWY5PV1Nm2UO8Yj8rrNlEN4hKLD6-vOvz3>
X-ME-Proxy-Cause: dmFkZTEg/FD5ig1TleCgWcwLVXkptZlhiYDpOQ1W0dvvVno/M2cpceNMMSLPXE36McA/uO
    nCCb/jn6HtAcTk663EPyVXBoYMPy4vl16DJc0LL+yN5G4wrPduFE2vqG4BCDijFPZ2j/ni
    eVKs9hHlN7LsRDRrQMCeSaiBZz2tMFpqcLekaGm2t5ZTae7e8062SWxpOZal35rovNHxUG
    oz+MlIPSxd+TlQo91IvItij1zQdbq2FrHeBD/jZGaveVoAoeg5j2moN3IUMkm4Ghc6oYUV
    +8CKkZGbNM477xgDlWs2Tmshm9FtvOH5PKGeXbQ8tMH0dvgDoOtMLPWUAn3mstI2tvwrs3
    yH/pasodMVKeI8k8g1wp3e1SqXQMtoOY9tvUlE+BG7cBNBWNnBuwPSTkXSzwsTbbwJ0gJU
    kstp5W4SxJWzCflHNa6+k4zxdg2fL9HP/ScUKq4BrOwXL3jzbNw9DXYNOeagSQzow04hR4
    /GbFlPHwZ/eKk164RldIUYTGqBrdsxBj6Tx9s+VFwVXPEnkR4hMYTAl85HwgFTU1xED7nm
    gsapR2Jp0d9wxqCA1qPhABAt3Xee760/opLdWi0luMGLxdfU3sSu/qB/l45bwEWtY6U/+V
    2JrAVSvrIwCR21B+xeoIxP9a42ZT6x3cAfZRxLhCsVQgVq7QjIXfsf1a6S0w
X-ME-Proxy: <xmx:YCIca9e8Rvk1aVq_-EjMACXLQEerSl1G3InYa84M0qFEoT_-c-422w>
    <xmx:YCIca0Lr9zwUWEgLEH0--IUkk6qVhq1AYXUiWDor77EMjK6UcF4w3g>
    <xmx:YCIcayG__SVCdYaeG6Goyur575ifWtWXlWkE5V0ff985oLRTDcInwQ>
    <xmx:YCIca3BIn-64d3sYmYtVxcjwbiBJfYv0Q8_VV_F-vBVezN8AyxaIKA>
    <xmx:YCIca8alWmy0ANYQ-45bVzwxex4CRDKcgWub_RYd1FU92MFp23I9hwqv>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id BAD30B6006E; Fri, 11 Dec 2026 11:18:40 -0500 (EST)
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
X-ThreadId: AUWvruQBb7yg
Date: Fri, 11 Dec 2026 11:18:20 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Oleg Nesterov" <oleg@redhat.com>, "Jan Kara" <jack@suse.cz>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261211-b4-pidfs-ppid-v1-1-222cf81f958f@bacik.io>
Subject: [PATCH] pidfs: don't report ppid 0 for a task being reaped
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On arm64 PIDFD_GET_INFO can succeed with a ppid of 0 for a task that is
being reaped.

__change_pid() takes the task off the list of its pid and then clears
->thread_pid.  The ppid reads as 0 once that is NULL.  But nothing orders
the two stores or the two loads, so pidfs_task_owns_pid() can still find
the task on the list, and then we don't start over.

Fix by starting over if ->thread_pid is NULL as well.  That doesn't need a
barrier, the lookup of the ppid has loaded the same pointer before.

Fixes: 172658cf6009 ("pidfs: don't let PIDFD_GET_INFO miss a reaped task")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
I've seen this in arm64 guests with 6.18, which has that commit, and not
any more with this patch.

 fs/pidfs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/pidfs.c b/fs/pidfs.c
index 8729452293a7c4..7b98739bdc8331 100644
--- a/fs/pidfs.c
+++ b/fs/pidfs.c
@@ -497,8 +497,12 @@ static long pidfd_info(struct file *file, unsigned int cmd, unsigned long arg)
 	 * while we were looking at it. Start over: there is exit information
 	 * now, or a new task. Don't go by ->thread_pid, exchange_tids()
 	 * updates it only after it has moved @pid.
+	 *
+	 * A NULL ->thread_pid is the exception: the task was reaped. It makes
+	 * the ppid read as 0, and can be visible before the task has left @pid.
 	 */
-	if (!pidfs_task_owns_pid(task, pid) || kinfo.tgid == 0) {
+	if (!pidfs_task_owns_pid(task, pid) || !pid_alive(task) ||
+	    kinfo.tgid == 0) {
 		put_task_struct(task);
 		task = NULL;
 		memset(&kinfo, 0, sizeof(kinfo));

base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
