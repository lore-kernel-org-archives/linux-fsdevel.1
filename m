Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320769;
	b=MANjpT4I3+AZes/BwNtDMOmjZWP3WkKXVpLEdWOEo+QBfCdrHVH1Ddb+YUDo3rwkKPNy
	 oU5P7nlaT4a2DV45+xjybbFC+QDCx+8S+ptWo5RGTnPLaLOZlWKM9xhe4lFDXEY+u7cVd
	 3UWbAN8aem4F845McPsMB2eTi0FzPEiwPe3zte86mZxWFiia5NwQcXYh32gL3hUhS3NJh
	 4H+S0ZF45C6emUB6mE3d0iM3OqMWdBA2t1cE81SX07Vl8Glg/qoKCQB6zpqAAE0v7dhfo
	 C0Fqed7tmHrImYfScvPbjAsrsdmkdwPSVvI80OH495brj87dXOzzx6VAh527Vqlh/bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320769;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Fo3xwZMQrL12313uUFQbryZxJ4EV4fj/UJNZn72xf0Y=;
	b=132mReCfa7is8MduDayEsPiNpIjB6Vx4k/bxXRFULc70IWpYiSflU/JEr2VTvryfvurM
	 iCqBVTTqUlrvlW6N8t3fQMlfz2ghPsR71pCPSq+sRTOxV7bXdoPaRTDCFAD10m8c4g2ad
	 ziQKhGoIPv+/zzCaCaBcpWx1Cz1KPx/3vm1+tddDOquIjnV9YadhdXU/OASCSp5V8/LqH
	 BRNUADgKGnqzH0rG4KhU1EXETzVfFksLwmeKG/vk27RkV55L4UJ+nEQfeZix6231QEQ9D
	 q0P6XiZEE0VgjZqVOiCj/BuuuqwPgSk5oMANdW4EJKKnrpIk7x6+G/3zDha7Y33JjGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ot2J7Kht;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2A2606A33B;
	Thu,  3 Dec 2026 17:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ot2J7Kht
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B5641F00893;
	Thu,  3 Dec 2026 17:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796320768;
	bh=Fo3xwZMQrL12313uUFQbryZxJ4EV4fj/UJNZn72xf0Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ot2J7Kht8AXcqms1ulntAD0IlRbCKxxXOimRYWi4UDTGR6FNgMMsf/jmcw4LEZrIK
	 YD93VllU4zp1O18Ag2j1WR4rJ5pl0SvBih7LtXdC1EFow3j7jdmF/uVBb0Yk4anNCR
	 aJ9sh9A3LQhQTICF5MqGDj7ExxCa5Vq3wVFWYjd6CMzDvv1hjx5tg922Ae3dHm8BkV
	 A7SStGie7IDoLnDCDzwmCr686wo43namFa5ofJfJyhFjBxyh804q/kWjYa1lgEn8JJ
	 N0/ltvs5o8PT3JBV6OwN0ubmqod0hcvyJFrXXCnSFr6XDG/7b9Jwutv26oYb3YeO6p
	 IFQtHeEcJxV1g==
Date: Thu, 3 Dec 2026 17:59:23 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, 
	Christian Brauner <brauner@kernel.org>, fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	David Hildenbrand <david@kernel.org>, Dominik Maier <dmnk@google.com>
Subject: Re: [PATCH] fuse: refuse kernel-internal files as passthrough
 backing files
Message-ID: <axGt7e8yguLuMuuD@pazuzu>
References: <20261203175501.288404-1-amir73il@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203175501.288404-1-amir73il@gmail.com>

On Thu, Dec 03, 2026 at 06:55:00PM +0100, Amir Goldstein wrote:
> The fuse server can register a regular file on a filesystem that only the
> kernel mounts, such as a memfd, as a backing file. Such files were never
> meant to be passthrough backing files, and some come with semantics of
> their own, such as memfd seals, which passthrough does not respect.
>
> Refuse files on filesystems mounted with SB_KERNMOUNT, as is done for
> files on pseudo filesystems.
>
> A fuse server that wants to keep the data of its backing files in memory
> can create them with O_TMPFILE on a tmpfs that it mounts. Such files
> cannot be sealed.
>
> Reported-by: Dominik Maier <dmnk@google.com>
> Closes: https://lore.kernel.org/linux-fsdevel/20261203020416.3569911-1-dmnk@google.com/
> Fixes: 44350256ab94 ("fuse: implement ioctls to manage backing files")
> Cc: stable@vger.kernel.org
> Signed-off-by: Amir Goldstein <amir73il@gmail.com>

Thanks!

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>
> Miklos,
>
> FYI, Christian has already queued a similar patch for banning pseudo fs
> passthrough files [1].
>
> Note that I intentionally placed the gate outside the S_IFMT switch
> to future-proof non-regular passthrough file types.
>
> Thanks,
> Amir.
>
> [1] https://lore.kernel.org/linux-fsdevel/20261110-work-loop-pseudo-v1-38-4c998976c6c7@kernel.org/
>
>  fs/fuse/backing.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
> index 4e4fb810ddaa8..287a4b6e18526 100644
> --- a/fs/fuse/backing.c
> +++ b/fs/fuse/backing.c
> @@ -138,6 +138,9 @@ static int fuse_backing_open_file(struct fuse_conn *fc, struct fuse_backing *fb,
>  	struct dax_device *daxdev;
>  	int err;
>
> +	if (inode->i_sb->s_flags & SB_KERNMOUNT)
> +		return -EINVAL;
> +
>  	switch (inode->i_mode & S_IFMT) {
>  	case S_IFREG:
>  		/* TODO: relax CAP_SYS_ADMIN once backing files are visible to lsof */

--
Cheers, Lorenzo
