Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972131;
	b=MYDvgnxq4yWCi2tUWO4p7ujp7tiFE10YvKr+jpetmcjdTGa4NG/yoTaOG7qGBYUFTqe3
	 OqryDsVzFaiLcODUofJQI1xzmHaRqePx0RSAJvw0AGPbKNcUPXgOjGEWOMIAk5e1KeDRi
	 NXRhqyGI7YcCYBvWPR1huFMUYOLwyaP8KIMNMwVnxfRKqpGUOpuYKEXnZJTcBv/iu0xMd
	 kQL/MJnkHvCMdzTHsKr34AJFm3BSruGCKvN1j5vo0S/H2AzPCQb/Bi34UmHJJ/pZL0NGx
	 msyHTgHalAuM7/l7rOn3JWwU6bKvjcDlyf9rVjuhxEf3M95xpqBD20B0x/vRfqtReog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972131;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xMQ7nHzpPCjptCmdF3LCTrn22qKtrJKqtN/WsQIGHLE=;
	b=biDUSlCGxYLYv94JVxxwwzJowXy8+JA444A5iEGJ6v0E86dZYwfomla8f0AdbayUzHhv
	 rTQDrtYaz36pty7etQ6oksIZz8YIulKKvqpVWWur2T8e/ZIajMF/lt7pVqbKl6gYCdHBz
	 aFj2ukhTF4wdn0ZgwS6WzGCPwVcQPUFc7atTeVOzLbfKOiWv76cclmjAO9LAXqxF7aWcN
	 YPTHX7Jj1GJYqErQT+rMWxnYeCl2VGgAyMt39RfC60ih+0Eot2koCisntaSuo8MSzK7cJ
	 2BFNkmrhX9NsPXGJwkNqHjF9ChgEEAi4Li+qzwVcGzwoAxi7a6a9XK6Rhzg8th4hTuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObZRalu5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F97606A333
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 20:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObZRalu5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7E141F000D9;
	Tue, 22 Dec 2026 20:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972131;
	bh=xMQ7nHzpPCjptCmdF3LCTrn22qKtrJKqtN/WsQIGHLE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ObZRalu5KY0MzeUWM5o8nvTbflvKcqzr1tfu+I99X/ssyEKokbs9txBiQsnqctlrI
	 QyBU/axcYzaIGJTQMTpW6wAo/xoTtGv/hEonhGGQixYBrfh/yndRwCWAuBT1EdsI6E
	 AHCBe7OPqGjwO7x6seF24Lsaj+3sIo4Ufz5J/0ZGuqd+Rzu9UHjxBDg0rRQ27leWGh
	 gYctVhK8p2EeU5WRY3vlDj89gyRPSAuRFkSnw0O8Q7aOW7PNyGa9ExNJfH9IYPaGC5
	 zatZN2V65tqcduCawU+d9X9br3sqhS5pgqxloApYWaiBgewBFDNLS1mV9UFvXVcCOR
	 i1h0CtMGGkYzQ==
Date: Tue, 22 Dec 2026 21:42:06 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>
Subject: Re: [PATCH RFC 00/30] dcache: scale the reference count
Message-ID: <20261222-optisch-erbrechen-sprung-8b7036856bdf@brauner>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
 <CAHk-=wh-bfDr-YjE2H1tjEe1y1Z5y5hzL9taowt9N6sxi28oqA@mail.gmail.com>
 <20261222-uferbereich-unfug-teilgebiet-3b0a6492863d@brauner>
 <CAHk-=wiEOuTBQX4M4jYmsjbGV11bzbiwyAMK6oDTksWMqPmDMQ@mail.gmail.com>
 <20261222-branche-moment-murmeltier-325c4c1b084c@brauner>
 <20261222-damen-elend-holst-8ce5777f632a@brauner>
 <CAHk-=wizSXisNxHu2qGRdjRPpCDM6kvUG2sxBWpbTXZkZLvJ0w@mail.gmail.com>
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
In-Reply-To: <CAHk-=wizSXisNxHu2qGRdjRPpCDM6kvUG2sxBWpbTXZkZLvJ0w@mail.gmail.com>

On Tue, Dec 22, 2026 at 09:08:22AM -0800, Linus Torvalds wrote:
> On Tue, 22 Dec 2026 at 08:39, Christian Brauner <brauner@kernel.org> wrote:
> >
> > So I know you hate patch bombs so here's a tree:
> >
> > https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git/log/?h=work.dentry.atomic
> 
> Yeah, that is easier on me. But I'm in my merge hell right now and am
> trying to get through the bulk of things before family xmas really
> starts for us here, so I'm giving it a quick once-over.

Right, enjoy the holidays! Thanks for taking a look. I think this is
good.

> The naming looks fine.
> 
> But I think d_set_need_lock_if_idle() is odd.
> 
> Isn't that literally just a bad way to write
> 
>         return atomic_long_cmpxchg(&count, 0, D_COUNT_NEED_LOCK);

Yes, totally legitimate point. My thinking was that using _fetch_or()
would make it obvious that we basically flag the dentry but I think
yours is clearer. I switched to that. Thanks!
