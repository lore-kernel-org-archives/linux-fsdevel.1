Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931472;
	b=JPzi2JyJcU1X8tgcNqbf3M0VDGs15wRFuJpDL2m5u+I2Kc6nb+yAM2/506y8HuDh7ZA1
	 8s07sqqWdWenNbCmJVQz6Bo/0dMvmtqg8EoKy+46fzTg0wNiVS7nNkQIavC3cRfbq36VA
	 7aMBahpx8+/jbchSrGfVjmnhxLhHybZJ5iXrjY+uynQ8KnL3dxzEpFICOuvoVUBM/0NqH
	 WFNu2NRcFCwjz2PYhZ8V5SqfGQg0ADRsL9urVca+v+fFYY293HMoH4PbliJ4fuBksR9xv
	 Ez+dw5qd5yQBSxUZ9Yf1pDoXxhF7nXQ2IcL382UlUiSZ4uh2iSXHxhha7B448orhieg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931472;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FvRpzYkcjTOS08uFCl/wg+Z0TBWUdO6hCPKa4p5tCo4=;
	b=XJBGzasj64Tk1CHKHQSDE75j1gKIqmykD3tRBd8Lcb8HxM+d4y2Kasod1Lq+DYwgzzJS
	 ODFzCS//ukbguByWLTA224dzaSjvZahI+cp4p6QEN7yquc14lDoTOhckAsIW/cExPZAQs
	 l/Ogq0Ybb9Tb9N90+EqCaCgyZ38pRqUuzcijECuormuvXRbYXYI+EyxtOe/9dr0QsRIZo
	 VjBefDqeyHmxLU4ou035mHrf/S6olNMSYe5rAXkik+MfHX29wzMx9P0uhEDqPAmswzxyC
	 I5U4EsYBnNM0t0rXXrYOGzym62otD/py+fxfpA0GQ93NXrP6+kbxH3nOB1Po4f1ZQjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTvylLSC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D636606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 09:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTvylLSC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB0AF1F000D9;
	Tue, 22 Dec 2026 09:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931472;
	bh=FvRpzYkcjTOS08uFCl/wg+Z0TBWUdO6hCPKa4p5tCo4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dTvylLSCEG9Vhpqk4ZtiwRJvMH0MslnXIc5NTcahKniqmhOjS7bS6ZV/kNl8izmNA
	 zDd+ZIeEE08kKHbypVH2CDVTM+BhJC2pYdf66IhvlnQ6DTuWOvTzetBRU8udm5dwgV
	 HIJ+B3x6vGahVgE62RJ2Dpq2o7jgvjHxqWvkQqgbIU9VU31GjKy1ywxLVE6214tmJy
	 ROeCavt9YCfpxDjiGBKEyx0Iq+kg0HsjzWOo18qNJCnpsGfqXq8+da2Siw07Xig87w
	 Wn+2Z/ZT8V9nc5kz/SOnm8CAAixieNXjKT63Or0Zb/v9+AGihTyusWa0BK31Ilezs4
	 1Gh9wi3kKpDIA==
Date: Tue, 22 Dec 2026 10:24:26 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>
Subject: Re: [PATCH RFC 00/30] dcache: scale the reference count
Message-ID: <20261222-branche-moment-murmeltier-325c4c1b084c@brauner>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
 <CAHk-=wh-bfDr-YjE2H1tjEe1y1Z5y5hzL9taowt9N6sxi28oqA@mail.gmail.com>
 <20261222-uferbereich-unfug-teilgebiet-3b0a6492863d@brauner>
 <CAHk-=wiEOuTBQX4M4jYmsjbGV11bzbiwyAMK6oDTksWMqPmDMQ@mail.gmail.com>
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
In-Reply-To: <CAHk-=wiEOuTBQX4M4jYmsjbGV11bzbiwyAMK6oDTksWMqPmDMQ@mail.gmail.com>

On Tue, Dec 22, 2026 at 12:15:59AM -0800, Linus Torvalds wrote:
> On Mon, 21 Dec 2026 at 21:35, Christian Brauner <brauner@kernel.org> wrote:
> >
> > >
> > > And it really does no such thing. People still update the count
> > > normally, it's just that they will then pause and wait for the lock to
> > > be released.
> >
> > Agreed. The whole point of my idea is that the number isn't frozen at
> > all so this is cheap af
> 
> Exactly. I like the shape of the code, but I really really think the
> naming and the documentation is not even misleading - it's actively
> lying.

Ok ok. I'll think about the naming and get you a new version of that
particular patch.

> Now, I didn't think it entirely though, but I think that's the real
> basic notion.
> 
> And if that's the case, I think that should be documented too, and
> that should be the rule that is enforced at dput() time. IOW, I have
> this feelign that fast_dput() should be doing
> 
>         count = atomic_long_dec_return_release(&dentry->__d_count);
> 
> and basically then not go into slow mode just because the 'dentry
> hold' bit is set, but only go into slow mode if the dentry hold bit is
> set *and* the low bits went down to 0.
> 
> So the next test should probably be "are the lot bits still nonzero?
> Then the decrement did nothing special and we never take the lock and
> we just return and it was all still the fast path"

I think that's a pretty nifty addition. Thanks! I have a formal model
for this so I can stuff that into it and also run the perf and stress
tests.

> So I think this does look very promising, and I think your performance
> numbers are very interesting and probably real, but this just needs to

Great. The whole benchmark suite has run for multiple days across
multiple architectures and cpu generations (on big machines).
