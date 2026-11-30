Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047508;
	b=nZ1t9vbvpnaTsvVPx/AwDp0X0mNcu2sIooHx0b/hmHiyiM9K/2ensQbTwadT1BhxyVIm
	 8C52n8WdsVvrHPhYJaKQXerdkNhUhQqo9lKNuwHlAcP177+0ikIV864Vy9ZeCtNLeeVjX
	 H0XGSlY+9yGYl1aUecYq2XONF0lTgRh/AYkaI1E0IqVuEpwxUk0gyVfVCUPkqN4jp0Z4l
	 DMS/NuzWaqfI2GLwrwPFannUdSJgSBKZHK3joFHPTCe68kVAxEsYBiCWZUYPh689OIXlk
	 B7izyr7beJeOPRUlC+gSO8gGN6IicyOrWHVNH3bo9TRK9BAXyQ6VYmULDo10i6qUp2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047508;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=wh4ODn0u4icVG1w40D4ZkgCvYLXcbaKPOaZSkKyNXzc=;
	b=OaxjYqEsjVV/2Pm9kHWLDrKPS4k4gG/pj5+2VGrcZ2eAG40L0VPzTiGRTICWf93z/9L5
	 Fh9vSR8Bp+d3pS0qavmmXdkDN4aqDe7fipama6VkIHsaWXpgRkXfFBFtyhVc1byEKgN0d
	 fNYk9mSxH/6ZBjdCQr+Pqr9lLdTFI24O1FUlKy7nA5fPUtp1c9I7IVGfnAMgdPLKUnoII
	 XeQv9p8TuAMeKSyLnOmiyCBRDd9tOACPrHH5Rsf3Up+5/t7lxFFaJYhLIvcqSq3DFjr02
	 pxmL9ne4F6o2ivMHqRl60xoNDzO7wSPykH0DgZT1u90duWDRKxKkBU0gBrtzxJ3+drg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7aR393E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0C8606A329;
	Mon, 30 Nov 2026 14:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7aR393E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 833181F008A0;
	Mon, 30 Nov 2026 14:05:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047507;
	bh=wh4ODn0u4icVG1w40D4ZkgCvYLXcbaKPOaZSkKyNXzc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=M7aR393EMKFjxkRU0vhgEIlkhdwAaKGM9Ndp700Tf8at/XW7CFmoeP53wYZAFFaAZ
	 QODh1Jg0PPKaVPKek9y0DpvUaa1FOuaNc35h36Lk7+bF6eY2ZnCeK5njfP91uUQRZi
	 BSPMarDgC/NBGIKb7eWRf+qpYgbngu3NqIUoO1P5r1JvfW3+TPKipOhrh5CyvOa4Vc
	 /XAlVAPlkAp1hkPeInFIXtJAs1ByVC7kuxKwZSYvHxBZBvAm+JsOX/82krLG2Y+lHZ
	 AUCrFz58MR1qJmrS5qmtkulwYFaBUbeS//wu3J42POlL3BIgdmzEsPfDrXNIyWNS5d
	 LbXmo5kjItt4Q==
From: Christian Brauner <brauner@kernel.org>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260722151023.1308069-1-agruenba@redhat.com>
References: <20260722151023.1308069-1-agruenba@redhat.com>
Subject: Re: [PATCH v2] xattrat: accept empty O_PATH file descriptors
Message-Id: <20261130-wehgetan-gebracht-glasbruch-8b0072439605@brauner>
Date: Mon, 30 Nov 2026 15:05:04 +0100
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
X-Mailer: b4 0.17-dev-04696

On Wed, 22 Jul 2026 17:10:22 +0200, Andreas Gruenbacher wrote:
> Christian,
> 
> here's an updated patch for making the *xattrat() system calls accept
> O_PATH file descriptors.
> 
> Compared to the previous version (see the discussion at [*]), this
> version adds a fd_maybe_raw cleanup class that uses either fdget() or
> fdget_raw() depending on which kinds of file descriptors are acceptable.
> That's still a but ugly, but all the alternatives I could come up with
> are much worse.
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

[1/1] xattrat: accept empty O_PATH file descriptors
      https://git.kernel.org/vfs/vfs/c/b2199d941c5d

