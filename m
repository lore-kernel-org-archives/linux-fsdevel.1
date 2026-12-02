Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201290;
	b=IpOa5Zs9LDB3OLJmjvsCnxeIky33Js9r0UA+mJcsp5oXCMRlP02XFE2QUOSysxHZG+NJ
	 SCzZLVLBjbo2Jw/Btnf/+6H36Ut6p6/Y4lNTds1n22a7QfN0C716LQrP3OwLNHX47l0hk
	 Kh5rH3LQxub0bRIVoyoF+y2qkJ5vjGFuqBAhoBzL0qBN+ofCfQtBJBoESJJnuVb0UGLSM
	 g6LquHjMkrtQlP3NL5MqHwCN3hPU2F8rtzecwaLCFm6QKwomLcopt3RMoWqnUlGzwIhqA
	 iom/j+g8QR0ZWr49mJv6dreA9C9LKh/ECDxIfVEe1mwn7ZepjLoJSYdPBufP1wm2hBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201290;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=aSVXQEyd4gh/W0Hc3F8Jaa43w+LpswdjeXWtrzAYUE4=;
	b=0oHSqIHy0GXeF9/quOYxfdpOTOYPCnUdPQwqdIYbhPteZICJlPgzCTDOQb03A4wjhTPI
	 bqJAd2g9OExxzVj8Fg98DaBssrq/7WrBmoa8o6Iv2d1r5Uc7ZaD+P8X15IIsSAIl+HHVI
	 PcnWnOBp+0hN2Kqk5f526TfFVHgtHVfDO0g6jFnunGUo95vhJ6jIHCbA2GBmcVrIEfn4u
	 dMSwbiPwRhVCy7FJz2v1r6HpSIyt9ggQdryyR88T5g4QwqFvwYgRcM1+N2iqUXKLu/ppF
	 oaVN9woj3OK/d3UcUINGCVdbtbfMXnY3kSn8mh2gTP4ino4dr8EYuorIRCl0V2vp0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=morp2fnr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE08606A6A6;
	Wed,  2 Dec 2026 08:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=morp2fnr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E8D1F00896;
	Wed,  2 Dec 2026 08:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201290;
	bh=aSVXQEyd4gh/W0Hc3F8Jaa43w+LpswdjeXWtrzAYUE4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=morp2fnrFKjZr4e8Lfywuu7Uy0lS0j+bw+V2EpsCUfCgds6P2H025+tMWued3VEfs
	 K/ZbCQFvV/bajaVZNaqd807KcKI9WqJJ8qqCYcKT7k3F9pOXmvbr1HJ756ePYFx3bG
	 HtZl+jwFyq55jyOQhNX9uU6Z0FdoCPDAzYUErwpxWfyzcBrfzE6fHIEk17KPE/7Z5n
	 05UFKMFq4Py/7I1jPG9BZfrh6wHu1v9yJBYIPDtXkVVp1hciZZ3h9S5hjRyJGGdDSi
	 fj3Ogo4bZDGbX75ACP26/gQmwl/meOmihCl5ZLczWhkTGIL6jBMmrqDq9VDQc4fCVL
	 WMPLsQqC/HFCw==
From: Christian Brauner <brauner@kernel.org>
To: viro@zeniv.linux.org.uk, Arav Verma <svav2021@gmail.com>
Cc: jack@suse.cz, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261126175429.1035841-1-svav2021@gmail.com>
References: <20261126175429.1035841-1-svav2021@gmail.com>
Subject: Re: [PATCH] ramfs: drop unused includes from inode.c
Message-Id: <20261202-neuregelung-verfiel-misthaufen-71a783fb3360@brauner>
Date: Wed, 02 Dec 2026 09:48:06 +0100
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

On Thu, 26 Nov 2026 11:54:29 -0600, Arav Verma wrote:
> inode.c includes <linux/highmem.h>, <linux/time.h>,
> <linux/backing-dev.h>, <linux/sched.h>, <linux/parser.h> and
> <linux/uaccess.h>, but it does not directly use any of the symbols
> they provide. Drop them.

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

[1/1] ramfs: drop unused includes from inode.c
      https://git.kernel.org/vfs/vfs/c/72ad5e12e016

