Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796450166;
	b=f7DqgXkYKjepRNDbvOnBNODn/8M5MghdXmrHL1fByOl/1g/piG3/SzadmAlwAPo/oinH
	 7Dd8R34yaFS6K4FMka748JgFNT99OMAyNuA5ysJaqEXgIfyqqWfxEMsvfK9MXeWO2kKQs
	 ebrvydiWOG6nlxCd9OhL7LH/MvvgMpCYq+e/2S/UQwqeod1PU6iRU8fsZBoCq/L6jwiWS
	 dRpbP0v+yHPWHGXNZzPnSVlxa5aET6HXuUwrQ/XJQr0G6JLEiZ/yRrgvX9Xkuh6cgD3ZO
	 Ge8v5O5KQg/2w7jlhMedf2iaZ6IWomt9g1uqBYpaK4KepCD9qOIuSPnANn+O4m/2T+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796450166;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JTaq44uNaucmTyxUgAy4sistdo8/tN8YK8fYO6FGK/0=;
	b=eLRtHuTBaK3gjjNM4nr9Sviffe9oJX3H8lZObMEMBNaKAuWXEHOf0UTL3YlzbnivblrY
	 czqY/B+nC4obWbKNm+LAHNzl8rZYQcyFqlzq+TR3qnwu9f4J8HVhyoBoFnyUNeTINpnID
	 PCGIIKwWpSp6BixnbFaRAXLP8GlnPYB7saPO40mqjPwgXbm+jxpj4XXZYVz5cohA0lPik
	 ZO43M2ND5X9Hpy/2tH7YX8mi4u22nfJtQGpfSLbEC/bSkBGxI7I0DaMgLAxcs7uwgiGDM
	 FND/A/aJkUt0BeFtZdIVqYKWETpwa1iv9T7Z+jofrU3JF5JyESSk1jJbqqXdfzw9jvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=GYYJRb5V;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=VHdWYpxm;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8730C606A322
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 05:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8730C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=GYYJRb5V;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=VHdWYpxm
DKIM2-Signature: i=1; m=1; t=1796450165; d=talkjune.com; mf=PGIxYXVqeXdy
	dmwzdWtwb3lzbXF1Y2x5b2R2MnZ5Z255dnZ3Nm9uZXNscnI1czIyNjJ5cGFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:ZhPSJWv2R3n4nIaoPqBhnzLH18E9/+pZp1//SiXZBwNY7az7HmHi
	PgA6NyZ/2q0LEAlIip3yAKU9I9WjUHsj/8MJJMqcdBWFObEYXaohgQF8eKifYwhCcSpFXYt9
	aCQs2N4Imjrx0EhtCaYUVNcc6jVmcxWgCJC6fhtmbm8Rlj2yu12vQNnaZ5o2R7mH9DCTLRAF
	FKk8CVEuIEPwP2rduhkfkOwUZ3HoveE7Xk3x5Zyd2YOtTvtcYjyt0XZENDQJsLYp+gDwcCXF
	mIOpn042vu+ucRkhOsHUSM6+snElucQacmsTyBdZIGgLny6reGe4Wr/VLeJJoTPZv6ARHjrg
	HQ==;
Message-Instance: m=1; h=sha256:SCFXLI42K0hlQoYJcLYR++BfkZj1Tmh1zGXEDn9w
	K5Q=:CLylOptvapvf4bLRtvWfgt4tgmu2zV+LiLX3GtNOjHk=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796450165; x=1797054965; bh=
	JTaq44uNaucmTyxUgAy4sistdo8/tN8YK8fYO6FGK/0=; b=GYYJRb5VRuOYHFjqdbvtsSqTtWp
	NY9T/9O/RKziUNOxF7dNjhcrhRMdCaySQx6chdms7WWOXXAWFcKz8Uw8rd/A97WweLb/RSmYWRq
	e4xCxGPenuzgmvLC09zxLaLI3AgNv8oCzhzUU8kvw7u4FHh2HLXgIQcdPMYkthVOR1KRyHXXipY
	9MnFvtcJcvDWnN8Uer16G3N0enT2ys2vFeHfH9Qbzaan/YnHedQSEajUumC3x94N/QA2S+0Lgud
	dsLzixkPNc2f+8ac31mclxQ8YUDOsdVBXZdDVSIlyKDZQUypP+J8EwqkC1+RiTV+m5Mqd/N4lHB
	D7ysHZ1HJlCHqgQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796450165; x=1797054965; bh=
	JTaq44uNaucmTyxUgAy4sistdo8/tN8YK8fYO6FGK/0=; b=VHdWYpxm1hKtXq9Y2b49ip8RkJY
	8IWvyb3fz9QmX21PP2uYLUaC2AQbgdP1EpH6FrloOZhTH92soK3boAtrxqaxgHTab93GBqe/DVD
	M9QNeuFH/Q/schDZv3GE96RiU6wUjqo3/OpiMrnB/gfRM2uPiRtn0qzoMdAgr7wkyGjtpHbINa3
	5gQjZlva6i4x0y9Ngg17b0BJ3xx6IrLU6INOU+dKq2Z01QO1dH9L1QuKM8/Dsuz83LVNMy795+b
	Suv1YXrhNEOQ5YciJVdeKvj+UP+ClwwYDZuTRsCjMDCv9iPL++TS+o4zL9c70+kDHClVAFAmdY5
	BdlWz7xbfv4g14Q==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <fKbA0ovVa7OEYjBH989LuXL6qNRoi1uLyuzm@talkjune.com>
