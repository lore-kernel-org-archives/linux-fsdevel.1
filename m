Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513950;
	b=Hp1mbzkuaBk5wULzwW0tTH3M4bDQzV/f2nZZNZGoWUy43HjTNOtrNlylkVhZgj+fUEA/
	 /vAgusvDJTbU4IWusmd6d8z26/CZ3aj698sGxzxeLXd+V5Ho1PVjhIadGeXzyhjvHlSmE
	 Zm1mEZYsfkQfqLvj0ZmH+xTGO1N57h9fCoQQpNmRMNPXP6ev07rHO1fuJrRZK+VExFfsX
	 ZvoXl2nWmB+9vguajTCIdoUGIUzYaJaeArSNi4WvdYf6gsr4J5t20EVmbru+cjN/vuwei
	 pLnIbd37nuyKNRJGWvdjPWZYdF9NGsBOp8Z9kwpsKMb1mTxmOpOlgRpVcvdkHrRmR1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513950;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5rHQtAN0GioXa2b8Thu+T+Aqa+ArPNKXL7u1Yu6CADs=;
	b=L/slWFlxrIYLJKhl2bUzMoho7uS7EpaNCNzq8Lu9hn8Hy/xiOXpHwqqUY1WoGbdGEfkm
	 Y9dWhQgr7/od7C/mAit5oTOPNUFmeJfjJ/8gXqegzaqscC3WtPGuJqvQ6ZIgV9dF6r3bE
	 W322HXzXEXlMOe5NRWi6FOycN1C0ftJT97lNTVzLBlmVBwJXcvErO8uuACa05njKAVFuW
	 5402qky3LhN7jVK/ez6uE+2mZfIZe5Mk8+eBcOiWvi0Te1XqJa5tAYt+UyUoY40HvvhHo
	 c2V7q6WOQwHP7rIxwfWpwXXTrhiCqihOyGQhDgZij9scMQS6g+hfgF3P3ampnqvGlfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=hZ5wfF8B;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=G2Af+VLO;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2173606A322
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 23:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2173606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=hZ5wfF8B;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=G2Af+VLO
DKIM2-Signature: i=1; m=1; t=1796513949; d=talkjune.com; mf=PGIxYXVqeXU0
	Nndrc3o1eTVhaWh1aG9sZXlvNGs2eTNxeHYzbnhiZ2QzYW8ya2prcTdkdGFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:R0lhDlW71MYaY8tOgxf32qae0uJMKqSJZKd+XbzLBVIw20V0AbO8
	DQMW03A8J4U0oOf3dWzWIKv9ndL7HoyWeZAZyMLB9EP3R4ckEyP+8dcOrMCdQ9FEDjel58PM
	ZtyHHbIhr8/YnNWzlhT2V759qmsNJwjQZwBnYE37A7worpOsbtpLbFIIUY//259NreCPcNhs
	PftK4ViNzGf+OvyXdjVghJyZLxVoxWzCzLPXZ8PBXma1xBjk5t6AtM8SqMTHelWsu7d9SHnA
	j8pwhQhFjaS70NM4zvzZd9yWFpUr4/La7QIVL+PS4hiJjqrGUv5Sd7NIqkAlpUSHGPYgGZJS
	QQ==;
