Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513634;
	b=AB4EHI/8inVfTcK3nOWb9Z+XOkf/GDgKw0EzJSA0RTHl8SiTQA/OR2ovigdTOOdQekwW
	 AEpVk9TE/np+NYJFMgHPneXZENlUvYtxn2UJqv5REK/KN93DN3J+y0LxhQ0qeGqprnrnh
	 fTomt115PCBJ8PMgSnbz7YIDk1z1cX6xw7NrepiuC9LzN42qqdQuScq4emDuOPHb7uGgo
	 JUDRtDxuHX7NcPLOTVpWbli54sBDN1/fB4qMDXrxQH4Km2LpWHFKmxhtCwdINdHyqHSJe
	 zhQYCjKFChw16GNvRfhoApEgMkpJgAucgXCR5AXxOzuXbU3CyrV2rfcGlzZm77ZXqnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513634;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Tw4ug2E97KmjkvI8nT8HgwSxe1AMixYChI1kIdasF5w=;
	b=DInVwEgl38MjEMYcOwOgFSwSdWmJV7bdHJPazs1m4MqpOCeEpo/Fam5IYpV3vgNny6mY
	 etZeI09iHBEn6n5pf15jNdMSyoFAYlFgJSPtAF7knL6xopBqpN5KLZl2a77rYUO680ZCx
	 bCAlDPYugtYMWx9UsqpbDZpHO2q+PSkM5uNZlONKVGEqjyWQ4g2eFGgXiJ1kXs9fZ47q/
	 RVMCfDN939oqz39zL7oP5wcGl4x8mXRGb4+gjho80b5w9m0jQj+JjLmYqniSu0Ov935dx
	 geTwZPkkVbXBn8YFQa+R8as9VT2dTXl1XYQs8HQy7hKd/iLNS9XtreyKyW6CLOlihLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=ieeL7eTf;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KmO4TDxE;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F898606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 23:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F898606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=ieeL7eTf;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KmO4TDxE
DKIM2-Signature: i=1; m=1; t=1796513633; d=talkjune.com; mf=PGIxYXVqeWc3
	N3V1ZXMyZ3hnZ2lpcm1vNnYzN3J3cmptdnBybWt3cjV6aXVwcWVja25qNXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:ToA1789Ok8Q88aqiN3Qcw8Wa9tI+g7fKg/ebOs6mXVPdldzh0te8
	gomn+HDPuOiM+Li7dCVAkJPs3g/5HmWFe2pokhfadpwvwb3dSwIwGwSqleC+ZUGKya2SnEhk
	MJqS6+KJSy2FYv0oBlcL2ELeoD2F94Ie7b+rAn7j6R1dpGO9IJUUDUcI+7R8fjRDHtMH8ISu
	GuyEBHwFxaXV8murd22KNe8UXBEDhuLC0RQNQ8a5kL30y9SVdxUQqotT9/4aiQ1ROTbcWAyC
	CrBkOKDw2wWu3GQ0VbZWHTieoWnVJzcmhknTwQS3O3cRg5wkJ21m8D6czNl1EQsW8DeFp9hJ
	DQ==;
Message-Instance: m=1; h=sha256:8ESyOrje/6dgu4jfgtLMvX/cYeJyXcsoZFBRg0VM
	/Pc=:k+hcrG0mKQlZqVgwhiaFnUZW74sIZLBzhTiofbl5cks=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513633; x=1797118433; bh=
	Tw4ug2E97KmjkvI8nT8HgwSxe1AMixYChI1kIdasF5w=; b=ieeL7eTf4QxyY5kMP8mqi43oIJ4
	PS0UuWB5LN66twKTMdnl7ja1+nrWZhhC8dWVE2rtZsXqphnIuUXWmq/KMnHbkbzRMk/+2s4NP2X
	3mqNlTrQo0ABVurRXWxc7YDyn+rgaaL2A7q/OFBSsoWlbX834OGBC1pcU7zjmTgY0JoQ0FhVzEH
	0/RQI6TZmFgnjnGezSXYf6vRD7WwngGceaPDCWh39Rs9sK3yWJJ3dq7DlE1iCfiZIii+9r9bHtF
	tbJ2Bvh+Je4MU8ClSfjWIIIMzxHironAoIslJk7VBPA2W+l6oChDKBAwLVUReBCVfSTfmwhZT/R
	oG96ie1UOD6vkpg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513633; x=1797118433; bh=
	Tw4ug2E97KmjkvI8nT8HgwSxe1AMixYChI1kIdasF5w=; b=KmO4TDxEUX9ZsTFMdsS5puPJhbt
	uMejSBC0sDfTA1o8iEtSnU5lFzOWP2iVAIDZw7HyuHEa1k0cDXc6a+yuGZoD/CC/U25PCfyoxRn
	X+LYYXdp83RmB+qC1IaSYqn0SW1RUOkef8AG1tLJGSI3h0NdPX49fun7scbW8ZVg3sNJW2sLaCt
	S28gkYrxWnvO5D8y9ZDOA9RJBxf2xjNc41DKvbAd3FHS70h7HCXH0Pdgct6wo/ZWRdg3oDYpMmn
	cCgMOdpJXF8fhFdc5YHzBf+E4BGOiaK+vIVbXfkS5/sVcs/HREWOeeAjFrhvK5mNW/IguEHRQLG
	n1LRjKAsf5P1Z2A==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <lk9r5FjteaCTUIwPCFlP6QPAGqlRinQBAxj2@talkjune.com>
Date: Sat, 05 Dec 2026 23:33:50 +0000
Subject: [PATCH v2 1/3] coda: bound the symlink target in venus_readlink()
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

venus_readlink() copies the link target from the reply buffer using
coda_readlink.data as an offset and coda_readlink.count as a length,
without checking either against the reply size returned by Venus.
count is only clamped from above to *length - 1, so a malfunctioning
Venus returning a short reply, a negative count, or an out-of-range
offset would cause venus_readlink() to read past the reply buffer or
pass a negative length to memcpy().

As defensive hardening against a buggy or short reply from Venus,
reject a reply that is shorter than struct coda_readlink_out, has a
negative count, or whose target does not lie within the reply.

Found and written with an LLM coding assistant.

Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Changes in v2:
- Reframed as defensive hardening against a buggy or short reply from
  Venus and dropped security wording, Fixes:, and Cc: stable.
- No code changes.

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


