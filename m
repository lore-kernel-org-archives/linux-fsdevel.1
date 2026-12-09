Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837408;
	b=gZgK8CMBt6Hp7VoNKXzW2sXi7Snw5LrMvg8FuWntaJgqaFOlfmwILLPQzoEYgxfRki8I
	 EF2Q8rMM2vODkLx+o3u0Wk5DGDrsDQryS64Mg9MwR56DOoB3ONzmqdvwAsGPlMvYDn2Sk
	 9bbQg96eSiLCoYsm3Ekl4fJ2WvKq5ApcRMs0GWYPXNodPwk7lQX84XCTNcFxMtbQAOPMt
	 wXRGGbGbXmNp9gHWRvRxKJX3GPc02L0GVAxdrT26jPT+AtgUu8SGZuN31PrG/J4IXp189
	 sbnm+L/a0VtSqTJkNBDNsIf9raWIufqq2D8aKMjLu4JGmVcy0/ZbRtEKyyVdgWZRkEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837408;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=s6e6gc07OFeCTp+dN7T6kYqLKuQSH+19Ow2/aBpGpMk=;
	b=1N0XYhXTyFCoS1TmyFC82G4rtwcazAPxL0z5BIvM29uwLvsypJGQQwt1VSsn2P3m31ZZ
	 SPl1/MPIxxUX5ccSBAQSW+Eoi3oQTMOw9RYwqk6YcfZmMazEE21TwPafvi6iojxAOlhqx
	 ynXHCm6KqtIhJJWgv1PmD1MpoZuuX+28++rCfIFn+bvjNJiZ9m3aJLUkg5v+x+rW2Rlb6
	 +dbPRStc7TeHy4vfKEuIP8ClumpXTUVRVzyxDchZ8PeCF9nmC9fuM8cEQvtdTxDt3J93c
	 MKZf3wfeiLRXGNyof1GmkdOkOHq4pqxjYLh++El+aSJfDG+Yyduk3Zl4x7oG05AOMfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuYIhmga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FED606A32F
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 17:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuYIhmga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C40511F00936;
	Wed,  9 Dec 2026 17:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837408;
	bh=s6e6gc07OFeCTp+dN7T6kYqLKuQSH+19Ow2/aBpGpMk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XuYIhmgaDXo8F6uC5yDcVxCxQRlgZB2Q1yhXYTEbsYNXLY1ziIW9N/lLVjRoZIXhG
	 TocmjtNe8YsPd2Ej09Ay8qO6bDl99AISBRui4x+BqouQlo7RfYBc28OeoXFgLNBFP5
	 UmInaqp6I01XewTxbgdiLjO5du74pW+Gafq2xNotqO/1cvTaItaavIBpSmoDAKPnOU
	 xgXB14AAL+qx5UhgYmtSQiKRdijl+4SKvPzBrmU0q9I2oTXnBhviOPZ9fenD1Eewi8
	 deJka0calFn3GQJBoWDsSu/7SREeNms6qvLyZ7BVom81T/mZebgJwh3a38r3mrQQCt
	 X9qx9UJE5RpNw==
Date: Wed, 9 Dec 2026 18:30:04 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
Message-ID: <20261209-vertragen-testphasen-morsen-2a898122c40c@brauner>
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
 <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
 <CAHk-=why5u8jUX_wRKTu6hFsbScC=gBaM92ZeZOoQ_FNkmAo5w@mail.gmail.com>
 <20261209-haftbar-rezitieren-zeitdokument-a04be71f339e@brauner>
 <CAHk-=wgny=0YHw5=ptM1=9V3jVTG4Spm9bcpgUy-017jdwnx9g@mail.gmail.com>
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
In-Reply-To: <CAHk-=wgny=0YHw5=ptM1=9V3jVTG4Spm9bcpgUy-017jdwnx9g@mail.gmail.com>

On Wed, Dec 09, 2026 at 08:14:45AM -0800, Linus Torvalds wrote:
> I really did mine as a test, so I'm not particularly attached to it.
>
> I like how it turned out and I think it's worth doing. I didn't mind
> *your* version either, except for the fact that I reacted to how you
> had made that separate optimization and then just not gone far enough,
> in my opinion.

Thanks for pushing your version. I ran your series through the same
tests as mine. I think the easiest way to combine the two is to take
yours as the base and put mine on top:

* yours
  - getdents64, getdents, compat getdents
  - old_readdir, compat old_readdir
  - osf_getdirentries
  - the vfat ioctls
* mine on top
  - loop instead of truncating to a page
  - '/' check done in the name copy so the name is only walked once
  - selftest
  - signal check out of the actors
  - the flag in struct dir_context, used by btrfs, kernfs and procfs

The three getdents variants would end up sharing the loop.

Your series passes everything apart from one:

	return copy_to_user(dirent, kbuf, count) ? -EFAULT : count;

count is an unsigned int so on 64-bit a failed copy returns 4294967282
instead of -EFAULT. LTP's getdents02 craps out over this. I've fixed
that up in your patches.

I do think we need the loop though... With the truncation everything
that reads with 32k makes 8 calls where it made 1. Your patch as posted
against mainline in a KVM guest on a Zen 4c:

  tmpfs   1M entries       0%
  ext4    200k entries    +1%
  xfs     200k entries   +22%
  btrfs   200k entries   +61%
  FUSE    200k entries   +50%

FUSE sends 1564 READDIR requests where it sent 197. It sizes its
requests from ctx->count so it needs a pass that is as large as what the
caller reads with. That's where my 32k come from.

> (I do also worry a bit about the 32k allocation - which you seem to do
> unconditionally even if the user didn't ask for that much. No, it's
> not a problem on modern machines. But 32kB is actually big enough that
> at least historically, it was really easy to have enough memory
> fragmentation that it just couldn't be allocated easily.

Yeah, and I was actually misquoting my measurements. The 1-3% for the
empty directory are what is left with the per-cpu buffer. Without the
cpu buffer 32k allocations per call hurt small directories a lot more
than that. Against mainline:

                            per call    per-cpu
  empty                       +47%         0%
  16 entries                  +20%       -10%
  tree walk, 12 per dir       +11%        -4%
  empty, init_on_alloc        +99%        +6%

With a page per call as in yours the empty directory is at +6% and at
+22% with init_on_alloc.

So just eating the empty directory cost doesn't work. We could keep the
per-cpu buffer. Or the call could start with something small and only go
to 32k when that fills up then fall back to something smaller when 32k
can't be had. I'll play a bit with that. In any case overall it is a
performance boost.
