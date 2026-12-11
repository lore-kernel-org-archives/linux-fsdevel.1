Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990051;
	b=cOXa7N0HCBOuVp/0qPn1SPQW/pj2secZomIpie5PWNZMMbWIkQaRbzyy9DeqI+hxLzjB
	 6dzNodtVv/6GhAB6Gd8bydOwDETxnTbFntY2pUcSiDjaV1FYT4L8H2aTGP6NojX4Gpj8w
	 wcJgct88rLKe3YlNFfLUdrhGY6pKTLGPwrKuK87oTpRlvRixDdWW+KQJg7RVf69MsbUM5
	 PZorv/reEC+7E+83+NpLufm/BWYKr99Z6WHcsnu7d7edWEIqaD65uLINr4B6zJbuIQZD+
	 FaFEOhExuH3Of7nagc0dV7SwTGnO6Ebtm0GWHUSPcp9aMOK0cAffNP66ZpP3piaM3Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990051;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=KwUnr4UqLFrlW8e0RFT+ZMceZybEL/6kcC4iHO94uiQ=;
	b=RCUAYihNUeWFiYMxgQaqVfAM4utAiYsRno2dcj3/yigA7cbcDenlKgJjNhKiXOymXisk
	 Di/8AMldQYpMmk1A73MCreM0m2QQKuITi2ffjhXQobuFSvE0asjVJ9pnqgDrQIXPXK/9U
	 Jxl8y4vOlUIx7rXiB+tINa3qF3aC/5qhVOScF9fwgxF3x+0QvNZ2r/ZXShJpcHLmvktNk
	 sQBSkfLgvh3qaeIXoxyEKqHP9EmafIv7HoZT8AkNJUfQcEMROpREXN1qbSiYFpaIPiaM5
	 KpZYkACMpDP3ZsthZrs6VNw489pxaYxp+DELqIMGpz4jnzPMNrwvLpNYEo5KtKn7y9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCQJyhF+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8E6606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 11:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCQJyhF+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 608BC1F0093B;
	Fri, 11 Dec 2026 11:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990050;
	bh=KwUnr4UqLFrlW8e0RFT+ZMceZybEL/6kcC4iHO94uiQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YCQJyhF+ZjOfaHPMBolyFzxEh8OU9jA5w5HxOAzTGWg0YFgq7DikvE2sUXQCRZg8O
	 PwA+BD6CrOp7bgCq2NDaUQRUwYA6XeGUDHgz4hixaba0n+uZ6xX7julG5gTjTuR7hz
	 yBQwDaqr0UmECi3wOrjt7dJz1TdiEGBHbP6rAWhhQF4Dpzrz5ltDetr0v/4QdAuHuf
	 WjzVsW46PEsvGDR8vERE72wPWCoKr8rZ6LgeBVCzGRE11XepmS5i+VoO/UFzjuM/cS
	 u/EbESV3s22PU35YY4eZ29+RJKRdzmALJSm1Kpx/KSCF3cWud4iRgRkpiYmcT63ClK
	 mxZMuHBvrgqbQ==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Hungyu Lin <dennylin0707@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Dave Chinner <dchinner@redhat.com>, 
 linux-fsdevel@vger.kernel.org
In-Reply-To: <20261209224600.4033-1-dennylin0707@gmail.com>
References: <20261209224600.4033-1-dennylin0707@gmail.com>
Subject: Re: [PATCH] splice: also clear FMODE_NOWAIT for io_uring splice
 and sendfile
Message-Id: <20261211-villa-rundum-blutkonserven-63dae7c63aed@brauner>
Date: Fri, 11 Dec 2026 12:54:07 +0100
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

On Wed, 09 Dec 2026 22:46:00 +0000, Hungyu Lin wrote:
> Splice holds the pipe lock around I/O, so commit 0f99fc513ddd ("splice:
> clear FMODE_NOWAIT on file if splice/vmsplice is used") clears
> FMODE_NOWAIT on a pipe that splice uses. It does this with
> pipe_clear_nowait() in __do_splice(), which only splice(2) goes through.
> 
> do_splice() is also used by io_uring for IORING_OP_SPLICE, and
> sendfile() to a pipe calls splice_file_to_pipe() directly, so neither
> clears the flag. If either one blocks with the pipe locked, e.g. on a
> socket, preadv2() or pwritev2() with RWF_NOWAIT on that pipe sleeps on
> the pipe lock instead of failing with -EOPNOTSUPP as it does after
> splice(2).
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

[1/1] splice: also clear FMODE_NOWAIT for io_uring splice and sendfile
      https://git.kernel.org/vfs/vfs/c/47590f831225

