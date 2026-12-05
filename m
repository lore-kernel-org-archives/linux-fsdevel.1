Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796450009;
	b=wXdo5j/A+4C6DHjLaeUoyA5XdbmKXho9EqyAB0WhP8OcoV36oQmHbo5gcg0XJ2UKioRL
	 6mo3LlgQhFaw6gmM4khPLT62980TVpDJhdJ77qLpOUVD/sjTEqbvCB8XxiiakGk2oVU60
	 sKnElycqEYmXAJOANAtnX35PiHJudgcJ7/XQ0xYe/q2zaZOXk9ulMuKf/sYTbJMjjkDSQ
	 7Iol/8LUu0tS5fsfAdg/e9RbzYOdkT2+6MazsvfaKHM8ZAEzakHV6e9qBzGdFrroHOZpr
	 JakzuKllAMuRzZ2FNL/MNhl4Ys5/uRVV9uYPwFio9j2BFyugBtW96KJCepmMz4pl5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796450009;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yc2osLRmfl8OvXiU39n88e36NkreMJNNk1c8u2o+XRU=;
	b=w84/0KiOIEPT8Ae2DZoZFz1f1F2LE+voODGlDZA0c5QCWLCUXcC86+pMizukpzDfuSbN
	 Vy2lOGvb0+bA0HreS9Wcy6ASoQsaxZ0sSfKYwBTMoKUWHDlyJqX9dO5MyZb9VkbhUs33l
	 F7JedMLf13eqFQFqKLqhWoGLM9szprkIhm+pIAH/OCtnWKO/rPD2+G8tjh3W7vXIem2c0
	 37TEO1tan3vHSjjlWjld5JD4du3FU6SNFv70q/6sF8cN9rJA/4AnPJrSTLOrh0RT1MJzb
	 1hxwcDmL5SgkwepsTY65Gsx4etNQupTpNbpkejBiUB0JnER8vTnMNSXDFn2eJ7UBh/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=RX3ObXvS;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=OuIxfFlv;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E594D606A322
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 05:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E594D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=RX3ObXvS;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=OuIxfFlv
DKIM2-Signature: i=1; m=1; t=1796450008; d=talkjune.com; mf=PGIxYXVqeWpt
	eDVsNHNhdXE0d2MybGY0emJ2aXJ5aGxlbXEzd2tpZGZsNmJqZ242cWR6amFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:Xqgn4qyjF0tH33bXKIUYsJhol8FxUNRnUCQSWB71GVnBODQaVBL+
	Wmb3PBilWZkBXms74Wdu4Ro+sN5VsbKyVDsNRw8SlLH8WfM46/SqY9t3ZVlgoGPMbJtxCccB
	Q/JSU7eyutDnw2yXsxNzvUn4Im8IoLDDQYrg/1pHswfzKP4XTI3TICv5oxt+ImftmH7WTDIp
	+zVZUOMb+imZDTMaX9K3nEyfKG1Kl+7EERbMkfx1LZnNnTlIdsRwvOAF37hR4szYPDcRRCyT
	YY2tlEwNuqvgg+WmrT9J28t8bGCxzdkZ0ZucRGYTA9d2miBfvEj3BsupQVdYqs56Q9r0xBVL
	fw==;
