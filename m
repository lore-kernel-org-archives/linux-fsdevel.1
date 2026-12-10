Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895044;
	b=BDFF8+twR/QZM7Jr8iJi2GPwXK3cntM2y2ho+d8Opdy6j6wjvYPwDyU3BUWLz20+d09V
	 tPUuJOkmRIYAY8gLUXvY21O6N5UND+WeAIwEMw+buiLC+wPCgOTGCqcivmCmTLGBfEmqX
	 7P7Angr7zGm7jLpZZ7ZuHVr/B94TFLI9X+eUHrGSBIQvFfDDQJgYIZKwR99KojdtIdupZ
	 d6IM01a6ou38FphahOMbVbOJfYxeerpI2ZXn3AlR/VnkLbUPcXv9n4Qir6OECCgceaj0F
	 gQE9iZb0PvB6uwvdXFrsGwq6XIrI+2u54kj4umwRIwO7+fsLUnij0/5qQTrXlRIZgDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895044;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=yiqdDQndsQ3V0WrPC3IHDriFzKu8vjwQhN390A8NByA=;
	b=O1eNz4NuaEsTMxz8P0EyzlWuYBFkwtpMRZKnSMpDoQAYxTqwlaTdXKENgamEdaZm32bj
	 +EWE5po3tAT5fj1qh3X5up/Mme412t+sqqTSD8P+NT0Hfr9Y8tx2rVuwP8+zu3dmCTgzO
	 /5ujXmlirsIj+amvVjoB1zRNJxLYQp85imvIyin9y043Ur2JGV5Kqzy5rMNE/nL0RMntg
	 gb/2UJbYql91E9GlUgaaTHCkpmWnjpED48FtMnJpyzHvKtM1Nm520CokPBMLDJUVPDND9
	 yEiF+Ax8hWmqPr4h1k4YOJjIxp44rAmespcLqKx8JvsvADmKxYo8lUhp5d2klNGQgvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0pyqUA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7A6606A334;
	Thu, 10 Dec 2026 09:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0pyqUA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D94F61F0092B;
	Thu, 10 Dec 2026 09:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895044;
	bh=yiqdDQndsQ3V0WrPC3IHDriFzKu8vjwQhN390A8NByA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=h0pyqUA8fynldxoX10ONFs0tlW/0MHgXjuAmSbkC0Icfk/tzm+97CMCqu8Qq7hx84
	 ZyW+KeIB6Mjrf0nSrac3FumGc0cMyctIFF20juUbbwAtKFAD2uli52XuGLXU7xGtR0
	 WhgWXLk5KXGXEBuVUwq1hvqtcuHELkVgFGjVML6yzTvsIPcI4/Yfel5PJfdFql8pSB
	 2+R+H0OZ3YErDJmWwzRIm7/G62DLYDuFneDz6exONuoS/yAe0e3zIr0Hc6CjKcpiD8
	 iPtpiV2wvVMDeG3o2eGPt1pWJXtVF9sABtXxm8FC96jtmkvvVqMCiItWiyDNdVnpDv
	 LVizaYyB4t+NA==
From: Christian Brauner <brauner@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>
Cc: driver-core@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261203-b4-kernfs-setattr-refresh-v1-1-b66a2529427e@bacik.io>
References: <20261203-b4-kernfs-setattr-refresh-v1-1-b66a2529427e@bacik.io>
Subject: Re: [PATCH] kernfs: refresh the inode before changing attributes
Message-Id: <20261210-unartig-deregulierung-gravierend-7bc2fc60099e@brauner>
Date: Thu, 10 Dec 2026 10:30:40 +0100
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

On Thu, 03 Dec 2026 10:51:06 -0500, Josef Bacik wrote:
> The owner and mode of a node are kept in the kernfs_node. An inode only
> has a copy, which ->permission() and ->getattr() bring up to date.
> kernfs_iop_setattr() does not, so setattr_prepare() can go by old values
> and, for one, fail a chmod by the owner of the node with EPERM.
> 
> Refresh the inode first. notify_change() has looked at the copy as well
> by then, so compute the mode for ATTR_KILL_S[UG]ID and check ATTR_TOUCH
> again.
> 
> [...]

Applied to the vfs-7.5.kernfs branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.kernfs branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.kernfs

[1/1] kernfs: refresh the inode before changing attributes
      https://git.kernel.org/vfs/vfs/c/25ae14bc8b1f

