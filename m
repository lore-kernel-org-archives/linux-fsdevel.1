Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604171;
	b=T8KzqJINL0/tdLa5Tkzpc5lA1ElMkLEZy2HQBqKCtRvwYR8bXFoJgC0xlwNCrmjRgwMR
	 BpHS3C6FLzBcaTldW1K0SAD4JLn676NwEVP+fQsHVry8UC7WIKRHPDPcC/U+8M6yPK3Zx
	 8QUzVcJCol5Ntsb1daRjlfT56zrwbuSgAmeRYg4aCf7JZkLQ8XwHODp4OSwF9z7DFwBer
	 WsgyFZZOoCfrIsU2KFoDwvRVHRiRZY0NFIAy2S+epoRkwfDXJNxzmREpcX6NzBSKFPBIE
	 vJ7hA4BFRXmr6CV73VuERbmM3mP6ZyxlLm1xdo9eCzqteVhwEBsLJn9vvsf5HxVCEOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604171;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/05B+7ZPWNCdGfg0DlkhHMHhk+nIo1rL78Ta/uPr9R4=;
	b=3auFHIjd6bK/71i3jC1KMryuK/RNsSg7ugoQV5wbZEW84eKiINeMLizj+WziChyH6A4g
	 koEKrfKscy1zhex+YMecuXNIa3Z2uW4h7QtHwIq3kkpPIFd1A08zmCaJeDLQu/DAxXwdw
	 Wunj+FM6hmppimJCAGK6eKV1pT52BGnoR0aSRofZoSSbYDOjzdiGphdMcgs/BwRNM3tRp
	 Mii9pI841cs5CjyH5RuCSCy/0aiVkD1wXyVUJ+827Opt6xVOqyX80EFwIBU3txs0CHVFc
	 Qj948JJrqWBpIvppRQzsMKcgNToUd1sklpWFA8Gr/95LOdl9B7iynxerZ28at+Q1GeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=OziPsB7p;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oWDhaQp+;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA52C606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 14:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA52C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=OziPsB7p;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oWDhaQp+
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 532E21300752
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 09:29:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 09:29:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797604168; x=1797607768; bh=/05B+7ZPWN
	CdGfg0DlkhHMHhk+nIo1rL78Ta/uPr9R4=; b=OziPsB7p43bG/bk4gf1+ISgMSG
	rgm3V2u7xo8x6ealAJT4KSiDJYeh8+FeoSAnTlFlW5iNqS1TT4yK01BY0NpR9tgp
	4/63UH5sS+wCbvSXRhaZr1Fb+OvM03Cq5Kl+wYAV5qwLY+L+JeRR+c9fomCgjBcd
	OJtIm5WS1CEHxNjs7vGDKpwg1lJTeXhZsMBgysqftOxccxGrl3C/8r1nC3iERNB9
	FBd+qXjBtomLbMeY0tql26nYRNUrh9SBy5AoRW+n/+iEit9Hv6ogE/KHei8IpNJJ
	1CtwUuvsjwYwC9J+mMJg04r62fV/xJgun3Bwc3YS1WXA7+faG22UJRnVsHzQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797604168; x=1797607768; bh=/05B+7ZPWNCdGfg0DlkhHMHhk+nIo1rL78T
	a/uPr9R4=; b=oWDhaQp+vAs5QFawujF/3DH/tdPO1MBoz11w95/AXE3KKIhlm1f
	NuCIa/mwnLCwT/oxBKOgpykPwVXHVd2B4mAn2lU3p7Swv5oo9Ku+VBWs5kS+X3ny
	6LDTvzRH6179u5AKx8KXNL3qm3j6vYiZO40JkgvCaxSj5iLTdXTaNzjvbjRDz+N3
	DxmgT+b59fVe+z+AgwQqs7Q8xFwnl/hvlmruTEv8IWlfJkoI+9ZWWKdCps10lTf3
	ZOF4Dh3B1qiIKV6ezra7v5AsC4RSBEb/4HDVy0BzJGEj9l4Fo3eWGYjHOdBCiLnO
	wythsuMqizLQFlNfX86eLoGIOvd5lEEbjIQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797604168; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:WIKFS7urv3q+dhttQDlvk72BkBCfcgZly+d4fpck0teKlNl
	pdZzDCSXilpUl2vIGXhyyJzGw4LHpzROECC9MIwqlGWZK4ChS27sh8vwGZuWusQe
	LkXh9nRC3Briv9p2zEbGW4Lt4+a/uB6HRzjWYXL6Pmi5sYcyZwxUIr3N4D3tEf4h
	qf6+J1qMyEyLC3rSpsiq7pe0Nb49vdKhh3nniKnNJiXray4YYlwR/10UbAv10led
	3/gaedLKX1UMmNu2FO2QR21DdgDYAv8L5KHQFxEAOW+U70ezskvmljbyAhIoVh0A
	lWjm6XdAQ72erzTvl1O2mm/7YXHqFxUJLt3d9jg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:r3yTpo4ZBy9/TKdIf30BCPaUpw7RK/jBJSJQ8DV2Erk=:/05B+7ZPWNCdGfg0DlkhHMHhk+nIo1rL78Ta/uPr9R4=;
