Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957754;
	b=j0qOwocSvCgBAwqYzi9gpM9yNi9nLaQygIGKmT3NzvSLOU/A2X24T25B0zgsBzlTr63S
	 m1JKebQG8WlT58rMjhMoBLEPkQLRCVpAewB01Tzl/ZrCfKraum5tU47TrEVqV5uxQhh1F
	 WGizZ0ESMjzxq2xRAqNIZ4+S2g+vgxWi72PlD9RQBm1r6dGzged8i4bkJjDBdbKDGP53/
	 FYlKtfi8ddPLSX4n0L1HF9KYijm9b2JGqdc55Zfx9Is+FWDTx9394bGnVfdiigPUGwy7Z
	 aIYwiQLTkWxZeQm5C2MfaxdloPz63Atr10mwKclE+P5TtodGX1Floy65WpdQ//QJ/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957754;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rclZvzN6+fdKovnjjI7Bcj6NptwuZCfmpa33K7XN0eA=;
	b=yXGy1NzROo4wxxRu4nB6o3RpQajrcRicKHB7wW/NVH6TIpEXzJDqPRn5gr3nmsZP/odr
	 5xyhOt+s/EklFeEOOg+hoHcelFe8BC+kTC7ciobcT5H1B4cgUW3B7+I5+5+7iSmfG8Ca8
	 GgeG4nZmuSXrmMaQqTlIC8medlNG/dcw6Zr3UHHuS2IxhORTxe0c4gv/aOWTqQnE434+q
	 OYWEh7bvExUaDj1cG+19ucoXDQYtRWXq50IwYUl3gXCdbS4ifcmma9fzoXYHfEFSxwTRr
	 mr4/u2RV5ssbwSmLC2HEmg7j5coLbEQck9/7BRyAjJuGwEzGSc4jiEZ+56OGxYE7y5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Nc6jP5s2;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74273606A31A;
	Tue, 22 Dec 2026 16:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74273606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Nc6jP5s2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797957740; x=1798216940;
	bh=rclZvzN6+fdKovnjjI7Bcj6NptwuZCfmpa33K7XN0eA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Nc6jP5s2odiqeplQBhOdVPnFf6E+A6VpcWw17FvseZDBaL+n2GZpsg+D1ITi2Ina/
	 nBoWlXOSKLVw2AJx6/hu25+sH1QsdtHa/ls2XdD3/fKKk6qYDflOE+aGn1ZxGVImgp
	 eN2fRBDNesKr6iWcBjebFATgtJDwKgQWmdM8usSHUXDOxpakZjIE/FyFQirARkSKqX
	 BdqrT2nXEgORlatGjqG6BN4kBe3lcTya7I4sEciovXLoH18iQxHRFnNm471DUD/Uin
	 Uzf1UMBZXqLyPdY+atHnoUq5IaSVuYMQG1Nz2Cr9vQHj3dfGMomO3NchuwI/L/AMwU
	 cCmp9IDWWv80w==
Date: Tue, 22 Dec 2026 16:42:08 +0000
To: Christoph Hellwig <hch@lst.de>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, Christian Brauner <brauner@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v13 02/22] iomap: add a helper to mark a range of a folio dirty
Message-ID: <179795771568.3184828.10878426103791585631.b4-reply@b4>
In-Reply-To: <20261222070553.GC7845@lst.de>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me> <20261222-b4-ntfs-delalloc-fixes-v13-2-6c1c5ef47a43@proton.me> <20261222070553.GC7845@lst.de>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: a34d04d6ff02b04c1258aba4e639462fda22c81a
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

On Tue, Dec 22, 2026 at 08:05:53AM +0100, Christoph Hellwig wrote:
> Sashiko had a comment about PG_reclaim.  This is not my area, but if
> you disagree with it, please get that disagreement confirmed by the
> MM reclaim folks.

I agree with it. v14 will clear the flag in iomap_dirty_folio_range(),
as folio_mark_dirty() does:

=09if (folio_test_reclaim(folio))
=09=09folio_clear_reclaim(folio);

__iomap_write_end() also calls filemap_dirty_folio() directly and leaves
the flag set, so from reading the code, every buffered write through
iomap has the same problem. I can send a separate patch for that if you
want it.

Thanks,
Ernest

