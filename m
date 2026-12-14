Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257345;
	b=ZyoLoU8aeyl/CaonX7X1dGe8ZNO9+eKWiBEXrXnsioJLlL4znmbKCNQPSL6pmKDirI2S
	 pHaHt+59PfShOtaZgGRBi6m2KDIQVyyuvP8j7Q3Y2O5d33bgntGl0okHpE1Ru2mJtT7nX
	 3/za7vvLXwW+QIhZr/EvqazCXn1GfoYXQz6na2Q74kvkptrsdSOldikiuDRmyHB1U0I1C
	 IxsTXTgNRf4OCNSJc1u/wJZkmWhuFz60yFzhOwyDanscZbGUF/JG8K+zc0lc6yXZws7Gd
	 3AcMxrDbsSywPDarSY9WRVlzwmMOuylJTYG7ruETH2h0rAuIRS4U0bbjjOCNwh6RtMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DCKeLOTDfa9GmFbLX6QXhxhQhB8W7e9GqvLhJwwAZ08=;
	b=5qvmjpIyq4n7p334FKD4oOx0GcEv6rMB3UeQw5Ztahlh/NGyulHuDCqXR3cLHHF9/Fg7
	 olXFI3pGpCg82O8o6HiB5ox2hn/BXqv5W2m/qggvTSjlYJUy0vnl24BWy2yw3Tvd1sdOc
	 mvm7ABwe8Ipvr3/ATOfwsYGsOa6U1/kwxhrExUuMtp3mTwOOFUWL4R2DtYjW4njTgcwzk
	 zSZLfW5po2e4PZoW77uEU7w9EgC0Va7VkZvPgz+4O8D6gvO8ErSmDuoWAma3yJeSlayNV
	 S/yiUnAKToso9BmVfp4a9r7kvY2pPaUwxmYocOBtD5759BYG6mjYoE5kVKpahJ8RtJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggiw52OX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC33606A31D;
	Mon, 14 Dec 2026 14:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggiw52OX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674F51F00936;
	Mon, 14 Dec 2026 14:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257345;
	bh=DCKeLOTDfa9GmFbLX6QXhxhQhB8W7e9GqvLhJwwAZ08=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ggiw52OXWNZqsLsullHUD2jEUtvX2v/FYul16Hbmpd2e0OSi2hRmnRGIRfA4tMFwA
	 zlbd2W4k63tX2pPIqs82J+1IeoSBW+S4KhQXtpH6HmOC/4ObJg4tYnRT6QFUNuvg6W
	 4j3aeuDzV1bEjVFLAnPZAT6uU8GO2iQ+E7q43wZi9kdujnkCJ/ad0ZtBtFcDcmGaEz
	 ODKEiCMn4bHes4IGfxeGI1epqSmoJgR0dJLZTGDGMUQRRxDCgx69hsrTXeII9GxSMe
	 k72HUNhSVfCTFGJ5Nc1qE/gYrThJjA/J0LcFNqY4mN+GLKuwpYeIjw+x5PuA7uaquz
	 PJwmRXyP4yvtw==
Date: Mon, 14 Dec 2026 15:08:59 +0100
From: Christian Brauner <brauner@kernel.org>
To: NeilBrown <neil@brown.name>, Chuck Lever <cel@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, Jori Koolstra <jkoolstra@xs4all.nl>, 
	Christoph Hellwig <hch@lst.de>, Mengmeng Zhao <mengmeng.zhao@linux.dev>, 
	Nitesh Shetty <nj.shetty@samsung.com>, Anuj Gupta <anuj1072538@gmail.com>, 
	Pavel Begunkov <asml.silence@gmail.com>, Yibin Liu <liuyibin@hygon.cn>
Cc: Trond Myklebust <trondmy@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>
Subject: Re: [PATCH v3 9/9] vfs: add MAY_SERVE_FILE and FMODE_SERVE_FILE
Message-ID: <20261214-ausbleiben-stangen-hasten-f7efa5abcab6@brauner>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-10-neilb@ownmail.net>
 <20261214-laufschuhe-enorm-titulieren-385bab9bcc6d@brauner>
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
Content-Disposition: inline
In-Reply-To: <20261214-laufschuhe-enorm-titulieren-385bab9bcc6d@brauner>

On Mon, Dec 14, 2026 at 02:15:14PM +0100, Christian Brauner wrote:
> and this one. It doesn't scale. There's exactly one free bit left.

Ok, three free bits. The point stands though.

-- 
