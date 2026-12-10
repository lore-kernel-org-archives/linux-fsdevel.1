Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898305;
	b=o4EHfqjSqHyStU/fl4mvlhyyPqch+SAdEMwNhYbLJjQ/WpwS43XLgu0AYOPXu9Jukl4e
	 Vgyv5vOg0JdHk99VWmu4sYPwmp3Sjy7ChpGYrB//MGwWk6jU59ZvUgYl1mrTktYtsAH4l
	 JOm+LI+MCODTypaJe49/ytLAml/71Jte2Yy/gwjB8ujfF5nD8U4wAwhOjRGIK/NCdYp5M
	 Lt93rTC4k8KbF8lgQ4fgzy5Dnzd8bJP3PQp6LuKvHgPGBDVI7mjdMpDL9HE6haFLSGL/h
	 CN3+s9U8wqDdfb7E4GtycbeUmL13t4VtUAdO+C83wBAb8vODGyKZ9dalYwA+qpiReAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898305;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=fXxk7vt+e1u0nd05rOBNqkb00d8RBl0o9fPa4bfHpW4=;
	b=xGwuo4DQjpwMsJEiv695M/hsUeX2rntBlc5mUwC4yaIMssXDfSfFf7UACkbn7NS1vFid
	 x2uwaH1C/smFqFn4iIzWUbVnvF8YTxyvZhNTG/Qkj7RDmC3GEdLa4R+G5nV6nFmlCDAjU
	 xjmp0FP7F38ozUba0WW1njRzOLz2wuc6eSenurczNlyFgkO12jnpaGEuMoTggUYCOC2qs
	 65EWblqY24hPS1FT2wrqZO8iSMjfaJ/2b/R+fdmu9Gc8H1qvvbpys7vM55fXf1Vv8Drg/
	 rS5zkZ+cUbZxDGEp9MUfBWG+aEYNpFv1XKUr88T8+bpC9CMSJsivk18syf7FR7NLGUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDxEmutH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F773606A31D;
	Thu, 10 Dec 2026 10:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDxEmutH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07521F00936;
	Thu, 10 Dec 2026 10:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898305;
	bh=fXxk7vt+e1u0nd05rOBNqkb00d8RBl0o9fPa4bfHpW4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=VDxEmutHqLhfdxZb0yNSP8X9X/ikckKmQldcPR+V7FDmQatPnbj0CNDf8he4Muc+R
	 0JCSzH56eQ90sR6OmUdo0lAea5dQrnfD2cASvyBovtio+P+a7tMfOS2Ppfil4dO0Zt
	 dkwqc/V6DIETI526csTa0w3SW+zj4C73MtMbrwD7zdVzcgib3ndZTybAD5/FVKI35d
	 n8mwc4R1w8rSMacaduikRME7S9cO1w+HnaQxQNqGcspC1BqYSn6DMyZdK861QPLSn8
	 TrGLGoRnTYJ3Hi7nthY6ZGJ81lIDv+P1UzP6Fk3oOZSIxc7WN+SObiS9qbHluYvdwK
	 329lGm22d2g6A==
From: Christian Brauner <brauner@kernel.org>
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
 Bryanna Marihugh <bryannamarihugh@manhattantech.edu>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261208-fat-flush-isync-v2-1-4c3a831e5c97@manhattantech.edu>
References: <20261208-fat-flush-isync-v2-1-4c3a831e5c97@manhattantech.edu>
Subject: Re: [PATCH v2] fat: flush with new writeback_inode() helper that
 sets I_SYNC
Message-Id: <20261210-tongebung-betrug-misskredit-956642c5d6d4@brauner>
Date: Thu, 10 Dec 2026 11:25:02 +0100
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

On Tue, 08 Dec 2026 02:29:12 -0600, Bryanna Marihugh wrote:
> When FAT is mounted with flush, the current FAT writeback_inode()
> does not set I_SYNC. The background flusher can begin writing the same
> inode as the flush on close, causing request sizes to shrink.
> 
> udisks mounts FAT with flush. With cheap USB 3.0 drives this
> behavior causes write speeds to drop by 2-3x.
> Nicer drives with UASP and SATA SSD handle smaller writes without issue.
> 
> [...]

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

[1/1] fat: flush with new writeback_inode() helper that sets I_SYNC
      https://git.kernel.org/vfs/vfs/c/4e5e1c6a26a7

