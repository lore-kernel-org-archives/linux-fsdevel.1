Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004741;
	b=GVCp8x3SRUjHt8SKCWzQpzOhnm6NSNmxJb79xYpUN0+4ST2GyO6zStPBAO6i+NIECwZi
	 /GddV7+HoFwztmRVCHqJANSEcKZUmipdctOiIv759aTjbO0b/dJgkjyfo/whcRSALMMO2
	 iaYCJ2UgeYOAQUqprxv68GB+KmF5onZaL/Qg2J0hcelMP3JJqnVsBFtYC8+Eo4VGob+Q8
	 Innn+gQ2pU4n/ATwHDYhl1uV70CTCxjkEA3fwCZJ4zOyatkgavqdmEOpYWR6/HTwHBrQh
	 rGY8tgZ9b+Lu1eGflqxqR+ytMfzdgGiSXT3hJqBTEBA0yb4LvddyPUIpmqaNV9v56TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004741;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=MOmzXQKLui5Kx512ux69L2mPf3xiv5s5r/7PGCNUPOk=;
	b=dbNhRXHD+R3aXDvghABgwMo7ZOztawRuPApGJxQg/oaL6GJcdywpE8nykUxa89dGRlte
	 cBe7y4NBf0/z0aMF2f0HBstcQv5BSG6B015kbhuq8rbzcGvHaHFtHBDfrjmTw/MSew+86
	 OLP5zDdz/nyCtde221AiOfXbZ/07Xz0cgpPeuwOnATrMYo1VqaAKVqVyfzk9nmS87ztd1
	 wv3Wif8yOtDsie43jaJerg3JH9MXoH7a3avc2dhUKi30MeBPJ6roMVdUCLg6aje0qASZC
	 LOHuynVzdj/IY82cJZIg9jQBe0S2OnASgD0oMu4q0pRX00iM41G0170rwgm4ue+r7FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NbEArPyR;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59121606A31A;
	Fri, 11 Dec 2026 15:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59121606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NbEArPyR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=MOmzXQKLui5Kx512ux69L2mPf3xiv5s5r/7PGCNUPOk=; b=NbEArPyR2Urww8Uif4+wUEa9UN
	g/IxyxP/RM+xVUkYOPTG0/tBPxO3MwNR5+NaozjeGq8lTop9DxGHXcO1W0Zocw5q0vEWSk1yXQgK0
	3EcWnOTcI26Pq78jX/5aV8fdikHXPZWTRxRuCMmcrXV/5jiXETFpUpVN4nAiEF1lCZhZ0QtfuhFp9
	vev4CA3s+XEQDWqffymVqHlxDXf0QDVNw11zD4wXSEXlapBkGruu17b4DTkZzoLX9QlVyTHP3QQxY
	aH5SLA0cBWLrdDGff2J4yTCtBwXHtRr6XDKWixSLneyxRQBitbjaqTB2IKz22pGV/FfpzlICfDCcc
	C24ea9jg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc31Q-00000001F4E-2GMt;
	Fri, 11 Dec 2026 15:59:00 +0000
Date: Fri, 11 Dec 2026 07:59:00 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Bhaskar Chowdhury <unixbhaskar@gmail.com>
Cc: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] fs: Kconfig : help sections added for various
 variable
Message-ID: <axwdxLbUI_ggkXiX@infradead.org>
References: <cover.1796648184.git.unixbhaskar@gmail.com>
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
In-Reply-To: <cover.1796648184.git.unixbhaskar@gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Mon, Dec 07, 2026 at 06:26:29PM +0530, Bhaskar Chowdhury wrote:
> This is an actual human being with flesh and blood. Mistakes are all mine.
> 
> Anyway, saw that Kconfig missing the help sections of these variables,hence added.

This is pointless.

None of these is user visible, so help text can't be shown.

