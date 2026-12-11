Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994571;
	b=WixeNR6bDFKTC4R/ACklXQRasprnr9FmE8w9MNpebDYUv7TGaq+QUPiqndWysVodreXX
	 mBIHTx/AzUYIe5YQc/hz51z+2nvUy7idzRxiFFuJKgdkqnXyGlu9jIU7ylkX9NlEHnU31
	 OUy7OsuqNZb82Ot5b1OTJLVmW3J+0jq/gUcAjL4l2eUZuwMQ5Dz5yOPNb6sg4CDs3cmLL
	 8+bat5RwnTyeHJS0lkePNAkapEqawU/yH3W4mWeIqwCl5Gejp+hNJAcJoz7R/Wn0DT4Br
	 8nqVD3Pkk9xfrSdF7HZIlJLx9U5XsRzhLsRufoypQu6mmXZIuBDXQibNFKVCSXr5jfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994571;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=yaBzYg1BdAXrtxHKvP0Eio9e282/5pQdzeDvhza5dQY=;
	b=3rkNm0mLGg6Y8st0MH2GJBKNLKIyw/SCNdyLOnvIvVgkFkZihyTohUC/pRiCue6n8oyI
	 64kzDsPp7zUFSXNm8sJ3BS7wLqtanRcnRHcFCcBtKySWbqqIae9ICfe7/rHqC4jfjEyYw
	 OQMZoo5nr1AfmpiVYXD6yWo+00sMb5y3SamQbNfEHwp7G9Tm7LcW2kIEwOULfjhY1ok5u
	 HbtoeUcWjsohCL5O/MlwojW3Og/bbgXG+sBpfWzi91OjpBmSXNjDX+/RlgGr03/o+/EDH
	 /lUKdI/uvNsa8YFiC13qmcoiYlPU17IRDqPa0Bz65nSpfUyaphT7NWM+rkJZ935WF9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzkBwPF6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FE2606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 13:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzkBwPF6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592361F0093B;
	Fri, 11 Dec 2026 13:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994571;
	bh=yaBzYg1BdAXrtxHKvP0Eio9e282/5pQdzeDvhza5dQY=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=FzkBwPF6puKnKQoSVviEDxe9g8a6d0Sn2JwwQBcHrAhOJbo/NqJsvCoww9DC1wLlj
	 2DVPnmeItCWSmVHH9UVWXtTJ50rD4XnjkhXOn4Se16y4Lyu5h8asgm6gPA4BVmlNBC
	 Ueie07z+kYOBwMqWTxEnuz/UFdssoh/GEwIbmpixm6GZ3UP/OqOrOvtZLGgvfB6ZQ6
	 jt45VHQpbORy3AQEHl3bFuOKmFnGcGmJ2D/b5r6eHsLO0F+pqd04fxjGHhcnmGXrvE
	 2IskF5IhC/GO4l0n3MKuT10fGvMul1Ky0UvslqmqcIchJUnwczNim2aQf5LtkiDA3/
	 zEpQvlzg+VlYw==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>
In-Reply-To: <20261208072212.370891-1-dlemoal@kernel.org>
References: <20261208072212.370891-1-dlemoal@kernel.org>
Subject: Re: [PATCH] fs: change wakeup_flusher_threads_bdi() to a static
 function
Message-Id: <20261211-herzmuskel-wachleute-geldnot-2338b6cd6394@brauner>
Date: Fri, 11 Dec 2026 14:09:28 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Tue, 08 Dec 2026 16:22:12 +0900, Damien Le Moal wrote:
> wakeup_flusher_threads_bdi() is called only from fs/fs-writeback.c where
> this function is defined. So there is no need to declare it in
> include/linux/writeback.h. Change this function to be static.
> No functional changes.

Applied to the vfs-7.5.writeback branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.writeback branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.writeback

[1/1] fs: change wakeup_flusher_threads_bdi() to a static function
      https://git.kernel.org/vfs/vfs/c/611f5f2bdc22

