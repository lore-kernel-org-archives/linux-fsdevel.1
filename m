Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795955834;
	b=BMQffKxahwZbM1i/H4MahMcGRov6eJG7GGuCS7ZaVvabEpg7nNWnUW42KvwBvH2zcGd0
	 4Jz5KeHnMUp+TMLA35+/xjqXCbVz0IDAtEGkoRn3hA+cebqipIqHEiNRAstuC7Qq7VoiW
	 Nk/KA7RxSCz6TFIWuPg7D4vufVdn2up1Am7XCxyX8I7Jj+r9tW1cJ14zXlCfqTyMySSc4
	 E9TgFxf6GaMwX4h4LS8PPMCDVRyAzCCuUy4szjXAAOkdqNMgV0Fr1rATPSAm64lCUBmeJ
	 JnfwDKv0AwtJAzMvoecDvP+1zJxCIdW7yqNRapDKvwDw0zzL8DVrUx+FR4jEf2btPpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955834;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0JMZjmiI0GHJa9KdE/cauKyXjRNpGUpnNzqW4f2d5Vw=;
	b=UjxAKwOZv2zUYpy3PO9wEPG2qwMDKQSbIKzZjCramAfC1yswV73s2f3QSLuDvtkxD0hU
	 5iBfCKR89lRZALDjeTwUmOSCgTtBAxMBhpGNj+yLPcFC0ioikyG/9Sv2lvHge02Zh5wUT
	 30TNk2fFoPAo/9q/zgTOz72vwofoDDSpZ8Q6034SOmL4WKwaPavgUJLzYL/nibcuU3woU
	 noc3aV+5K9LX1lFCqxyPEeeIdTpEZrGhuDfK6O/e0JZ2my+QvddHUbtgXaralFY/guT1T
	 9CejwHI8ccJM7kZqK0iNWp2DxECEHWPQHUm0sxU2MEMUsNbpqDt+XlOHY/SyOydqJHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=KTyLTQym;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD76C606A323;
	Sun, 29 Nov 2026 12:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD76C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=KTyLTQym
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1795955831; x=1796215031;
	bh=0JMZjmiI0GHJa9KdE/cauKyXjRNpGUpnNzqW4f2d5Vw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KTyLTQympTZp6DFhLwCfK8j8SbDeQvgxh3HHcZwtge0c0vUnoQKZLMrW396I7GTYj
	 EFfV1gRRXUBpQPF8BgBbgXwBK63iR60xaTy5QwDS2ChXwoOzOMWYYL6kKfAN1QS/F2
	 QTuWhN0nIL55xmLU3Cs97Aie76vHQR6di1EkIeaHVptMnmm0dW4HFzKAFk778bilwv
	 TbQHfq/LZBuO5gT5Vy5gEOi1DBCcG00gcNW0s8f+t8T+MEi9RD1nctCnAda9PcROOJ
	 L/Y6UCOUTU5/87FefxAAj8QWTUDumxlLu++DU0ddq+IF+FppHR0fj47Dx1cGZjHTGY
	 LnMA3+RYt83Lg==
Date: Sun, 29 Nov 2026 12:37:08 +0000
To: Greg KH <gregkh@linuxfoundation.org>
From: macchacat <macchacat@pm.me>
Cc: Breno Leitao <leitao@debian.org>, Andreas Hindborg <a.hindborg@kernel.org>, Slawomir Stepien <sst@poczta.fm>, William Chuang <founder@logarcheon.com>, Roy <rongh7426@gmail.com>, linux-fsdevel@vger.kernel.org, linux-usb@vger.kernel.org, target-devel@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+8c0a48f6c8357c9da819@syzkaller.appspotmail.com
Subject: Re: [PATCH RFC] configfs: don't lock the root inode in configfs_depend_item_unlocked()
Message-ID: <hW_ouB9RogGWjptVaxfsq3cOt0vOZYT7ouMGlDqunwNwwDMz2emSb4QrrwCIdjLJ05YsT28yFXlvF5jIcvq7XBL2Yvat91g4_JiTVI8C-Co=@pm.me>
In-Reply-To: <2026112936-mocha-alienate-6cb2@gregkh>
References: <20261129-configfs-depend-root-lock-v1-1-92d4b678e372@pm.me> <2026112936-mocha-alienate-6cb2@gregkh>
Feedback-ID: 234364414:user:proton
X-Pm-Message-ID: f46e2e9e4dc695f896d8b73cdd766a56a06770ca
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

On Sun, Nov 29, 2026 at 9:15 PM Greg KH <gregkh@linuxfoundation.org> wrote:
> On Sun, Nov 29, 2026 at 10:02:18AM +0900, MacchaCat via B4 Relay wrote:
> > From: MacchaCat <macchacat@pm.me>
> [ ... ]
> > Signed-off-by: MacchaCat <macchacat@pm.me>
>
> Real name please.

Sorry about that. My name is Haruka Amakawa; I'll use it for the author
and Signed-off-by in v2.
