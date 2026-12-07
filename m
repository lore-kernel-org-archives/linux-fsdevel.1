Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683696;
	b=yru1pybNUovR+KxQrcUHjKCLFgpK/49ulSi2QLb2T8slwldRTaCklFguVGFy3oBoe864
	 7gJQnBywBYIpuHirHz+n+/kqq1EDz+n7f6wipkJMcFdzvpfE6EXFCaPB/xHM/PNo+EdIx
	 QlsqnGrY06WDIt6Pr1TUtxuPd+nNGujQd/7A+20CKkjQQEL1FpRu4tQqyn3mcsGR29BaX
	 WQ1XNQ99N4k2Pqd+gPkMvHO9n1f6Y8kJuMnVUQ8vt9tBsSL928g3uVESEL3wHfO0cceTW
	 r3d4GWXJx7xFX95CX+n5EOJD/g6xiC9EgFkjlOG23HvHBWM8motvW5O6nWdZOa44fCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683696;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TyWuzDfXezM/pej2E7l2CTo43l83nzlaYNkee8sksKk=;
	b=mLZIkudjeNB6ZEORFcjcfWM9GVQFdEZ1VeuNiepgLhCd5N1ZwxNZaOBRyI5a4J9jTcPQ
	 txeUcxmt+cStlYpcU3MMiQFFWmpx2UhNV8EW2z0Iq2bC7LWPvJ20onm7UqG578kk/EYb4
	 ZBt+iQI6hEnJz7KJA5ZP2tIpnv6m3K7P/QclIWWdCc0JM4Y3oVdzt/yNpvImnjt3KkJVG
	 JbDMvyLFsI6u+EkWKANNlv4J1WG/stTjNymp555gjptuY5LuX+ZYz1n7F0GHc2RIYDzWF
	 HNWqfln6oEe5D98Mzca3prfhGaq8aSUygecZfW9Vmg5dZqnsKXuNtSrgnbP8DRM6qqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=FSYo4Kca;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=O3LaF2gt;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2FB606A6BF
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 22:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2FB606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=FSYo4Kca;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=O3LaF2gt
DKIM2-Signature: i=1; m=1; t=1796683695; d=talkjune.com; mf=PGIxYXVqMmhw
	eHN5cm01bXFrY212YWxzNndvZnBjcjdtZG9hbnV3M2pmNW94eHdrY3hvZWFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:hxge7YQbdQ+mRsO4QVsHZHfipU4rXeCDwNX1bFEpH2TfbUoE3/ag
	Z10K3PGka9ve/SqSvFNj5PJL5STZ2XAa/ipJ2Ysvw7eR1rL0WEopOahmR7R/6Xnunwj4fiAE
	wyqPQj1qooN1spISwiEg0d58ANlFipEmOvngLFX6SWIiM3liCl/6qAFgX01Z56Hof3wgwKvz
	NdkT10q6DjTybGmT6TJXgqL227WGCE+skHfhsigWFD3Ipn9h5H8bF4WJlmYy+mgnJMXXXYze
	DkzLyC+t01UYQnODiun30TLLVTQso1f9AITDR1DNM0W3b7ckNvz8BxIYKoW28aUPWfieeWoU
	Mw==;
Message-Instance: m=1; h=sha256:5pNptclV5nJKXIQTm2q/fwVRZ3HZM/K8EWy961wf
	UcA=:TyWuzDfXezM/pej2E7l2CTo43l83nzlaYNkee8sksKk=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796683695; x=1797288495; bh=
	TyWuzDfXezM/pej2E7l2CTo43l83nzlaYNkee8sksKk=; b=FSYo4KcaP9zn/sbdaWC4gDHLbsx
	Xh9ZOkJA9Q5Dhlw/YgmxK3vQaVEcYlNRGHYbwtU0d+xc/Zjf+oF39tBxnAfg5I2rkogDAZDT0TF
	Sc+LcLbZpF6b48i4i5chQGY5yekaK/NozBPehz+b5AVtP+eI6bFLHwpiOl+PwAzqTdjrYL0uHhz
	6+6QxPUZt0UonrLWokL8tR/eSBCX3K9rIAA3z9tudFa2dmGxs6HgheoRzXQC+JerwIdQx5TKJCq
	xu5QolYIrOdOIq9/gpRhfsyOPnzCxreLuCIRhjB8o9gCbi1ieZir9/gVVbzObHSE8iJVGXiVLeX
	ZjLxeaHFJ43PSNw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796683695; x=1797288495; bh=
	TyWuzDfXezM/pej2E7l2CTo43l83nzlaYNkee8sksKk=; b=O3LaF2gtiQdc8gu+euF44UQE1Oo
	qkDruwubD+hH8lXxYjAw0M6LExZ+weQMcu5AYyuThQ1i9DHRsbsyxTnxWcP6+MlB1yZW1iSnttN
	EwJQJ7kmpHhj+S3eQRXR23zuTvB7BSdUqKQwcVGA/Ur9raaucVUmbhjapGIeIS8jdlX1nLzT3G4
	Lhcs9+Y8tIavw5CqznLGHe5IUDKErNchpSaYVtRrED3pdrSSR0SwFv+swGD3Dx3Psye1ZFfKUin
	BtHNf+ymCgW/x/aVDplZ1xUMShGZ8vhX0tyjfYZ7oBtMssK3bUjGy0HXLX19sqSA1vk1TxYFxPv
	KTK13MCRhyRs++w==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <tdqO83TDReErlX7PddbBoZdX6DyKS0HR7VIB@talkjune.com>
Date: Mon, 07 Dec 2026 22:48:11 +0000
Subject: Re: [PATCH] hfs: add KUnit tests for 512-byte b-tree node
 operations
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <1c190a8b3a9ec4a22b4871ed4cb8979257e89ccd.camel@dubeyko.com>
References: <tRHvNuoAiBLt3aKUarIP1sTwJoGpSBPJHRtP@talkjune.com>
 <1c190a8b3a9ec4a22b4871ed4cb8979257e89ccd.camel@dubeyko.com>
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

On Mon, 2026-12-07 at 22:39 +0000, Viacheslav Dubeyko wrote:
> Could you name it hfs_bnode_test.c? That matches hfs_time_test.o and
> the hfsplus_*_test.o tests, and the module name would not clash if HFS+
> adds its own bnode test later.
...
> I think that its comment only for one particular test-case. But we can
> add more in the future. So, we need to remove this comment or move it
> from file's comment.
...
> When the node size patch is applied, include/linux/hfs_common.h will
> have HFS_BTREE_NODE_SIZE. The test could use it instead of its own
> constant.

Thanks for the review. I've updated all three points (renamed to
hfs_bnode_test.c, trimmed the file header comment, and switched to
HFS_BTREE_NODE_SIZE on top of the v3 node-size patch) and sent v2:

https://lore.kernel.org/linux-fsdevel/SQ0YV5B1ImbWEu7em5UuJu8XqNUvyvEANxTD@=
talkjune.com/

Thanks,
Mar

