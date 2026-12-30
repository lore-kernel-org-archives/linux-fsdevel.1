Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798597202;
	b=M6ayVSvdv0LlVsqERSreN1igbTzYDVwHs+A4tqGVjCNPQqXbdmo3Wez44uqVqRaG3M6B
	 X+wrMnb4VDmxOpqn52qWo1U3O/B8Ni8PoBxDJw9QexjY4ml5n1P2C31KS7FO4X+ywlWQP
	 U+oC/90Ver7yU/RSHCFARpE+p9CuiF56YsA5yoWk1Fabiww6Lg8nn7V6UuT+JGkG4qtg8
	 i8q6P5Szv5Uk7y/9raXumda0Oljt+BvT+zQ6QgUYk0jC3/oBYWm7yjqYbdkVQLBIsVlnD
	 +yBRfn+/bYt2CaqGAhUpcOwJ/SBLIUwwrnrkCviSRp+3GFvf0PKwDrXgbOIAF7o1lAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798597202;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=zYk5+gI/CH3n7GUNbvYwU0nLV7UbgISJzMd7ENffZ9Y=;
	b=1AfTY9EbXGrNVU1WekCwrcRvKnDlMzAIqrpfYrWEEZE9+NUXbZWJ3aAHRE3YQu6WNaq2
	 KhZBb5WLFQIFnYLxfuXYeCL5c2/tIvIDdeQBOFgWbY3pDCHVhEp70IdeOpBNmblthq5SC
	 v1RHC4qLp/FjnKYyE8etLq4d+HlOHNIdq5uYKyMqPlJ7uS/ZV3UPO4pBA52VkYLyPEsZT
	 6u+rjbhdQ8u/AdRfQ4YKIsQjQhHb51u0a5sk9g8ES8WZXponMeNxd9evtWy/mCvKSVXsP
	 XmEjjFSZwpJ4qddP/Q3r4/Mhf9Oz5oPjygYX/8cJb2WBHbBGzn3CKZ44bvtvvbn1DrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=astolfo.dev;
	spf=pass smtp.mailfrom=astolfo.dev;
	dkim=pass header.d=astolfo.dev header.i=@astolfo.dev header.a=rsa-sha256 header.s=fm1 header.b=Lrs4BVFy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YoNjW2+A;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DCE606A335
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 02:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2DCE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astolfo.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astolfo.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astolfo.dev header.i=@astolfo.dev header.a=rsa-sha256 header.s=fm1 header.b=Lrs4BVFy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YoNjW2+A
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D9D7B7A015A
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 21:19:59 -0500 (EST)
Received: from phl-imap-17 ([10.202.2.105])
  by phl-compute-04.internal (MEProxy); Tue, 29 Dec 2026 21:19:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astolfo.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798597197;
	 x=1798683597; bh=zYk5+gI/CH3n7GUNbvYwU0nLV7UbgISJzMd7ENffZ9Y=; b=
	Lrs4BVFywXFWNIMqXtzU35cfhxPCc+WtZdrEf1dB25sAsBERefVXuofRqgElNPNM
	eDrcCpRC9BddzhI1iT/v/5mPKL1ePaukHnn//EVZKKusW0jzMqO/UrAeiVhyBOdc
	evwMYkXmd4wl6VoilMrs7oa3i3a6ZGEn1W+SW80Qf5RAj4AePBZPCi5U/bIZEo35
	Lvpz/CkRXdMLW9dXANO2+XV+HeHEHG+xsKqoC2Q03ZKC9aZHuqADlSBOxbcMUOO8
	KJNcRvzFIgpMoubneyaXS445dbvCliHFhyWuv9nct1XDKFtN8cg2a07Lw6XiF7FX
	wruthBV1F+M7sYImkaoiMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798597197; x=
	1798683597; bh=zYk5+gI/CH3n7GUNbvYwU0nLV7UbgISJzMd7ENffZ9Y=; b=Y
	oNjW2+AYRyYf31w5vyH9mNKvQOABQLbip7prSkghQ8Do25KHlrY78McIscCAmexT
	WsJ9tc+c9vfRhNC5u2bftPPDXp9ewvoobEH85F6Avy6D7kyHqCNgOmCkpra+JL6D
	2TCE7irV+BOlddyxTMDKfyJys7Bm8YgWI5wgIMpFUcGC7yMzXBrVRv1PB7yNLLIZ
	gaeh3Z8v7lgYLsoKxbjgRNMFgu+xPzUqI4LCcyzg15NVstiioWolkgrBtQt+Smrt
	yAW3gaBUY/Im+s0QUJXMVfEVTDkkd9c/afdCn0Vg8ubGwRiL+EVpzBEr4tdcAb/5
	qvMDnGs+N2b4JQTT0ac3g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astolfo.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798597197; d=astolfo.dev;
	mf=PGdpdEBhc3RvbGZvLmRldj4=;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:e0Dxvekwn00wHjUeRDIa2REzjUlw86T2wqF5UIBCPet9qkI
	uMGHA3Br/lRT1DUwvJh2+sXRc3aur2LClRmsR7a/C0qWQtoETO7S9kiOJftHVTqY
	/+6Xyrsg5gDKvwaXkh5xFzqWglqWxE+69fZjC3a8pXWkmmnyhyTo1lbiVy5mI2/J
	qqjOhnJYO6s9luj3u2PAAKiwZhh52Jzz/CTcGeeFAR3LwT1X2WpHmH+A7qiFOOqm
	5jwPTrDLYmSBlhLp+7oHAfKV44UqQOtGgfRju6zo9+Ia+LtC7He3CIaGq5A2WG19
	JUbvC0TfPlrpaUwzNJMzadHSsPkiEHwizY2u4KQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SWEvHsF9uUV5MVVI471vnyj8ykzm//WO96PHD9+YGKs=:zYk5+gI/CH3n7GUNbvYwU0nLV7UbgISJzMd7ENffZ9Y=;
