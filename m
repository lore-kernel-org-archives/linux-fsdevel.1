Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897896;
	b=jjK3+K+1o+x1FG10jVKgG3SDza17ShEXQLdMLNg2QWWTyKwsUO/lQgX+OR4mSFqFB0oL
	 Ox08gJ99QRY9S668ZelybNgRlpnmehhPHntbEX5ULYVM8omeIHDPS4xANLq2sVLQLjrkd
	 xaQgn5SH98EIdnXLrRS+3OiTtVWjjOv0oZBnVeGzp+6UrGKYjyG14DcXPh2DH8Is+Pnpv
	 ppsRBupYeydbhcJLX+1OJxBuYCcAxW1eRhJ+z7Je5n3C8nEV75UbEWoPGXooWZtB2JY/t
	 cUs4bs1jMkGGFGdTzMnkVhPzeQAopcmXpb4y7uh3KKVS0DLCuadAeAfJZQNFNorrWTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897896;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=PtAn0sPnhUo57wV9Cpz7MpKEQ7tp/Gi3epcq6lRzDBA=;
	b=wvQwhQRBGBTMZlUKHmv+DMKYBiNsN4x0pVNjzLaHCJGZglfvoLbz4Lqh5h7WmhVyedz0
	 OsoasdY0Xb16V/3/40FIZiLqKFtdZ2pO8Ft5uRQjdHeUpKebbCLdQjj4bMmvizThbeiqV
	 tXzIoVnqGHw26W0IKZf3lUroXPeCzNsR8pazrvtZaaZbzpxC24xGPAuQg8aOS8y32DOHz
	 Xrg2v5KyRwOAiHU128yjlBw1aG8HhTWzibb9t6jwZ/C9r9EA9rChiYcguoOhdIxvciK6m
	 UhvtSO8ibH1O1WCwjlH6mVZ99hCxwxQ3tI84oMjEqFmt2NtmpOeVIvvz/QLmPRVsKFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhvKV3IQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26E4606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 10:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhvKV3IQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4A511F0092B;
	Thu, 10 Dec 2026 10:18:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897895;
	bh=PtAn0sPnhUo57wV9Cpz7MpKEQ7tp/Gi3epcq6lRzDBA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hhvKV3IQj8j5EVYV9c5L49tjmWhfS5mqPrv3dRmhQFWj/ot/7+1KtMHlgvc7IqxiO
	 32Jc2T/vXH/B87ZHkFjoErB+RAttbMzZEhWOmNxO2DD1yfg8/IjQMZX2iHywpsewNh
	 20o0e+nsOdh27MRZiS7ERRp49XQ0I8ctVLqui6wJTAQecKi2JMD/AfUieHtPpojXWW
	 KC6ACxO8MTs3d3SgOv2ed2J8zgntahRykLFizH8ax3OoLq2elaZRBJ7wz8WK4Y+tTd
	 2DZS0DB+FtXpqoKw6UtMlvmr223SjRtjjJvjQePnPI4RwPOViZ6lHbIszLo37wMoNZ
	 1wgZMa6uhDc9A==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Jens Axboe <axboe@kernel.dk>
Cc: linux-fsdevel@vger.kernel.org
In-Reply-To: <20261207-nowait-eventfd-v1-1-d9ea2777bbeb@kernel.dk>
References: <20261207-nowait-eventfd-v1-1-d9ea2777bbeb@kernel.dk>
Subject: Re: [PATCH] eventfd: convert write to write_iter
Message-Id: <20261210-pfiff-nachsagen-andeuten-d06044306258@brauner>
Date: Thu, 10 Dec 2026 11:18:12 +0100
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

On Mon, 07 Dec 2026 14:33:27 -0700, Jens Axboe wrote:
> eventfd sets FMODE_NOWAIT, but only the read side is iter based. A
> ->write can't be attempted nonblocking, so io_uring hands every write
> to a blocking eventfd to io-wq. Convert it to write_iter and treat
> IOCB_NOWAIT like O_NONBLOCK, as the read side already does.
> 
> Like read, a vectored write now only needs its iovecs to add up to 8
> bytes.
> 
> [...]

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] eventfd: convert write to write_iter
      https://git.kernel.org/vfs/vfs/c/ce8c69d9ec07

