Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957572;
	b=BmXblKjlvAFVVgwDs5SG2Pen1kwK5JyJ4EEF8cy1eukCTqPVxyhr2NFs4oy8hL8qCa2H
	 Y2KiK3OPjtv6rWccecC5+afFlN/Qd5UjAgkatfs3VKfeiS4Tfs4nZZ6WTpQbg+HT9rabI
	 PboeXtdqaLc7kRJgMCsGxwtWCvRiLNiZJRU9yzKb5cx1VqPJqVaCf66mpF7nX7xAaNXKg
	 F7NJ51VnBlQ7BGqZQ0A7YFXGRPk+TccBbJv7UEVgt7p33NNyjPbr7st1UoP73/up1dEJ8
	 bVKFhTcnAHYFyvEBe3wLlH9Uc6AHwPG4cOp0MLoZdlVD5zKfJgUxrFKb/SQHaoqfnkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957572;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kUvCvrUDz6yDt7+idZ1qsjmAPOiauzwCx7X1fB4B+OE=;
	b=bJQ2wgGTqXAP4eqlqRa1RyP3FRYzcRN4leGoYbAlY7XlpuNKLme7PijVFPHSELkGrERL
	 BjiBuGP8Jf3HunPKHwdZVitCPt5xr7Qwah/aCM/tEbTqSJ09tLK1cKhbEJxAdi9CJGnVc
	 V0WofNNiKos3ZOne632b9RKxNtsE731D7rH16hOAoCz/TliveutL8uTOaQ7ozMLiMubJB
	 HC9f6GFJsz5SdAUkPvP42TLA7DZ2s49aZSzWQ6ARoyKpXs8qFIHvxVbryRgg6bNryOb5T
	 +Cx+v7lDSPOAzYmcEwTNnucbYnNuldyMceZRIjVN0dpWJIPDhy6Edc9zzH0v2EJPjVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGeGHx6y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2823C606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 16:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGeGHx6y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1709E1F000D9;
	Tue, 22 Dec 2026 16:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957572;
	bh=kUvCvrUDz6yDt7+idZ1qsjmAPOiauzwCx7X1fB4B+OE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nGeGHx6yahtANqIsJJ26bmet85+2jMXN/hSd04yGtNEN8hlP++IubrLMeyt1E04dB
	 Aoa+MUohbhzxOhlpSXgCU6OzMzPq5umCaQEl2Qmt7c4bbPZ3m8lfcyFgc5/ddujEhp
	 HoQqMXr0cmgdXRsZlvgBLEAq8OurmFlOeuYiKVY6/eQGqFu1paoIjSJJq0y4u+Ujft
	 OTOAegzcWXkJX63j4qczThy0rGtwfAcS1cOO8KKWrmUjmdMJByVYfIfN6D2N/P7Gmw
	 hVuu38YFKP51ji+i9dR69x9/MoROcawlNllcwRlTWhF1yrj5lwxM6xcbL0unDCqsct
	 tjNqQTSJ8WiEQ==
Date: Tue, 22 Dec 2026 17:39:26 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>
Subject: Re: [PATCH RFC 00/30] dcache: scale the reference count
Message-ID: <20261222-damen-elend-holst-8ce5777f632a@brauner>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
 <CAHk-=wh-bfDr-YjE2H1tjEe1y1Z5y5hzL9taowt9N6sxi28oqA@mail.gmail.com>
 <20261222-uferbereich-unfug-teilgebiet-3b0a6492863d@brauner>
 <CAHk-=wiEOuTBQX4M4jYmsjbGV11bzbiwyAMK6oDTksWMqPmDMQ@mail.gmail.com>
 <20261222-branche-moment-murmeltier-325c4c1b084c@brauner>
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
In-Reply-To: <20261222-branche-moment-murmeltier-325c4c1b084c@brauner>

On Tue, Dec 22, 2026 at 10:24:26AM +0100, Christian Brauner wrote:
> On Tue, Dec 22, 2026 at 12:15:59AM -0800, Linus Torvalds wrote:
> > On Mon, 21 Dec 2026 at 21:35, Christian Brauner <brauner@kernel.org> wrote:
> > >
> > > >
> > > > And it really does no such thing. People still update the count
> > > > normally, it's just that they will then pause and wait for the lock to
> > > > be released.
> > >
> > > Agreed. The whole point of my idea is that the number isn't frozen at
> > > all so this is cheap af
> > 
> > Exactly. I like the shape of the code, but I really really think the
> > naming and the documentation is not even misleading - it's actively
> > lying.
> 
> Ok ok. I'll think about the naming and get you a new version of that
> particular patch.

So I know you hate patch bombs so here's a tree:

https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git/log/?h=work.dentry.atomic

and I tried my best to improve the naming. I had like 10 versions.
So if you have any good naming ideas, please let me know.

> > So the next test should probably be "are the lot bits still nonzero?
> > Then the decrement did nothing special and we never take the lock and
> > we just return and it was all still the fast path"
> 
> I think that's a pretty nifty addition. Thanks! I have a formal model
> for this so I can stuff that into it and also run the perf and stress
> tests.

So that worked out very nicely indeed. Thanks again!

> > So I think this does look very promising, and I think your performance
> > numbers are very interesting and probably real, but this just needs to
> 
> Great. The whole benchmark suite has run for multiple days across
> multiple architectures and cpu generations (on big machines).

fwiw https://github.com/brauner/kernel-bench/tree/main/dcache