X-ME-Sender: <xms:TGo0a92J0O7kYUO6aAMaQIpoRbavJDuy8Qk7qhDlFNs9lAJLZYfz9w>
    <xme:TGo0a-4U8qMm3pAivlCdNXMqhr-Eb5ENHIjdHIj4E60KTBUxpES9SNNdJLP609sBT
    yc9mvOZCk5474twzcoESZR7lWDozD6xVdXb0RV_rV2Os8LQg7fJ5xnO>
X-ME-Proxy-Cause: dmFkZTFS5CWRz2Y0ZROTSOjaaInQ1hyVnGYo8QFUmM3yUX5KsC8bmL/iGh4hk5CLkgZ2Qk
    DlvKJ1XEmJX8NiJwPHv6dbOKNeX4MUPjw9AW7FrxfyO2DU1L3yyZoQQ8/5jwOOrsoUiJLD
    a2GNPI9RXbM7mqrj5SZ+ybwSte/qFWjUBLHD/aFtBLL5vYu3jUw0faEB2sbdWJ1y2xXVt3
    QkHofyEW/V/S5JiV1kG62x/OZthXzOiUNHYodtA3l2UY7R2f8/Lg1cq4StnN3aY3/lLe4y
    lAZBovXS0u9fd8KngmIsGXkBJZVmkZOQi0H3+ciKwpEOU+qcP8FXLT9APwSCC6Sm4y2+df
    tN0xB1M++I17RJyLUNs9z2hb3PSLVrMfB0WhnBY5zhohkTx4czR+ogFilKObVoOUcQrAWb
    JbyYxL9lUJf2HXxVbc6b5ICZFSbiRwdYgzw77h+34eVoAngNt5KXQCGRwVqkEqvbw9RStv
    THgQ+vtyIBNlN8vYXMSGIc8hvmu6Utz15MJk9UdXZ8eTxUIImyteBwYvIkum6QCPTpfgd9
    bpjgmf5t3FJ4q1UZOXiXl4GBMtZIr2s9dP5ovmYEBi2a3HFS2zfLwjgQ8Ww3GtYcTtZ12j
    YQGqdz9IMNTYrmU4O8UR8pwKxVuTLCO+ZnCgl9WkYuJ+INwr1KHm2IBL3VeQ
X-ME-Proxy: <xmx:TGo0a08kAYWLeCHEEJIN9dTw5yzg6Q1MmEcpRPjkog5PlWVyQdHraw>
    <xmx:TGo0a4jaIGAzWMEwOX2hlb2FjNpkHxK_wTra-08rBPBbxYOE05YA1A>
    <xmx:TGo0a1Z1BKAh02A-8xU-4GawBaYAoI9-UX1KD8ve3WcY3Y_I5AwV3A>
    <xmx:TGo0a992RxVROOzNw-WhGn5zEdS5XfdNL-M2poGZ32LGM6QInt6d_g>
    <xmx:TWo0a5hDkwIA7kvX3qxDBScICs-5uzN38baqEZsXOELHbx7gy-h9rDuh>
Feedback-ID: i353e4863:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B4454C40071; Tue, 29 Dec 2026 21:19:56 -0500 (EST)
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
Date: Tue, 29 Dec 2026 21:19:36 -0500
From: Astolfo <git@astolfo.dev>
To: "Harry Yoo" <harry@kernel.org>
Cc: linux-mm@kvack.org, "Andrew Morton" <akpm@linux-foundation.org>,
 vbabka@kernel.org, hannes@cmpxchg.org, nat@pixelcluster.dev,
 arunpravin.paneerselvam@amd.com, corbet@lwn.net,
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-fsdevel@vger.kernel.org
Message-Id: <0417d141-c815-4265-be90-ccb4cc541c9f@app.fastmail.com>
In-Reply-To: <azOcmZFU3T1QxeIC@kernel.org>
References: <110961a5-bc9e-4be2-bed2-10c3d8895a23@app.fastmail.com>
 <azOcmZFU3T1QxeIC@kernel.org>
Subject: Re: [RFC PATCH] mm: include shrinkable GPU pool pages in MemAvailable
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 29, 2026 at 12:15:11PM +0000, Harry Yoo wrote:
> You cannot contribute to the Linux kernel as an anime character.
> Please provide your real identity (as mentioned in the process
> documentation).

Thank you for your response. I believe you may be referring to an
earlier version of the submission guidelines.

The explicit requirement to use real names was removed by Linus
Torvalds in February 2023, in commit d4563201f33a [1].

In particular, Linus explains that "we've
always accepted nicknames".

The current documentation only requires "a known identity".

Astolfo is my persistent online identity, which I use for my
development work. The domain associated with my email address,
astolfo.dev, has been registered since August 26, 2020, as can
be verified through WHOIS. You can also find me under this
identity on GitHub and GitLab.

Accepting contributions under established pseudonyms is an
existing practice in the Linux kernel community, with examples
including Asahi Lina [2] and lollipopkit [3].

Is there an additional requirement that I have overlooked?

Thank you, and happy holidays!

Best regards,
Astolfo

[1] https://github.com/torvalds/linux/commit/d4563201f33a022fc0353033d9dfeb1606a88330
[2] https://github.com/torvalds/linux/commit/80df573af9ef3aa63e1bacb6e17d57a7cd69afe2
[3] https://github.com/torvalds/linux/commit/3a3d93070c5ec8b8049d57025987ba313420bda9
