Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454439;
	b=tIYOJCUWNedfCGHzC3IqEaOHzJNSkToOEi34QNMU104x/SQZAv/DzY33QFWlM149H3U0
	 +7eEnYZvhvfA/5XVHUt916R+huVnrz69ITqEuj2AmTQr7rocTHCsirq1EsonM4NL1KQ+3
	 3Z7RtVzxWsM0gqRwZceuWkM+0yW7o/sHLgRD/Ky8VfXZJUXayHSyIo3ag4Ut/3XpNNSQR
	 Ex/tx/WA9BV2eNLeyqxoO1GvniougmvjzOm0Xj7f2CQSkjkwfHp4iENF8Qcb296MoGNuC
	 eIecJuIzJI2aQIDr1bOXNfHl5QPuaizE7eXXBss1eOMvNg3cCvjVYqqbizJ9Segsing==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454439;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=rjwI3R7GnGueesgcnREmYrHe5vBdMCerISnpkrWcsSs=;
	b=PeKa8HFZ1H6D08avmc9nwKYd3fdYx07atQy9uduE50NJspD55CE5ButBtdmfLxQK8c/i
	 xQi0mOi18V5gZzONL6McitAQ0Yn17OSR3lMI73vy0RvQFG6BCGqnH1aYC7ilHjf0ALH55
	 I+wkrefhMwnW/UR4dPGLvNoZtPhtcau5vv8dgCwO00VxgSGJkUNr/NFsmnQIKBKJCAd9f
	 CwIiNXkOk3NLRvFytJ4QaB3TArkaPKb1ODLIhJFPdi4aoinGK2+sUoSJqhb9bJ5I3RTDf
	 D3dpR/nMT1v2XiR7wglCbXBLAiDxelGhpwb7jSoCJlBGo4ITvqn/i0SpjBhdDcJaV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KrA9pkC/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128F0606A686
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 20:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrA9pkC/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A15C11F00936;
	Wed, 16 Dec 2026 20:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454438;
	bh=rjwI3R7GnGueesgcnREmYrHe5vBdMCerISnpkrWcsSs=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=KrA9pkC/znm/Hxsn/VC2KJ7XTWbjL8YMZNhSqQl7SbVS/9TBgb1FFDThzsgZEHX8l
	 FiULCbC67d0SetTmbS7Nfl7yL2LMMrELzyVcPvbFfI9fL+SN4g/EbrC/nSw2oy9o9M
	 +8fqYVjBchbBCmq00TqsFBtRBbAPMFSZR6R3/5vRYBr/EutfAeOP1fSKXfeQjUc6ge
	 UHLiRfLhkVWpdtKpF+A4ofl+13nq0G3z6lk8PGeLCs49/2Aav9OVpZrY8nfR9m5n/i
	 lA2R2vYjT/0gDby6OYRsXVtfLzRupCmETFtCM/cEdSEbstqkuNY/2dNfVatmmF3uwP
	 kNbny96LuXicQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 0A553780043;
	Wed, 16 Dec 2026 15:53:58 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:53:58 -0500
X-ME-Sender: <xms:Zfoia3jYgH3G_EI4e5PboQ-UILs-0YJEd8jJdJtkpJOimBFfLhDTAg>
    <xme:Zfoia-3OhqzKvRR9OrmZzqgCM9krpHE8FF9uXtp52lYb82khbwx5DggdnYdj_lAOz
    LXcG52dVsv0bKicc_GBxw_W4yI-pccrCKjuyNPHuDh4ABjf3b9Mp8I>
