Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013467;
	b=NNFViliz4xNOKi5Al3mLPdAv3mff3SnHM+nrLC+q9FHoIi6wicXvbK3qKN8Url7SqOVT
	 oFhcE7FqYq4S9/dnNfpXaFuPGEQJspUCc+BU/jnmaKi6qmsAe4ewZiSh/a5TVJDc/36xs
	 VO2NkOrPqnQH3SfWzM9sl6jqGGY4VYpCLgen8ZUbA4Hgkp0v6MHCqssfauvscR7A90FO5
	 Wwju2aIprpehhHPTSBP1pBi4J5Of93mRipUI3PWnSzRx9+qWPweJiRYzeLEPTcWb20bm0
	 oUmndgQz5iwZLKA9kIKcaPTRtftUaHNU3Vxj2aBmTG35TUJHrRcMocn94oQ04mJDwXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013467;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vl9cdmiCOrbtRjX6T42XhP74E7tPurtrd2VchsypXeA=;
	b=y2CPjK9b4wW/sujbr5oEj1+uqV0WVD9iAkZz3yYD+5z21hX+MxfeoZTPlbivjdBuWsOJ
	 erba0xTz/M0+BKZMy+jDp6KRYXEW3UWz7LmRzp+OackqAR85shUIiLi3XJQ0397zessf7
	 0JqEHXNUwxCXy2k6i+1i00DbH+h5g5ybiFQHaO01LXaEYy2f89NceyCLBiVL/Btk/1ss/
	 gce8NlGFs4MUmdND3wxP03V3LOKI7YLbOq8wujfsGNP9ni2WAqTv0VfTmA4H+EB79C97T
	 ISTk+RLDJIypTcG1OSEZH0Hl9lS/EExW+HtXPQHt9B2hEDFVDD2vAlnH6czltF9lY6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RN8Gq0l4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54FA606A330;
	Fri, 11 Dec 2026 18:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RN8Gq0l4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17671F01567;
	Fri, 11 Dec 2026 18:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013467;
	bh=Vl9cdmiCOrbtRjX6T42XhP74E7tPurtrd2VchsypXeA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RN8Gq0l4NzeDotGc/nOIsHY3w35qiMX8thDQ6ws2K6VQLZiP6R2jAhIzmCYZ4mJH5
	 cv/d7nTERmOw7f0gXNIKe+alm2wrkZF8uQrpyU+oMSxffroKcjpfjaJHnD0huNK335
	 KYu9fQ5R29JieASep02gkK7ZqqmfSlCS8Kc8KJ/fkqOJdpbo1WJ+A7+LWYonPGtEDS
	 Ua+WzljiMXB3OZntAevV1bDm4cRlQsGod5KoW4kfjoC6piXNJxPVIiwEzuIIoj3qzJ
	 +UF0byH1AtKfCIjcTDHnzOZaNFEDEUxaCiq1ZxgkxiHwViuxTJwtk2nuHxObyGHvv+
	 NpE7JnkfsG4AA==
Date: Fri, 11 Dec 2026 19:24:23 +0100
From: Christian Brauner <brauner@kernel.org>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel
 buffer
Message-ID: <20261211-flehen-jazzfest-saufen-886e2e215ced@brauner>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
 <axw7O3XwIyNrGYTs@linux.dev>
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
In-Reply-To: <axw7O3XwIyNrGYTs@linux.dev>

On Fri, Dec 11, 2026 at 10:11:38AM -0800, Shakeel Butt wrote:
> On Thu, Dec 10, 2026 at 03:01:14PM +0100, Christian Brauner wrote:
> > This is Linus' series from [1] with what we discussed on top: getdents()
> > and friends fill a kernel buffer with the directory locked and copy it
> > out once the lock is dropped. So a fault in the caller's buffer no
> > longer holds up everyone else on that directory (cf. [2]).
> > 
> > On top of Linus' patches:
> > 
> > - a 32k buffer and a loop instead of truncating to a page, so a 32k read
> >   is one call again and FUSE sends as many READDIR requests as before
> > - names are checked while they're copied, no signal check in the actors
> > - btrfs, kernfs and procfs emit under their locks for actors that don't
> >   sleep
> > - a directory read to its end is parked at a fixed position, as ext4 and
> >   btrfs already do privately (cf. [3]). getdents returns 0 from there
> >   without allocating, locking or calling into the filesystem.
> > - one helper for the 32-bit position rule, shared with ext4 and nfs
> > 
> > Big directories list 10-29% faster than on mainline, 100 entries 19%.
> > 
> > The first patch is a mainline fix: /proc ended before the pids when read
> > from a position between its entries and its pids. Linus' patches have
> > two fixes folded in, each noted in the commit.
> > 
> > [1]: https://lore.kernel.org/gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org
> > [2]: https://lore.kernel.org/axmImqkuJWawV-K1@linux.dev
> > [3]: https://lore.kernel.org/CAHk-=wi3eCbtj=PxL2TMLxVunhx-XiRbd2i3ZLyZ5DPCwWev4w@mail.gmail.com
> > 
> > Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> 
> Hi Christian, are you planning 7.5 for this series or later? My work on removing
> kernfs_rwsem from kernfs readdir need some work and this series touches same
> area, so I am wondering if I base my work on your series.

Barring any exceptional surprises I was planning on doing that for v7.5.
So sure do that. It's in vfs-7.5.readdir other kernfs stuff is in
vfs-7.5.kernfs.
