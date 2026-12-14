Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254120;
	b=I5u9C8BSFzJm5rfnMLFPj7Yk6uc8E/EbK78L/GqWRsoSNEPStoONS0YXhV6j9hHTxFMr
	 0TsHc4PFCInQXcx7CJUR/RVarttL4fKaFU2ATS1O3p0IJR4OW81BqOrRd4BsHDD6FVowj
	 8wZIdUvsWuJd7StnvmOkEFEJGdjS79V5GjrGp4kRiG43tNjUOPj6t4Eu+l/oGfE4MXU40
	 3C501qHnwSk0RFjzB8litwf/Eq4q/PFENAedl6KukdfWZOq+EKAHtqeP0GAWkb3z+z6IK
	 EB3p/n7/djFESB8NuATtUYtXXgVSYx64aOjOtOiEqrInu8OyOCa1t0WMsa/z5gEa+iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254120;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4GcdQ4QMgypdZrl8BACZR5CUsnGtiHxqDS3Uo8+NdX4=;
	b=aIJhJIlJ0M6Ltrdzf1ob8oyXN3vMqwxjrh5lEm8OzYjxr91+xPvgwdKZSZ1DRj74DuDK
	 2ryy5/qKbvACywsLXww9UaTt7FIPUiYQO+jjM3vHh9u5e5sKxaaDzCfpuDR5V+7Hxdhye
	 cZ4kX4T4dCcedSg4gJuHqdTUZ64bo9Ng9hs8htwAShh43L873kkom44+yaeuVRrXg6EzT
	 Rm7k6X3QNQHywVm6ot6EuRa9iZOq1fwXEvLoUo7Izeq/ki9Dr1mMx4TygqO/sTC59nf9P
	 WqOLPVlMvPo6EJxyyvZMsh9/TMQujGfiTxenhiwnDnpLoJRPTu8QKmH7U5tGBAW9HMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmHqOi9m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C9B606A327;
	Mon, 14 Dec 2026 13:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmHqOi9m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00EEA1F00936;
	Mon, 14 Dec 2026 13:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254120;
	bh=4GcdQ4QMgypdZrl8BACZR5CUsnGtiHxqDS3Uo8+NdX4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NmHqOi9mvwsxqxlkloHl4RKjY5uXzZkcNSSHDdbQ69ExHgXzWpyHPFQt8x1gU5sz/
	 yq7aeusel0Csqr2f32ezpifpiXy/Jzh35Ufr7osrY5TVOmNuYr66PnTnHHX7EO+7CY
	 yDPUMs/nEVUOAVUBlnmKsB/lB9UGJ7UhWOeu3nrbdMOhteVU+UzqWrQSLVrwCcwAlH
	 0coghsUyW5ne/L1z5J5CeeK+yrtM2nMK0w3xaVkd3WFkiIMnyXjG2ngblQtEwo5GmD
	 pwcmqAtKb/HxFGjElBGCH/KZ65NvPwlSVZ5rQvUeyh5rkRid1IYE8TV3vcGljYXK/6
	 pWhJxykwH9DWA==
Date: Mon, 14 Dec 2026 14:15:14 +0100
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
Message-ID: <20261214-laufschuhe-enorm-titulieren-385bab9bcc6d@brauner>
References: <20261203035012.3171433-1-neilb@ownmail.net>
 <20261203035012.3171433-10-neilb@ownmail.net>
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
In-Reply-To: <20261203035012.3171433-10-neilb@ownmail.net>

[Adding Christoph and everyone who proposed a new FMODE_* bit this year.]

On Thu, Dec 03, 2026 at 02:43:11PM +1100, NeilBrown wrote:
> We also add FMODE_SERVE_FILE which is passed to ->atomic_open so these
> functions can handle when needed.  No ->atomic_open functions are
> changed to make use of it yet.

Please drop FMODE_SERVE_FILE from this series. I don't want to spend
another FMODE bit on a flag that nothing uses yet. We're really short of
them.

Just to make sure everyone understands we had three explicit FMODE_*
flag proposal this year already. I'm ignoring the proposals that just
were "we could use an fmode bit for this" because then it would be more:

* FMODE_RMAP_EXCLUDE
* FMODE_CAN_DMABUF_IO

and this one. It doesn't scale. There's exactly one free bit left.

And note that I had freed up 3 or 4. So we've already consumed 3 bits
since I did that work and it was quite grueling.

Once an ->atomic_open() instance needs it I'd rather try to pass it down
with the open than park it in f_mode for the lifetime of the file.
Nothing but ->atomic_open() is supposed to look at it after all.

-- 
