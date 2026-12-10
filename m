Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947182;
	b=hM4YmtsaAMz8Dl5+2+7uwnk8XAxDkzewviL74qjLGBg2mSnp2i8DOoHrLFQLwaYCGlXr
	 Nw4y/rfikyFoujJbTTZ9WuGKGDC2jJtyCzm0cJhI8ZfJR2c4+xgo7wdrkUpJaVDISReKp
	 EJwubf1uV8N+3vd3U5/zbvMtKx/roUU1xP6888RH93IfJOnxJJP3KCNlrVAPzcT0HbZxb
	 qpY/y+GsC/8fKgRdljECRKia3vl07pMzJvpPb3LS9ATd9jCbR85EIb2d42+3NUYAY5gE1
	 phqviAN9nbRkaWM346bZgedW7zEmesAPpp0qRw53FO1LW/twUDcLCB3ARXT7pGmr08A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947182;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=3MuhpAnbkGQGK1EWdwtk0GnHNtB0iNeOzl3YDNc+zeQ=;
	b=Pve7LguDY5XNPlJdx0YKAq2JWo3qpHAgJvC6w9klZ4kfowtWEF5cdNU6tgwJRmKWthYW
	 wJV4kSe54l+w847LQxzkZZrt6jtIwR299GHQFX0XCB/Ai33Ez5OFIhz2ZOKhJdc+7UMxq
	 ph5BDYPHmG2NNyzA4zfthq9E694a3mjjmWTs8MDBF3q973kxudcDFXw/J+1jWrkap6dvm
	 wen5H+92/YuhxsBeGLz1NwsQACU40Wz2tTCDbSNJ3SZIb30P4ANigBFpS7YBJljguzmVn
	 gilkdJwwpVcWZm1E1TmjVknSpdawtBys+wiet+LMPpfyjvYfgCOQRKV4SQuQ/0XTlkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9CWHxO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4805606A31A;
	Thu, 10 Dec 2026 23:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9CWHxO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B8821F00936;
	Thu, 10 Dec 2026 23:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947182;
	bh=3MuhpAnbkGQGK1EWdwtk0GnHNtB0iNeOzl3YDNc+zeQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=j9CWHxO8FeZlE3QSeaMQESi6aizW+R/5APpo/MYibWSaBSZcnG+XDdox6a3h2axl1
	 EbGoRMHkUfRvJznICW46yO/phCCX3vlaYgpaVlIFdRxaqlB8mQYQfzOAytP7bCgKdh
	 wW4+wu9VtA02h30sBuqAYRsRf6cHUHFMPYrQBjaMfHhy0YINq2CWnVzAp0Snf+/yxZ
	 tFSQy1QlzDW8PijSySgKpz+d8PguIjvtkIn9POWsdH91sSWwBRzUU9Vn61ZsW26Rz8
	 O3WsMrnG+V7D/7OlJT2hHEipoAcW7TWSxoXq5Ph6eLAh5QtT+FFc0fypGoCdgQCaZN
	 rNxLCBFux2SAg==
From: Christian Brauner <brauner@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>
Cc: driver-core@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202-b4-kernfs-id-wrap-v1-1-99d9a77c1300@bacik.io>
References: <20261202-b4-kernfs-id-wrap-v1-1-99d9a77c1300@bacik.io>
Subject: Re: [PATCH] kernfs: don't take a failed id allocation for a wrap
Message-Id: <20261211-braumeister-unleserlich-steht-47aacc6bca24@brauner>
Date: Fri, 11 Dec 2026 00:59:39 +0100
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

On Wed, 02 Dec 2026 14:40:46 -0500, Josef Bacik wrote:
> After one failed id allocation every new node of that kernfs root gets an
> inode number above 32 bits on a 64 bit kernel, and the 32 bit stat() and
> getdents() fail on it with EOVERFLOW until the root goes away.
> 
> __kernfs_new_node() stores the result of idr_alloc_cyclic() in the u32
> last_id_lowbits even when it is an errno. The next id is below that
> value, so id_highbits is incremented as if the low bits had wrapped.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] kernfs: don't take a failed id allocation for a wrap
      https://git.kernel.org/vfs/vfs/c/cf4d2f002615

