Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501126;
	b=JL6BtxlI0JW9uPXLOx7j5rSKvlkkMvj3P5msLgBB8+HpMjcozkJz/REYqiRG+ZqOpsUf
	 uV01OhqcV9BVfqf6qcf2qY+qmXMpMeg/egERW+M8bj+jZAbzDGnhdhvWNPxu24S/ZN8A5
	 zm6meVUWsSGJw9Yl5dDHkouId2pbiXkpVQYJxjiuKwb6rZwE9IqSO/+pSRth2efmj1CXo
	 5x/jLw1AbOQEUp+qL0i8mrMHRXYHl3nliauUPM9AwvP9EeJrIdFsbhQNVAAniG6cN5twn
	 I/rhI8IbpDgOTJMx98eZpa/vL4W1vjw12r3jv43h3gGL/NeEgWMddw01/vVuGu1/efg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=ihpE6tl3glfyasqV9nuq8qK6+0BB8rl1kJmkergEaHo=;
	b=KyvsrRV6dTvPrj+yfKkfZYMBeh8RCiy0Dqw0I96zqdbar7zkd0JZmT6ag2fv6O6h75R6
	 /EZOkWTR2wcpRSS5NaWdY2GWR/B+hbphDLprcm1ACVoDVgBAviUxy2Uo9pHdB87j4u6CO
	 DVMFLRzJ8XUSdN+CBdkJwmAdGRCRH7Mj9tEeTaj5M7njGuLj2HvwPRWnL/J0RYZ7oxVBj
	 NK5uyDpXXF1Afq2cjsq/BibFsYv7034Z0T2l3BDZOALgwh8AspWzvIaH6oEj2WbNiGoXA
	 AuLCMtQs98IzdRLF5PPZE6/aGLYRYFqa2K87lJp57njMUp4jIXBXIl5Ar8y/6z7zOSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AA09G4Sx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AAC606A31F;
	Mon, 28 Dec 2026 23:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AA09G4Sx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9729D1F000D9;
	Mon, 28 Dec 2026 23:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798501125;
	bh=ihpE6tl3glfyasqV9nuq8qK6+0BB8rl1kJmkergEaHo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=AA09G4SxijtaSfgyEzf/Xxnvuc9Oc+MiTlsJUocCcvNOjQAH0LnUiWIA+oS4us27z
	 BdxHMmNc1yg4bgcb1bFdZYS5gHyb6NBergKlOIcQqLcgzwTV+nhf8mbbwXOaZ4dSz0
	 FT1AOjavfqlIrGrxJQCUbOlqP8kL3HlzB1uqxLzrZGOjlUd5jWNLAb5bu6HjVEKw/u
	 sWRITosQqUPLkbvg4PSXIx46p2k5iTjPR47HNS72MTDbodL+SbMKII5HoqX9NALtmH
	 ccVl5ELbCAq0tS8QL8fD9oCL3cfV9iz+xDBE8ubYOIjPLZENPdeZGD0ZxNcU/eFgMj
	 5PvedFPFNZ81A==
From: Roman Gushchin <roman@kernel.org>
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,  Christian Brauner
 <brauner@kernel.org>,  Jan Kara <jack@suse.cz>,  Dennis Zhou
 <dennis@kernel.org>,  Tejun Heo <tj@kernel.org>,  Andrew Morton
 <akpm@linux-foundation.org>,  Roman Gushchin <roman.gushchin@linux.dev>,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org,
  linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] writeback: put a clean inode switched off the root wb
 on b_attached
In-Reply-To: <20261228095937.3788988-1-eva.kurchatova@virtuozzo.com> (Eva
	Kurchatova's message of "Mon, 28 Dec 2026 11:59:17 +0200")
References: <20261228095937.3788988-1-eva.kurchatova@virtuozzo.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Mon, 28 Dec 2026 23:38:45 +0000
Message-ID: <7ia4wlot2cxm.fsf@castle.c.googlers.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Eva Kurchatova <eva.kurchatova@virtuozzo.com> writes:

> The root wb keeps no b_attached list, so a clean inode attached to it
> is on no IO list. When inode_do_switch_wbs() moves such an inode to a
> cgroup wb, it only sets ->i_wb, and the inode stays on no list of the
> new wb either. cleanup_offline_cgwb() and switch_replaced_cgwb() find
> inodes only on the lists; commit 55b4a5cc4655 ("writeback: switch a
> replaced cgwb's inodes to its successor") names this case. After the
> cgroup dies, the inode keeps the wb, and with it the memcg and blkcg
> css, alive until it is evicted or written back again.
>
> The foreign inode detection makes such switches from wbc_detach_inode():
> a file of the root wb whose writeback is mostly another cgroup's pages
> moves to that cgroup's wb, and is usually clean by then. In trees
> without commit d75370b480d4 ("fs: account filesystem bdev caches as
> kernel files") the block device inode of a mounted filesystem, which
> is never evicted, can be switched the same way.
>
> Reproducer: create and sync a file from the root cgroup, then append to
> it from cgroup "t" and sync until it is switched to t's wb, and rmdir
> "t". While the file stays cached, t's wb is not released.
>
> Put a clean inode that is on no list on the b_attached list of the new
> wb, as for one coming off another wb's b_attached list; a dirty one is
> put on a list by whoever dirties it. inode_cgwb_move_to_attached()
> leaves the inode on no list if the new wb is the root wb.
>
> Fixes: f3b6a6df38aa ("writeback, cgroup: keep list of inodes attached to bdi_writeback")
> Cc: stable@vger.kernel.org
>
> Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

Oh, great catch!

Reviewed-by: Roman Gushchin <roman@kernel.org>

Thanks!