Message-Instance: m=1; h=sha256:qQHaKuB4bK4S5KnYkHIZb7p3kOfJCUXiKmAfSLV3
	TZI=:atE2jZNQgVxLVE6AuXnNeGoC6QxIoZAj4RhOQlpTltg=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513949; x=1797118749; bh=
	5rHQtAN0GioXa2b8Thu+T+Aqa+ArPNKXL7u1Yu6CADs=; b=hZ5wfF8BP38MbrS5l/z4g5JeTNc
	VoGq16OqcUaayxicHXDtUconAbdmv86TO7Yq+CUNwy3/y3p7fmiqBQ+AgeEIRJFP/xdMQkDbY6N
	Vi6bRlrAeqSdA9CbPCmDR6tD9fskE4COb3xzlCEIpFPmeuCXL47rBChC15NJSeGtRkfWHrgS2eb
	NB0W00uneQaILDVSo+8+/H10NL+LWbOl4aDRedioxiSLcp+WEl22jzuXJXqKQJos4K63iRDSQej
	s2NrYzGcES2Owv8I9PzCpgtEmaHATgsUoYQQZSLuqbD49EEicWPpQovL0UUqpayTABxBZXrOFDV
	GOsBWXril51UiIw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513949; x=1797118749; bh=
	5rHQtAN0GioXa2b8Thu+T+Aqa+ArPNKXL7u1Yu6CADs=; b=G2Af+VLOhoHX28iNL/jONHzaJwb
	534XntzKdnL6uLgVJsQlEv0l6caodkAUvoS52+xR8LwCdrR0XC4d8rMqY5oP3CqTcL+vOR9hcxM
	yok9WxWz4SwHsF5BUUFAVyqCCDrn2pc0OL+m1lAgXOTg9+DbiBlNQxL4zUh4VmkB1ehtyPYcAjy
	2X/bCzlhcWtDhDx2j5q9iF+z4y/YhUdzvo6wCgPFia/ZLIDQGzindhkRlHqgrks2fcJLg613tRO
	eBGY4sXEwYleuMrMnkT3QVCAXaKzgQC30wZBuPFfg+gW+MV0DAzUhO0fEzGyy2G38iEpa7HvDwl
	gC9hOQ3PyaVZn8Q==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <y6zS88WkBiidnZ9hBm08Dq4X92EEpKzTsUx8@talkjune.com>
Date: Sat, 05 Dec 2026 23:39:05 +0000
Subject: [PATCH v2 3/3] coda: hold vc_mutex while completing a Venus reply
To: "Jan Harkes" <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, codalist@coda.cs.cmu.edu, "Christian
 Brauner" <brauner@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <tfLBlXSsENrGOxG5HdN3biVX0fkwN2YcNSzr@talkjune.com>
References: <tfLBlXSsENrGOxG5HdN3biVX0fkwN2YcNSzr@talkjune.com>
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
not asleep. If a signal is handled after coda_psdev_write() has
unlinked the request from vc_processing and dropped vc_mutex, but
before CODA_REQ_WRITE is set, the waiter sees neither CODA_REQ_WRITE
nor CODA_REQ_ABORT and calls list_del() a second time on the already
unlinked entry. That triggers an oops on the poisoned list pointers,
or -- when CONFIG_DEBUG_LIST or CONFIG_LIST_HARDENED is enabled with
CONFIG_BUG_ON_DATA_CORRUPTION=3Dn -- skips the second list_del() and
lets coda_upcall() free req and its caller free req->uc_data while
coda_psdev_write() is still copying into req->uc_data and updating
req->uc_outSize, req->uc_flags and req->uc_sleep. A failed fget() for
CODA_OPEN_BY_FD also returns without waking the waiter at all.

Keep vc_mutex held from the lookup until copy_from_user(), any
CODA_OPEN_BY_FD fget(), setting CODA_REQ_WRITE or CODA_REQ_ABORT, and
waking the waiter have completed. Holding vc_mutex across
copy_from_user() has the same lockdep relationship with mmap_lock that
coda_psdev_read() already has with copy_to_user(); the locks belong to
separate mm address spaces as long as Venus does not recurse onto
/coda. Set CODA_REQ_WRITE after the CODA_OPEN_BY_FD file lookup and
wake the waiter when that lookup fails too; it then sees a NULL host
file and coda_open() returns -EIO as before.

Found and written with an LLM coding assistant.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Changes in v2:
- Corrected the changelog to describe the signal-interrupt trigger
  between unlink and CODA_REQ_WRITE (oops on second list_del() or UAF
  with list debugging and BUG_ON_DATA_CORRUPTION=3Dn), dropped the
  inaccurate timeout/post-CODA_REQ_WRITE wording, and noted the
  vc_mutex/mmap_lock lockdep relationship with copy_from_user().
- No code changes.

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


