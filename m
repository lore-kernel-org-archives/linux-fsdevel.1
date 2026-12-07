Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678745;
	b=ua8ndRmUB+kEY4ApwQbJ1c/5+2noCon18X5pk0c70UvWG8AXPUXH2/9cnvpQi3YoLR/m
	 3lS9594plDUYDOANnXLQRkxdK3wYjxBB8OHEHYBNdVBBZOTdQtIlBFhx+5uMdqRciZeIZ
	 IP6bbeirLpbL/+ol14VCopV+ZEv+Nz76PPe6hhoNX+3RhR2uEy2/0sr5mUUTlV68pufw/
	 Wy4YNGJq9Pc/G0UHD0fNEyNjo9GsUGpGqWD9HKy/zFmuWWGIyn7W/Xk4Xs5AUERUDZuSr
	 BlXegBQb8+gFU20TdVBNHsttcX4yJYpTbH7Blm7EDu5z4I4ZHN56nwZMTNLTmmTcvqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678745;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EjYjwRKZiHvw6UfffuOGaXLMHFnD9w/CBi0Exg9Yt1A=;
	b=WzbJ3S1avXclZXzO97/9tdDt/zsU+WKH7Ta8I7ReacolA3+HV8gAY4kQpXBBbac1C/8R
	 dG11yAPazVPTpnuuJr65bvP7pS/DR0/Dp6xLVE3BIp6v5zxeGJsOkeffiqnOFYRGw1uXc
	 m1Q+9wbEMKHmMHWeNF+OBRmXc5Z9qE2Gc/hDo5L3mXE78PqpXDay8xrDwJN3AKcjXE2kO
	 Grl55hP1Kw83gWDF7NXpg7aCEz1UDkrB6DJnHaT32t81VE7hitGNfMtdWxnf/v2nq2RYb
	 Uic4DSqplAb8SUonEZkvg4nUBum066rCDfHcBDFSj+WUucTvlt+nAHhinTHBCXgVW2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=PN73pDEo;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=P55rIHMm;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F974606A338
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 21:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F974606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=PN73pDEo;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=P55rIHMm
DKIM2-Signature: i=1; m=1; t=1796678744; d=talkjune.com; mf=PGIxYXVqMnpr
	a25kZHB2bjRydW51bDV5Y2F3b2VyZm00MnV2dnJzendmNWMyZmt4dXFxa2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:IxKJFHfmhoKqb82LxXhRKNmgBT9/u1W6MG0z/fuBLLX0tYJgwEES
	tRMFxDmzbPB8Hs7/YmnClprvQ29OT3i2wis2byWJh8YhRgbtIlWFtCqsZ6q4/GI6AN30L1eL
	Ty2Xlv+vXVf/I2hAZUcATSOi9OueqEJtaG3iLrfx7YMtbrnrHNAsSVoh0BIp2X/HklkEmbzv
	tJplXcpb8Y7/vdwha2r96Yit6hLFNeot5DdaeMf1IkC6Os1uUwW6TNk4J/1z/f7c9bGX0I9t
	a+I9duDysLA1WSVtLkGp1umKrYAfDv1+6Bn6AKNPS37T4MmQIm/AoI/RECrlMv8l9yE+QCe4
	lA==;
Message-Instance: m=1; h=sha256:lcc8bXfH1NBt453d4Mv0QPeR8t/QtIXqp1+iXq3o
	zjk=:VK99YV51lo/dr9iR7PuI3njCzoGEtAipmb0QnhheJ/g=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796678744; x=1797283544; bh=
	EjYjwRKZiHvw6UfffuOGaXLMHFnD9w/CBi0Exg9Yt1A=; b=PN73pDEoXocw5eEIt5TsKHfJpWn
	dyNRsjlYD97H3ZSiKKgZoC3jz3gIH9bvShb+YIulRglKjrGc0I3gFXT7WTzqbKH1+Xx1xMBIPB/
	LdLhtOJWs5/7m6VchN+OtoLG4wdKOlV4iHtZkrBHLE8kXyBJD3dAAHtUXCIGBxTCtTtnGeNygK4
	NEV0qTH95xphrC490BMh6xB+IGscF38dxEx9Co/G6VnKDqnj9h03DaMP6TxTE7Oj3U3rebiNPOQ
	SFs6xKWShTikJG60duzrijLiYhZn6phg4Trv3v/WUTENTII7MAx8RZstVy+e4eNl5BimDHD8vPr
	zueNKgRnnkZfMkQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796678744; x=1797283544; bh=
	EjYjwRKZiHvw6UfffuOGaXLMHFnD9w/CBi0Exg9Yt1A=; b=P55rIHMmDMllG8upehJED0SYihK
	FhyMwFFUU9kh9RmkA0tSaQpMw2t193XmWrDaqdtYdTKS1yP8bT0haMKA2D30bZVLbOexDpy1uFh
	rXxfUKzRWJjx+lyE6qk7Dj69IxcamGxy34ON/j3h5iqtNV0fNkNoGS3k5bz92BksJKXxmmsmKzu
	dfVmYDqXy6CcB0kwe9uOASJ/ynHdDTUAjmuioyfJ58lK7YUAT16nBMTk1FL2Qn1ftYGtIZbhGkj
	9e7lAli8sGQ3kMaZ+aPWpc1dCE/HHtp6gPGofYwJbJzz5HsYqB7niWKtDm7fB0M7mq/mitZiwDl
	yHhPF2TPJSWXLyw==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <RbzkMJG15zMyNhKdRtDMKux0a8O8txxAIYEA@talkjune.com>
Date: Mon, 07 Dec 2026 21:25:40 +0000
Subject: Re: [PATCH v2] hfs: reject b-tree node sizes other than 512 bytes
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <de73f639403abb6a2923c7027f6f135c77f0397a.camel@dubeyko.com>
References: <cqBIXnOxXx3ey7plxkEtHUghzAOub4g70HWj@talkjune.com>
 <de73f639403abb6a2923c7027f6f135c77f0397a.camel@dubeyko.com>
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

On Mon, 2026-12-07 at 21:17 +0000, Viacheslav Dubeyko wrote:
> > +#define HFS_BTREE_NODE_SIZE			512	/* The only
> > HFS node size */
>
> I think maybe it will be better to use SZ_512 here. What do you think?
>
> So, the patch looks good. I can pick it up as it is. But if you are
> ready to polish it slightly, then let me know should I wait the v3 or
> pick up the v2 of the patch?

Thanks for testing v2 and for the review!

Agreed on keeping hfs_btree_name() and the pages_per_bnode cleanup as
separate follow-ups so this fix stays small for stable.

Using SZ_512 is cleaner, so I've just sent v3 with SZ_512 (and
#include <linux/sizes.h> in include/linux/hfs_common.h):

https://lore.kernel.org/linux-fsdevel/KAvqzgZqK2um4RMFOgD9QYWvCXEJPqY4bPiS@=
talkjune.com/

Thanks,
Mar