Message-Instance: m=1; h=sha256:G3/dW0OrwRABR+jQD8gsftB6ss+Dmvz1PgomPIVE
	JqA=:s5UWxxh4DJmYaNH4RC6HOEqr7oxdgIp+jkPkGNEC5dY=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796450008; x=1797054808; bh=
	yc2osLRmfl8OvXiU39n88e36NkreMJNNk1c8u2o+XRU=; b=RX3ObXvSmWMqsQyvdVb9FROlHYc
	YafRSZ0DPAhceqLmKR+vK0OwSCDtwOUY4GHCC0L3AAYvj3tQnv4Rr3oKRZ9JkwuGWY5mEkHQsE5
	vDXcP5DsJRvOjCvl1PQBISBM7rl7ZLqZKe7z/JxHWGlOpzXSPVDyRK7ARiAnkS4Bn4lqAl06bIj
	9gjfA7C9uZdlaPf81KKU03QwtyH+WGBqObHVgJlyPdTtXHTf3z9E0pVBPM1U/ZyN+bpSMbf1CJP
	/Ao1N7E1slNh46sSfwniXH5G8oqoGuiizX2JKCpf+BBBepU+eMCPiKQte9VbpTmxu2vpI9xLVDN
	hlc3AdTMikA6cTQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796450008; x=1797054808; bh=
	yc2osLRmfl8OvXiU39n88e36NkreMJNNk1c8u2o+XRU=; b=OuIxfFlvmuDXnXYDgUCIXrRfI9+
	QusEdqT1wfsfPxm5gGWtTYqya8e1S25R2vP8GijPtuHD+kyoHr9NcisBdkUunINkOXc8wptC+sb
	88aI23GXHzn8eRPhSEUwFPJGwGmIKQTCtMX+ilykpnIjawLMLjtMt/yV8Aeg1j0FCee6wTb520q
	EBiiErADEBhEI9ilUQuQPUdGiKL8kjXw+gfeyF2+dILhIZxptVEYlomty79SHrmUunlYwpb2ldM
	Rp2JvQC0E8Wo/QwqgZOUz5stcdQ1nvbDB/v76kSu+Qnv/ZsjaEp5Tj1WTO/fjNSmC6g4TcjiQ8l
	sNJsEuudSeuL25w==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <gYJRk7zBmEizQaGZgsTqn6wKUdo0Hjm6x7xA@talkjune.com>
Date: Sat, 05 Dec 2026 05:53:24 +0000
Subject: [PATCH 2/3] coda: bound the pioctl output in venus_pioctl()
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

venus_pioctl() checks the OUT data Venus returned with

	if (outsize < (long)outp->coda_ioctl.data + outp->coda_ioctl.len)

in signed arithmetic. A negative data offset passes it, and so does a
large one whose sum with len wraps negative. copy_to_user() then copies
len bytes from that offset relative to the reply buffer, which can be
any kernel address, to the caller's buffer.

Check the offset and length as unsigned values against the size of the
reply, as venus_readlink() now does.

Found and written with an LLM coding assistant.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/coda/upcall.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/coda/upcall.c b/fs/coda/upcall.c
index 8cf688a04..d3c60017f 100644
--- a/fs/coda/upcall.c
+++ b/fs/coda/upcall.c
@@ -489,6 +489,7 @@ int venus_pioctl(struct super_block *sb, struct CodaFid=
 *fid,
         union outputArgs *outp; =20
 	int insize, outsize, error;
 	int iocsize;
+	size_t replen, offset;
=20
 	insize =3D VC_MAXMSGSIZE;
 	UPARG(CODA_IOCTL);
@@ -533,7 +534,12 @@ int venus_pioctl(struct super_block *sb, struct CodaFi=
d *fid,
 		goto exit;=20
 	}
=20
-	if (outsize < (long)outp->coda_ioctl.data + outp->coda_ioctl.len) {
+	/* The OUT data must lie within the reply Venus wrote. */
+	replen =3D outsize;
+	offset =3D (unsigned long)outp->coda_ioctl.data;
+	if (replen < sizeof(struct coda_ioctl_out) ||
+	    outp->coda_ioctl.len < 0 || offset > replen ||
+	    outp->coda_ioctl.len > replen - offset) {
 		error =3D -EINVAL;
 		goto exit;
 	}
@@ -545,8 +551,7 @@ int venus_pioctl(struct super_block *sb, struct CodaFid=
 *fid,
         }
=20
 	/* Copy out the OUT buffer. */
-	if (copy_to_user(data->vi.out,
-			 (char *)outp + (long)outp->coda_ioctl.data,
+	if (copy_to_user(data->vi.out, (char *)outp + offset,
 			 outp->coda_ioctl.len)) {
 		error =3D -EFAULT;
 		goto exit;
--=20
2.53.0


