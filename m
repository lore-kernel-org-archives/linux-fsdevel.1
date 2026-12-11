Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947821;
	b=jRMtgSaoBwWAdkjkrE7M2m9Lkdigby3FcoB3gwieO/3A1y+4NavLRbaiIjfnBln0F/t+
	 LIfPjzi6ONVJ3SshnMrvpX7XZlZVmCo4/Q+VWigk5Osmon+kQLU39fnxtiLk5AQHnr0cO
	 WSUHaXDRbDh7SPXypAxXMqXbc/1ufYkZLLcozlW/9OfCDC3U1Aek0DHeBEutxB9oKhZ/K
	 sQriYDtJxRtkuoj6VdERTRN30B5KoxDetbp8KzCF9yrb2ZLL4H7YFMGMkm0IKe8mEqM53
	 JJMuPGRnMbSApsTk4X9dfIbOaD+hkVIIQDkWzFx8+gGwhtuOuEAuYTsh99CwguDwcmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947821;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sZEYCpM8hrUwW8c4VzeYO47J4E4iDEpfE8HJLvkgMas=;
	b=ZcpvGdOSi30895WX80KQ5t+8yCwNfk5TnrBSVlSQinqdEvfTMYlJgocLRqiR6RpMRE0J
	 Ww0k4ivXs9MIPCo4G+iWVnznrJj2pRqSphfxwNAVm6mT0J4A0qpj7cn09I6c46DZ9iv1w
	 BbC+t85gbGX1ldgtNeUhQJjHI/4DL+1DOdxyxnz83fUb+2JBK2x6tsCxMMXQtS8pOq2gt
	 hOGo8JjKIyCH8MtajEjYPVokH3OZUD3ySe6MrP+CGiFMOHzE7KcACz7Lr1ToTeMK73CSz
	 bpx4naNjaSmowl+OVIZVJLvfqWTnmgzWXEMYgE3mFygSi3rfqdJLxjckkSOjYc/JHsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chZRPy7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4964A606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 00:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chZRPy7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 615AC1F0092B;
	Fri, 11 Dec 2026 00:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947820;
	bh=sZEYCpM8hrUwW8c4VzeYO47J4E4iDEpfE8HJLvkgMas=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=chZRPy7zOU7QXsVz2O1s4hceLcc6Z9p79kCQbOz2OgMDLadqqgXFAUWB+qAe4aWM3
	 QezWfv0lGfrD8yI7SYGfRs6R8MA4JP3PrmSI2ADnZhx58W84aRsQ+x628tI1Qe+iA+
	 V230T2NAM4pZTGtmC0RLreKLpiZD6Tg+zFLVwLbjazFdnkDG+qtjJJlrCMzlp0DfG2
	 YnhSIhHDNEnHpiRA18ul/HDbGkX4D45zmpaQ1MGqskzrQPtj6aTZH6sIMgeB9HTErl
	 28arqXWRkkkXWWNFmEpLvE3XlCU7R1GaE7xWkPbPqQWTa8kWzqnOOwn+fun4cu8xrJ
	 uwvudNp4/k65w==
Date: Fri, 11 Dec 2026 01:10:17 +0100
From: Christian Brauner <brauner@kernel.org>
To: pavee.zheng@gmail.com
Cc: Jan Kara <jack@suse.cz>, Alexander Mikhalitsyn <alex@amutable.com>, 
	Aleksa Sarai <cyphar@cyphar.com>, linux-fsdevel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>
Subject: Re: [PATCH] namespace: clear DCACHE_MOUNTED on live cant_mount
 dentries
Message-ID: <20261211-endpreis-sandalen-punkten-cb337a620b39@brauner>
References: <20261205-patch-vfs-maybe-free-mountpoint-v1-1-3513519288ae@gmail.com>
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
In-Reply-To: <20261205-patch-vfs-maybe-free-mountpoint-v1-1-3513519288ae@gmail.com>

On Sat, Dec 05, 2026 at 08:42:57AM +0800, Pavee Zheng via B4 Relay wrote:
> A subsequent get_mountpoint() on the same still-linked dentry sees
> d_mountpoint(dentry) with !d_unlinked(dentry), finds no entry in
> lookup_mountpoint(), receives -EBUSY from d_set_mounted(), and loops
> indefinitely while holding namespace_sem for writing.

Thanks for the report! The procfs case you hit is an interaction
between the mount branch and aad0a8ec0312 ("namespace: allow bind mounts
of ephemeral procfs files again") in mainline. Neither livelocks on its
own. The mount branch refuses to bind such a file and mainline clears
DCACHE_MOUNTED when the mountpoint goes away. When combined this keeps
DCACHE_MOUNTED end up on a live procfs dentry.

I reworked the patch instead so it doesn't keep DCACHE_MOUNTED at all
anymore. Removed names get DCACHE_UNCOVERED. You're credited with a
Reported-by.
