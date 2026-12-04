Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422966;
	b=DUjNd1WWPWcUNvuvewN1U51cL7jbgbStgVdwIhv06NB+KM21GGYUWqJ4FvYuazWfs/pV
	 F8hSuUOYGBCjEgkfRej68UBCW07zXlswU7Dn2o2+5JhhSU1dzWSEPPdAXvp3k72fULBFy
	 i1qFIE4QHvkqft53niexr+0+CuPxZS1r/heIuK6CIF84b7OccuxMLP3JvS7pb3LA0K9ld
	 DBzohehkxEFkoz/6cvmObeIXJvnuU1gJDFEM5E+7OsDN0Ahq4Rld60h3cHvyxShDkxzs4
	 fIMZG5HLfHMGW+DgimY4ZpS4TMbKag4CsIZnWWfVeGHAznXE4d21WltEs0Sptz7vuOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422966;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=V1+Pyif7jrCyRPEZb8qzUiMcrAqeDa9NdFSDn9hYK58=;
	b=jdAmrInqBSkLSMkUN8XRg6yF0BQWp9qoPpJGm7d264pwqCq7Yhc6rqi/avlVq+eEygvv
	 WS2HdCNOxJckBLymsZXfEV+nceS1ViwmuFq3a/rhtW44x+ATAf7gAxSjyWOsZ+w/A/y0S
	 7cTVBwASn1PB+0YWGMAs4Po9Z2cfzckiEfUT5S83mM4ZHAYhdy9TSidZMHG/UsiFTp3gT
	 1QznuTatjKADvO1zaTZck4V5hZOVHAdAMnWtdgsHCZNCDG6rxcqX6npD+9gDnOh9UaIX8
	 hmkShIPfh0bTkbrZ4FdZTXLJZgHJ7BvifIAcdteV0BY5BnG/a6qmu5Ei23Aco2eBPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=R+R2LebM;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=G6QYY9iP;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB6E606A32C
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 22:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB6E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=R+R2LebM;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=G6QYY9iP
DKIM2-Signature: i=1; m=1; t=1796422966; d=talkjune.com; mf=PGIxYXVqeHll
	eDJiaDRrdm0ya2ZjdWFxbDJtaDZ0NXRpM3o1ZGs3b3JzMmZ1amZ4MnU3dXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:DYB75yDeryppTbpjTuECb9eJD9yqeAv9+d3599OEEfrY59U7wwsy
	3OvYNuKhfqLzkOeOmZKkpTCyHMQ/ZVRIPzW60e4WVgsf++wfT3Mrd5oDZJIfX2v/+EMZpwsY
	3u7cnVWn5lJO5A7ioP7ZlokbSs7KPs1WT2uguh98GwnwnXVzp/i4h+trS0obsD0V2GgSyEq2
	eEKflIgZcFU9ui0YYnOXCC+HKtRdkOY+GNRC+bfVcawd5YiNP0WUMDKI7Makodb7ERGUGQfp
	XexLtde9na/0WIo3CSr7dXiVb7dh4Z17/Xj3CXUJBDp6iSp+AhS9zxJVGFBQp1MsRbXFswfL
	zQ==;
Message-Instance: m=1; h=sha256:n7SpoA6jLkoy6PLVIMM7Saf4NDqNYMDRpawiahQI
	JGI=:2P9CR/RZMv1ttP1mLhQcYSlB30QJK80TUN8H214Wcs0=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796422966; x=1797027766; bh=
	V1+Pyif7jrCyRPEZb8qzUiMcrAqeDa9NdFSDn9hYK58=; b=R+R2LebM3S0hAS7lK4HexdDOXDF
	jOqYSq/F3qO3aLLV0AjGVH83GGlySZbKSlKeSYlLqzjFPufdym0I2tPuENIjarIUwLVF6SXqt5G
	xFK3p0Z9qyKvKCKIoGGMEpZePStANdYCUYInjAg+fakidlZFCsJP54uVW6vvMVm92gl30ae7237
	VzIt/u/EdS9i/p/xZNzYZ919wePdd6Sv/lhi9WmMRN7VNi6Umip++HigDHRXzY8QxTqBTesOJpA
	DU33n9wxbgCZT+G1EATFmjtCAKWYbaPcHrRpxhs+lqFjQnjIQnpYjzWPnJkAMh/Q+kWapj2nedw
	aUpKlvV3tcJBkAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796422966; x=1797027766; bh=
	V1+Pyif7jrCyRPEZb8qzUiMcrAqeDa9NdFSDn9hYK58=; b=G6QYY9iP299EobHRv0omlIYSWPZ
	tj3zcvo7CmwQSfLc/l8HcjxIDeX+bFhisAmObawdBzvb+GfxZcW/rc2XzIhIoXV9OiVI7fJEPbP
	e15BzcBJnH46J3LOChSzsg6QwvPEMh0QrUXHzBqLVNzoYX5vCOE7aYG0TtZZqSr6ZQ7kfDb1CCg
	rFqyye1IQJVMI8Ubr8yAxweg0zZDQles2+Zcng/f33vtZLukxVh8+S6el447RF5Ktd7LH9R5+rq
	8+jmUvDUvNZrn+zBZQPGtzE4n/ajDk+8atuZEvi8jk5luFP+LeH6Cv0178dDqxZAqbHXZ8kFQSs
	p2gVlw7Hnyp8Myw==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <13C30uJftWBGcsLXeedCzRVIfMjV8yaRbGM4@talkjune.com>
Date: Fri, 04 Dec 2026 22:22:43 +0000
Subject: Re: [PATCH 0/3] hfs: fix writes to b-tree nodes larger than a page
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
 <e2914a3111777fbc7cabd6e4aa9ddb68f0418017.camel@dubeyko.com>
In-Reply-To: <e2914a3111777fbc7cabd6e4aa9ddb68f0418017.camel@dubeyko.com>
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

On Fri, 2026-12-04 at 19:32 +0000, Viacheslav Dubeyko wrote:
> Please, correct me if I wrong. Have you implemented support of node
> size bigger than 512 bytes in HFS?

No, patch 1 didn't add a new feature.  hfs_btree_open() has accepted
any power-of-two node size since 2.6.12, and the read and node creation
paths already loop over the pages of a node, so patch 1 only made the
four write helpers do the same.

[...]
> So, we should support only 512 bytes node size. This a difference
> between HFS and HFS+. HFS supports only 512 bytes b-tree nodes and
> nodes share memory page. For the case of HFS+, b-tree node cannot be
> smaller than 4K, if I remember correctly. I assume that we could have
> issue in HFS b-tree nodes management code. But node size should be 512
> bytes always for the case of HFS.

Agreed, thanks for the spec references.  I've sent a v2 that replaces
the series with one patch: hfs_btree_open() now rejects any node size
other than 512 bytes, for both the catalog and the extents tree.  That
also closes the out-of-bounds write on crafted images, since a 512-byte
node never crosses a page boundary:

https://lore.kernel.org/linux-fsdevel/cqBIXnOxXx3ey7plxkEtHUghzAOub4g70HWj@=
talkjune.com/

v2 drops the KUnit patch, since its cases were for nodes larger than a
page.  If you'd like KUnit tests for the write helpers on 512-byte
nodes, I can send them as a separate patch.

Thanks,
Mar