X-ME-Sender: <xms:RkMla-HdSbbrp2B5D3LVeg188jHpyXNrDLVvKEAiogSTLqiBeXA7sw>
    <xme:RkMlazCS_UFaxN1HUzWjS3lRfP6zU8Qb9tH-zeWwY-YIOJWrxiP5lwieStKZi_xbg
    FRi8l3jmdUSeBcTAx2xg808anEhCVWKvpcusysh3JPe99Zw-HgOg-fr>
X-ME-Received: <xmr:RkMlawysBRYUlwKxXvkR29tPUOyqQq7-kiH73KTPsUDN5tm-cjhil_7bZLQhzpEmYtNtV7tW>
X-ME-Proxy-Cause: dmFkZTERq1765x4Rvqz0SFznIPOtBVwl4z8hrL0PG39PnPRsQs1Rh1Qa1q3luWnxGlcg0Q
    XEMFP6cykhGubk1GSkeCNd8cYr+CBK1iWcsokuhth22uT3xv69B0/NMD8BlQmVZQcuc2Ky
    3UTF1/oGNuprlTza4nuiAqG+pUwq0VoXrcWHCjfFZO1l+p+ZHlTIF8Gv88IAjLCZY4XtyT
    dIE/g/IBklkSaY8DI7dCkSA8uXnB15ifvylZJa6tp/7FaEUVOc9OC9J3r3YywP0ioE6YAX
    AGOhGYlUYCIXQH70iE859LopWnKivvZI4oiPYkTJPCdIR5uW3UF8zEvI4vvEnSj6AjA8io
    R90lyarzvOFEPwu6AuSBUuh3A65Z6KUt9POe2W4DYxtbGaMZPOXKWHfwRSgjdHAfOBFOQE
    gXLDwicBSFUGnbUpxVDla6A7Lz/9PFS8uQcK0T0qmxckvvq1nnngbaANDImeXbyR6jlz1M
    TFjYqQVuTm81er7o1l51zOgqpkM8Vgr0uEbge2Ii8dQTcY3UvL5WETf8niEKyts/wcr0T2
    UcKj3EisphFt9h0xWr5zYj1IgHXF/07fx1mHaKFY/3zGSb+cfMuBj69woGot9zfeYa85xh
    eD04gaXYU+WG/bc2V4Bw1r6Ol5GIjbjEgMsvlo+BYOgRY+cDbOO+CSW2We1A
X-ME-Proxy: <xmx:RkMla5dQjawzdWcOoxSUoto4OY2kYjwjIv3-ydqOQLu2pVckbRWNWg>
    <xmx:RkMla1uCMcvVISh8Eao6M-u7HPMrFuQVMVs6shQkPHlfkCV_FWo-_g>
    <xmx:RkMla-CBNLMN3ljbSAtTayoU28qA-9GtoZ1PjBddORwPhPjRUDk_YA>
    <xmx:RkMla9EfBldq5loQ2CT46K2Fk7dOzq1a7cbzXWh2DEDrZhgQfKc6aw>
    <xmx:SEMlaz-ZmhgyBDSfVQBJoyrBzUbPaLdxO-A47SnS9_oTEuK1bVQDr_Lg>
Feedback-ID: i236e4a9b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 09:29:25 -0500 (EST)
Date: Fri, 18 Dec 2026 09:29:25 -0500
From: Josef Bacik <josef@bacik.io>
To: Christoph Hellwig <hch@infradead.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>, 
	Amir Goldstein <amir73il@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 4/9] fs: add sync_fs_and_bdev()
Message-ID: <1797587813.06cf7a727f504fec@bacik.io>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-4-38df60ef4bec@bacik.io>
 <ayTpkLeUIG_TBoZb@infradead.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayTpkLeUIG_TBoZb@infradead.org>

On Fri, Dec 18, 2026 at 12:06:40AM -0800, Christoph Hellwig wrote:
> I know it's a lot more work, but this would be so much cleaner if we'd
> push the sync_blockdev into ->sync_fs..

Agreed, I'll spin up a series for that.

> While we're at it, shouldn't this also get a write count to the
> sb vs just doing the racy readonly check if we'd want to get it
> 100% right?

The caller holds s_umount, so this can't race with a remount, only with
an error, which seems fine? Or do you mean something else? Thanks,

Josef
