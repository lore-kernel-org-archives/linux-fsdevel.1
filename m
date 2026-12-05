Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449850;
	b=Eq9O7nQTcyFeisumzf1X8VxgWtAgR0r3QHGVaGHSVr31D89zdp/UElnfV91Jge3BcDWV
	 7JHjut0ZXe2JB4+thbncNptUCKt+WUYctw98B61aez+Vy6Xo0cH7Jb5mwh2T/73ooyPNX
	 dUI/j5Sw4GB9wvJZtTabGU6VijQ6HHvljAPUFcrdYlOn+cRasQwPr2c882C5IzIideRPO
	 uMjWCfv9izTr2Np5t37EEX0s6ED3EaykWCE9rK0pXxmfyAUY88/NtmSVENzIujVqalKlA
	 rdPiQWGgcY/AHP6nNmdUvujRK+tbqOJK2xszDHhwYsxEKfpsXYOIiKZ2IfG3rMty1Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449850;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=csCIQ3MXr3o9FDbwWb23cSgMPmQNJg/tXKNoT/qtr00=;
	b=xXuZQ93TXKmGb0p+ShTVaXo05f5X44J/QZpjUkfuptlfPDQmybImknho/s10aIScIDpw
	 2qcGmyuPVB7XqlMhrLtewugWrdOt7L4tFEY66lAvxvU05uq6Y5yje5b3mA6R8FP7JKNrQ
	 7er27ic+Z6SSzGSQc60mxTXbzNvuMbuRbLX8j8wogQDYqanc1gowhG73Uk/u3ESfJIAt4
	 F3wWJjg0ZfSrWqqbZJum7ONdiR63/kgZR7dYZMTrUO9xccMJYhfEKUGfx/sIhD1zTozbW
	 XC1jsN0MdJq5WdZWnDzll46IXZW66vMcbR0t29g5sfprekN8BsfkJKxFazp1wYvMXnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=UgSNLPb8;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=TjmCxram;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93613606A322
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 05:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93613606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=UgSNLPb8;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=TjmCxram
DKIM2-Signature: i=1; m=1; t=1796449849; d=talkjune.com; mf=PGIxYXVqeXB4
	Y2I0eXlpdjJncWJzNzZjM2J1cjV0Ynl5dmpseDQzN3JrZ3Q2c2dkcHdhcXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:L8Pw7jfOPGz1UNBEXDSjZEpJ83/8A/ATmR36G72GogvRZsOtMEBp
	n7/kKbinE/4MVc200hmLoa3XfcBOoIcMNOfc1kdZNxw9eA28aY0axpuM/xPEF3I0ZRcprlEV
	JUYl17VsOgC4YWPczF1ty7Hl8KPCAliltM1VyU4YiAiOSQ8C4mCYTAa1Ke1TEJ+KEdeeb6y6
	oQcRPX8Vtixr+PawjFzV5pv//juef8ouZATEsSoVS60GmQgDk2El6GJHPPd/xFbzIlC3s+mp
	kX69hs1aLj68t/noe+RmbT8VHJB6iGjSKR66OvTmO5Y827cDJRHtQmKoGIQVXI2u8p6LpVKu
	pw==;
Message-Instance: m=1; h=sha256:mS7v0v7BIId+Y6pyJKMijMC/Ck1zgCpyIqcycQ5S
	eW4=:9w0UGOTwiXXct3hcKTNea0LjsiOxYY97ZpJ9Om+40a0=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796449849; x=1797054649; bh=
	csCIQ3MXr3o9FDbwWb23cSgMPmQNJg/tXKNoT/qtr00=; b=UgSNLPb8OUhlzMAO7SZjOGAqkEl
	mJ7ZF78iy9CS7jm/850udMGLpVzc05Lzu6L5XIiMjAha4jo/3uQccEVvbAIdnA14t09xnAeVRjW
	ox84I2F7/+LCnDlYFUKGIpTHIXr0h8UyWhydp1gJEZ9ZCKAbdJjQKs7Cw7zyft5ByNGaofAF4mP
	7Af5jblseUv3SiWypYQwdQ73aZVdLRyXarXm0+jRa0ePEJqF91sCjlWxO2qKQ8Z7uonXGhEKM/X
	SjMNYMwSIpJWO6iI+9aDDDIwV775rXfEB+G/X4tc1ze9vYRTPq18/spWzpMl0pedliDIYTNCyXV
	GiXZ+SEHWctfiaQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796449849; x=1797054649; bh=
	csCIQ3MXr3o9FDbwWb23cSgMPmQNJg/tXKNoT/qtr00=; b=TjmCxramNaEgCGHHkM7Ay6Fz2g6
	6jQ4nlT04ESKqGQ2uiqlawoHk7MsPK4q0SnBkJtC3A/W2S7p+f1nBhW6BREiEN5CUBsf7sAuBHp
	YLkl7i7lh8znPtF2y7MrBqv+SdE/yNACh709OrkuyEfU3DObr05nw7D+ASJeeGU4i/CEF7+TrHl
	O6jeHEmLwIKi1ktd+wpUmTjBpeMyCT59RMu+TAFSFtRz/oa8LVJshQ/odOE7yei9GLW6jPtjBsy
	15pXDp95Ho9No7UlSM5+HysztmK89g2Yx5iBZ7yG5oKIKolH8+UrWGxE1SWgzIsii4uJLdMM8ze
	dVtJeMdIMHcieiA==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <CAtD15okso9TXEZK8vrRecPdmQxfOYaArhfY@talkjune.com>
Date: Sat, 05 Dec 2026 05:50:46 +0000
Subject: [PATCH 1/3] coda: bound the symlink target in venus_readlink()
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

venus_readlink() copies the link target from the reply Venus wrote at
the offset Venus put in coda_readlink.data, for coda_readlink.count
bytes. Neither is checked against the size of the reply. count is
only clamped from above, to the PAGE_SIZE - 1 the folio can hold, so
a negative count turns into a huge memcpy() length, and data is used
as an arbitrary 64-bit offset from the reply buffer, so the folio
receives whatever kernel memory that offset points at. readlink() then
returns it to any user who can read the symlink.

Reject a reply that is shorter than struct coda_readlink_out, has a
negative count, or whose target does not lie within the reply.

Found and written with an LLM coding assistant.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/coda/upcall.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/coda/upcall.c b/fs/coda/upcall.c
index 3438119b5..8cf688a04 100644
--- a/fs/coda/upcall.c
+++ b/fs/coda/upcall.c
@@ -361,15 +361,25 @@ int venus_readlink(struct super_block *sb, struct Cod=
aFid *fid,
=20
 	error =3D coda_upcall(coda_vcp(sb), insize, &outsize, inp);
 	if (!error) {
+		size_t replen =3D outsize;
+		size_t offset =3D (unsigned long)outp->coda_readlink.data;
+
 		retlen =3D outp->coda_readlink.count;
+		/* The link target must lie within the reply Venus wrote. */
+		if (replen < sizeof(struct coda_readlink_out) || retlen < 0 ||
+		    offset > replen || retlen > replen - offset) {
+			error =3D -EINVAL;
+			goto exit;
+		}
 		if (retlen >=3D *length)
 			retlen =3D *length - 1;
 		*length =3D retlen;
-		result =3D  (char *)outp + (long)outp->coda_readlink.data;
+		result =3D  (char *)outp + offset;
 		memcpy(buffer, result, retlen);
 		*(buffer + retlen) =3D '\0';
 	}
=20
+exit:
 	kvfree(inp);
         return error;
 }
--=20
2.53.0