Date: Sat, 05 Dec 2026 05:56:02 +0000
Subject: [PATCH 3/3] coda: hold vc_mutex while completing a Venus reply
To: "Jan Harkes" <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, codalist@coda.cs.cmu.edu, "Christian
 Brauner" <brauner@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <4tunabGBgBhPxJPJjae4oObi5JWoQRidatkh@talkjune.com>
In-Reply-To: <4tunabGBgBhPxJPJjae4oObi5JWoQRidatkh@talkjune.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

coda_psdev_write() unlinks the request from vc_processing under
vc_mutex, drops the mutex, and only then copies the reply from Venus
into req->uc_data, sets CODA_REQ_WRITE and wakes the waiter.

The waiter in coda_waitfor_upcall() runs under vc_mutex whenever it is
not asleep. If it is woken by a signal (SIGKILL and SIGINT are never
blocked) after the request was unlinked but before CODA_REQ_WRITE is
set, it sees neither CODA_REQ_WRITE nor CODA_REQ_ABORT and calls
list_del() on the already unlinked entry, then coda_upcall() frees req
and its caller frees req->uc_data. coda_psdev_write() then copies the
reply into the freed buffer and writes req->uc_outSize, req->uc_flags
and req->uc_sleep. A waiter whose one-second timeout expires between
the CODA_REQ_WRITE update and wake_up() frees req the same way, and
wake_up() then runs on freed memory. A failed fget() for
CODA_OPEN_BY_FD also returns without waking the waiter at all.

Keep vc_mutex held from the lookup until CODA_REQ_WRITE or
CODA_REQ_ABORT is set and the waiter is woken, as coda_psdev_read()
already does for its copy_to_user(). Set CODA_REQ_WRITE after the
CODA_OPEN_BY_FD file lookup and wake the waiter when that lookup
fails too; it then sees a NULL host file and coda_open() returns -EIO
as before.

Found and written with an LLM coding assistant.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/coda/psdev.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/fs/coda/psdev.c b/fs/coda/psdev.c
index 3c3148588..6af14a87c 100644
--- a/fs/coda/psdev.c
+++ b/fs/coda/psdev.c
@@ -143,7 +143,12 @@ static ssize_t coda_psdev_write(struct file *file, con=
st char __user *buf,
 		goto out;
 	}
        =20
-	/* Look for the message on the processing queue. */
+	/*
+	 * Look for the message on the processing queue. Hold vc_mutex until
+	 * the reply is in place and the request is marked done: the waiter
+	 * in coda_waitfor_upcall() unlinks and frees an interrupted request
+	 * under vc_mutex.
+	 */
 	mutex_lock(&vcp->vc_mutex);
 	list_for_each(lh, &vcp->vc_processing) {
 		tmp =3D list_entry(lh, struct upc_req , uc_chain);
@@ -153,9 +158,9 @@ static ssize_t coda_psdev_write(struct file *file, cons=
t char __user *buf,
 			break;
 		}
 	}
-	mutex_unlock(&vcp->vc_mutex);
=20
 	if (!req) {
+		mutex_unlock(&vcp->vc_mutex);
 		pr_warn("%s: msg (%d, %d) not found\n",
 			__func__, hdr.opcode, hdr.unique);
 		retval =3D -ESRCH;
@@ -173,12 +178,11 @@ static ssize_t coda_psdev_write(struct file *file, co=
nst char __user *buf,
 		req->uc_flags |=3D CODA_REQ_ABORT;
 		wake_up(&req->uc_sleep);
 		retval =3D -EFAULT;
-		goto out;
+		goto out_unlock;
 	}
=20
 	/* adjust outsize. is this useful ?? */
 	req->uc_outSize =3D nbytes;
-	req->uc_flags |=3D CODA_REQ_WRITE;
 	count =3D nbytes;
=20
 	/* Convert filedescriptor into a file handle */
@@ -187,12 +191,17 @@ static ssize_t coda_psdev_write(struct file *file, co=
nst char __user *buf,
 			(struct coda_open_by_fd_out *)req->uc_data;
 		if (!outp->oh.result) {
 			outp->fh =3D fget(outp->fd);
-			if (!outp->fh)
-				return -EBADF;
+			if (!outp->fh) {
+				count =3D 0;
+				retval =3D -EBADF;
+			}
 		}
 	}
=20
+	req->uc_flags |=3D CODA_REQ_WRITE;
         wake_up(&req->uc_sleep);
+out_unlock:
+	mutex_unlock(&vcp->vc_mutex);
 out:
         return(count ? count : retval); =20
 }
--=20
2.53.0