X-ME-Proxy-Cause: dmFkZTGUkLFnUfvBz42RaUZCLhC9yHSPxZRkTxNh8qwQkhOV3eKJx4owe3pL3GyFplwQjV
    TYkxyMEW61jwqroBjDRFCcnhoH2EDhsxmekKnQjleT9w47fcfMn6ZQsvITJhYTcGd9hWIh
    VH4r/ebpWfsMfhuoDZjNDkshNAftY0PAiKWarSx7Wlo30pj7ay2lf0MOiapbs881capcXP
    4XIsJqXCQSNH9Ou7X9m1pdoBA0wIfRPwiOALOwxDZRMO0wN63DTmZsIM1vSvihUGHf1OB1
    D5c6ezC3U5gCF3ihP+JKNZY5Ao6kl7LZIsVA9Ha1KtfbYNLRkEJWsUkNZvZDZX6mVl/IpX
    PqthlZHqnUpH6K7FCBMSLzIMVJhb3y/TxzfXVDoZGMTfSLcVVozsQ4jA+fTDRrnYbGeIDB
    qMAyV2AHlt9GZcLXsPTJCuIEB1KFYyubqonJmMvnvDkOQeGXV/GZGKCQyyyh8dxYf7iGXz
    /FY2PSQQiLxdKKlUyPwNEn/SAX9SkkHY/0gMiJ0SBwJsWBTSnjX/t2KKU2Y5Lns210iQot
    Ci3jnF1tvMUaCvAm4Ke4Pivl1qcNIXkr2OqOGS+/dQ4BumgwzpVGcRqKQPQqUt0p2XinBn
    klWWzuU5HsFL5VJm1ipVOLVKCRX56hjZBpVEPhwTCCBh5pim9v1PkavrW/JQ
X-ME-Proxy: <xmx:Zfoia32DJvp_KQGzJTkJlBlzuITiYeG52PMBtkdk55dM6XslF7AsQg>
    <xmx:Zfoia3ics2vk5PcOoRSZDUDGSFlTGPkK6WR8ukd5RonUO5BxheKsjw>
    <xmx:ZfoiazSnY63ZhjcRLk-SIBwgSbmdnekWaXOChklmGiYN_C4xJNdBqw>
    <xmx:Zfoia57d9bF-GPW3WsGT7mgpbLGBXewqsIs2PFUodxGOg4kS-kpszw>
    <xmx:Zvoia7wnRXnlnqKgk7otsLDH9AnkCw_ALKf9soFb1UTbsvs_OJgvcWSM>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id CBC79F6008F; Wed, 16 Dec 2026 15:53:57 -0500 (EST)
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
X-ThreadId: AnGefZkeHgAJ
Date: Wed, 16 Dec 2026 15:53:37 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Carlos Maiolino" <cem@kernel.org>, linux-xfs@vger.kernel.org,
 "Darrick J. Wong" <djwong@kernel.org>, "Dave Chinner" <david@fromorbit.com>,
 linux-fsdevel@vger.kernel.org, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Mike Rapoport" <rppt@kernel.org>, "John Hubbard" <jhubbard@nvidia.com>,
 "David Hildenbrand" <david@kernel.org>, "Peter Xu" <peterx@redhat.com>,
 linux-mm@kvack.org, "Matthew Wilcox" <willy@infradead.org>,
 "Christian Brauner" <brauner@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Ming Lei" <tom.leiming@gmail.com>, "Damien Le Moal" <dlemoal@kernel.org>,
 linux-block@vger.kernel.org, "Andrew Morton" <akpm@linux-foundation.org>
Message-Id: <1797447114.10.2.0@kernel.org>
In-Reply-To: <20261211065803.GA27134@lst.de>
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 1:58 AM, Christoph Hellwig wrote:
> The XFS overloading of -EAGAIN is a bad enough and we need to fix it,
> but gup randomly returning -EGAIN and propagating it up looks like
> a real problem.  A killed task should not cause -EAGAIN and this probably
> create problems for tons of callers.
>
> Can we please revisit that design decision in the core gup code?

This got spread over a few threads (apologies). Here's where it all stands
now:

1) GUP returns -EINTR instead of -EAGAIN to a killed task.  v2 uses
   John's diff:
   https://lore.kernel.org/all/20261216185153.1391-1-mason@kernel.org/

2) iomap doesn't report that -EINTR to fserror.  Christian has already
   applied this one:
   https://lore.kernel.org/all/20261214091555.2643-1-mason@kernel.org/

3) loop, zloop and ublk stop returning BLK_STS_AGAIN.  Christoph wasn't
   sure about a check in the blk-mq fast path, so v2 fixes the drivers:
   https://lore.kernel.org/all/20261216185153.1409-1-mason@kernel.org/

4) XFS stops overloading -EAGAIN, with one patch for aligned writes and
   one for unaligned:
   https://lore.kernel.org/all/20261216185153.1450-1-mason@kernel.org/

On Monday I said that the -rc6 regression from my 3779fe1637ab didn't
need an XFS change, but that relied on the blk-mq check.  Patch 1 of the
XFS v2 now fixes aligned writes.

-chris
