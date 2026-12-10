Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946826;
	b=ykez9lKR3CnPYKBgMOJV3CWpH3tsu9XBduL++Ok9phvSEAgy7S0VtwTA9sbepASobMab
	 391DjY88wlOHpo+5nbRgfOiRX7R8TR4HYQkWZORV1gBXEDA3C2ENAn+XWt+SJmhWJhZyx
	 NZyv5i7iVPH74s17JZNZVVl6SSbAOTcCSDMAbHiXFgDtp4WaN0vBuLTjd9zojBsEP1eAr
	 4AjTBzR5BsOYJKVl0zj2ly3XbVmfT38bww9yr0VpBNdtKX5KH7BlJxeHCbaElBYvMioUT
	 xVsNI7BIUq6N3tSM8MINtHUn6QvyUy6mx55YnGwXJd08p5/Dkd5zI12JC9dgfbFZ11A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946826;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4CL1uJ1xuGVbUIucOTjimGX6QulHiL4Bd3ya0oL/MpU=;
	b=3ZYwaZ9XJxpUYz5+ptan14E+iw+//u1AISAn0J0i/zy4ZZqaygqq7KqAvaVE2LXV2EQO
	 5CaSvCw5sUbhokHszAbjp43eSXanlUdNOmQX0bC39cVKEtxt7nQ7o5O8KudtfNkHAzmJD
	 eaYRfCZDtF4/exK8z2dmO8gZRyjbna5DlPzZHjrnsqzbBLk2ugumpkZ5ukjcHGcv1rEqC
	 MftYJB1yKZ92AEyX86MDlpfrUntlcGRwuF9R9fk2Fd8ePDuk5/FAKxkhBS+6Cq/yZxHhk
	 NBapFZW8lP2xJ7zsfoqeNKrobEsQC1BswdtZi2DNox/Dwe+G7dZHfh+C0+TOBGJY/WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sjpm1CzI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7044E606A31A;
	Thu, 10 Dec 2026 23:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sjpm1CzI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C86901F0092B;
	Thu, 10 Dec 2026 23:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946826;
	bh=4CL1uJ1xuGVbUIucOTjimGX6QulHiL4Bd3ya0oL/MpU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sjpm1CzI3mAxeSrKYKTQNb6GcN6kImw2od/FPWZw7VLEG/rU14D9+Jqkweoy6RMfP
	 ErwZeqzyRTYi00hpcwXyjOQpvb5Jd972zDctPeGHAgvUI/l4Bj1w9br+5AxFkF+iQn
	 N5R42Wd9aCrA+E61yuEX1gOVRZ/MeYa47adUu/VWXZuCMvecdFIZyH9Ekvec2Jdbkr
	 mJzd7WD6SohFeya7169ssfeKdIenTwxODmL3fjf75vPqGW/uJRB/+ZB+jWjiYOuCez
	 d4Bx+msX9WUjZkmayzQBNJvSI8imdiXZwePpxyx8JQBSwf+gW23tuHa/JBR44Aw1yW
	 aoszHNEjb6qHQ==
Date: Fri, 11 Dec 2026 00:53:42 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, stable@vger.kernel.org
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel
 buffer
Message-ID: <20261211-gezweifelt-sohlen-verzogen-44326bb1c0e7@brauner>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
 <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>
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
In-Reply-To: <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>

On Thu, Dec 10, 2026 at 08:07:52AM -0800, Linus Torvalds wrote:
> On Thu, 10 Dec 2026 at 06:02, Christian Brauner <brauner@kernel.org> wrote:
> >
> > - a 32k buffer and a loop
>
> I think a smaller buffer (and the loop) would still be a better option
> - 32kB is PAGE_ALLOC_COSTLY_ORDER, so it still *works* from a MM
> standpoint, but it's basically at the cusp of what the page allocator
> considers to be "I will fail this if I have any problems at all".

Ok, you made me think again and I played around with this. And dammit, I
think you're right. Let's start a call with 4k.

But, a directory that has more than that gets up to 32k from the second
pass on. So small directories never see the larger allocation. And if it
can't be fulfilled the call returns what it has and the next one starts
with 4k again. Which seems pretty solid to me and keep the perf well
with large directories too.

FUSE sucks with 4k though. There's a fix I sent a while ago that makes
FUSE less braindead in this case and massively bumps readdir perf:

https://lore.kernel.org/all/20261125-work-fuse-readdir-v1-1-44312add01a8@kernel.org/

but it's not enough. So I also added an fop FOP_DIR_ROUNDTRIP flag.
Without this flag and 4k buffers we are at 1564 READDIR requests for
200000 entries instead of 197. With FOP_DIR_ROUNDTRIP FUSE starts with
32k right away and doesn't take the hit.

And with 4k small directories got faster... An empty one is now 5%
faster than mainline.

So I think this works out nicely.

-- 
