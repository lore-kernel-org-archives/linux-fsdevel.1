Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897282;
	b=Ux9fXGEOb2QWSOwSuDnZP8ZWuFn3upoCy12yAlSlLvi46SaXPD06QkH+jbOUmTYWp8t5
	 VAnwerwQw8nwUbyKow1d0Romca8GdUGvQPpOWL17NEhQygpFQBqtNmvP5EjDMW+tDiwav
	 /J7YDSszYLMlkoy+q5jcnMdQJgLN5/xr2XWv42askmOf1v0cBKZdC5QQHfGNvKxZb9C26
	 JnIjR46EgDrpy72ID3kuiqlGuu/+5/boQCEYvvQi07hrhq5W/DndAfHFOgotf1hDOEsq+
	 XkPIXdcC9NhVG4b00r6FtF+MP9UnIxuaRisleaRJULoELYmkqI0fi+AVWIYZYBIC7Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nGRUKxEF3MlAFqhrRWsrkmQc6lU3AnGhBP6i8w9On7s=;
	b=ZSyfLVjI+HEanVn+ulnhBBK+LsOxBjSRqv9uUiMT3/ouC0GsPqz7E2M0xRYqPJlU6v4C
	 378SnFtxSd6mUc7sm29muxBuRfjIFkamZ1LINhtrN7UukY1ow8/2uqDgF+MXZauULhiZI
	 0LRhIPsRjfz8qV61EwLLe0xDV7TEyddx1mkwDqfhd+x/mH6NbMtFZGssvbcFte0/F/gwj
	 +5E+R+DPN1mwHpTYC6qHpLp29Rzd/R7iEK1Kv4n+AMVqEz19NRYbNm1Z+MpKqISqt0LLF
	 0n/L1C6SEVMFmF+1XtQQ3RSo53G/iV/Uwlpw0O9E1ZaWXdec5dKxCQnGuj4u4llTqTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2oV0Qwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90B3606A69F
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 10:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2oV0Qwh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24E721F0092B;
	Thu, 10 Dec 2026 10:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897282;
	bh=nGRUKxEF3MlAFqhrRWsrkmQc6lU3AnGhBP6i8w9On7s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f2oV0Qwhq3JvSGehIYjiAV9pzMuJhrHO9fRuxst82DPpEE/KISKAtnXYt+fN2e8vM
	 6rhR38noRCL1HK3cpZgmABk2kVzRn0+PN1E6njVi/VGS9FWoFZtShbtHAbI5Q7ATG0
	 pUvj9xSQDjuEVGq5/2vUyHLChm3jxzc9qYaqFuGH9xzhqNOF879pS4L+viDPLGs/HI
	 1ojRJN+ocuuYrh8xsqf8HyJIsSCY2uNsd3ghCirvqIMI5Va1kF55yQD3Dgtsb8PJh9
	 StP9ZRrNtdXkDPwG+ZTaA2f0zttZ5PaCLTs6UepFkV3H2adWpRvYz+ZTFIXrzEe1Ci
	 Et5hjru6vUG0w==
Date: Thu, 10 Dec 2026 11:07:58 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@infradead.org>, 
	linux-mm@kvack.org, Mikhail Rudenko <xyzzy@yandex-team.ru>, 
	Andreas Gruenbacher <agruenba@redhat.com>
Subject: Re: [PATCH v5 0/8] fs: Deferred inode reclaim
Message-ID: <20261210-arztpraxen-grill-baugebiet-86f509769bbc@brauner>
References: <20261201105733.18997-1-jack@suse.cz>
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
In-Reply-To: <20261201105733.18997-1-jack@suse.cz>

On Tue, Dec 01, 2026 at 03:35:02PM +0100, Jan Kara wrote:
> here is the fifth revision of my patches implementing deferred inode reclaim
> to deal with MM warnings due to GFP_NOFAIL allocations from reclaim paths.
> 1) Inode reclaim can hang on frozen fs now the same way as with deferred inode
> reclaim. So far nobody complained about kswapd being blocked like that and
> blocking deferred inode reclaim worker is going to have even lower impact on
> the system. So this apparently isn't a practical problem today.

I don't think that's true with a WQ_FREEZABLE workqueue.
sb_start_intwrite() waits freezably, so kswapd or a direct reclaimer
stuck there on a frozen fs can still be frozen for suspend. A work item
stuck there can't. It keeps freeze_workqueues_busy() true and suspend
fails. I guess that /sys/power/freeze_filesystems=1 isn't widely used so
it shouldn't be super bad. And we can try and ignore it for now.

It's also not limited to the frozen fs. get_inode_reclaim_batch() pulls
inodes from all queues into the worker's private list. If the worker
blocks on the frozen fs the inodes of other superblocks in its batch are
stuck with it. IOW, deactivate_locked_super() waits for them with
s_umount held? So umounting an unrelated filesystem hangs until the
frozen one is thawed?

I think there's a second problem with 5/8. Evicting an unlinked ext4
inode can iget() xattr inodes:

    ext4_evict_inode()
    -> ext4_xattr_delete_inode()
       -> ext4_xattr_inode_dec_ref_all()
          -> ext4_xattr_inode_iget()
             -> ext4_iget()

This gets deferred with this series. If this is behind the unlinked
parent in the same worker's batch, iget() waits in
__wait_on_freeing_inode() for an eviction only that worker can do. If it
is still on the queue, the only work item queue_deferred_reclaim() wakes
for a small backlog is the one that's already blocked. I think this
deadlocks.

Can you send a v6 that sorts out 5/8? If you get it out soon we can
still land this for v7.5.
