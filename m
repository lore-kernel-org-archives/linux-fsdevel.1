Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613130;
	b=L6e3DsX1ZmTNIQexH7MxG38wAu4CAlipjaAM6FDXFQ7t0iGguTBkWY19qlxc8pl9R5yN
	 HVu19kdXuIMaH17N5n9VN6c5H6w0vr6y2SfOcY9UzdpPm2E92Pe/FarjAPPCmCOPvykqx
	 WK4l0N4hObaxulllu7Y5uh5VtR2Mzwr8vUUM61v42JVxqCS2NM2DVbxsH7767UFeMgD5x
	 hemaKYETgvONgFM/+iCnr9GaDM79+K9+ffmvQMfYyzCd5a4vcNU4cXGCektgZptKVBeN2
	 YFDspDZihBGsJPN/Gb9jS45zHTBU2wWVogE9wm92veouTGF+D25okCxuZZz27ZeXTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613130;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+XKUSyaLtpFbsGFo7xIPV9+dqNSmcwRssyGy3WxuhFQ=;
	b=wM/wgCYEkTlUtjvx+kGyTmp5R9c0wXN0125qoYY9FTjBIdvm7jRejeBfviJO1THSlXa3
	 FVyuC/wzYbVEWWH1FG+/kKU4AhoZF06ANZ7jY9QNemUHDD8FlFRQAdTwH6Nnr6grnxELP
	 33RqiJ7B0smcxONevqs6rdB1+byrQIL/mhkAWEiNYSHHSZke1+fjjbVFGJu1794ICoyNG
	 ZiVqziHo7Q5h7VFEIOTMxGJwBRhHWbNueHf6+6nPOCGXk5xzkaWKp1CVbzj5qSm4OVzLG
	 kSzEP9u9AuYmpnpxaleqdW9PW07/1iveYpCdnJqnf75f42bhVaRGtQudfqhxrmSFWWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTAutibR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A0221606A31F;
	Mon,  7 Dec 2026 03:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTAutibR
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A91FF1F00936;
	Mon,  7 Dec 2026 03:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613130;
	bh=+XKUSyaLtpFbsGFo7xIPV9+dqNSmcwRssyGy3WxuhFQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZTAutibRbRYW+xGajvpO/wzJvkWsgwmhiqFKb64geqbBU5+Ya9U1GBcpOTDsGobCf
	 pDJ2gLZaaHdI7dSgh2BPet8HGN/++VFNAvdcOszhQwZ2/AJLhffoVwd/sEoxGCnVUA
	 Z2B/v81szxzWbjDQng23e4fm+ifx5UyJVJF6FKH/sARP5tgGbT5XmGCmRAi/O7RXdM
	 SAw7aFUjLSMXYO2Dy111cnPuaSDMd+igF/0jh0xvlLoCaEmgo0MqeFSWjmmkLevnDS
	 gOxAD45Lnk7va54o4BtQ56+/68MUlP5OcaEp5EVIoUiebLvaAxr9yhQUnWvrkyipax
	 zOslw/NZiT/jg==
Date: Mon, 7 Dec 2026 05:12:06 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Christian Brauner <brauner@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	Andrew Halaney <andrew@amutable.com>,
	Jeremy Bingham <jbingham@gmail.com>,
	Tahera Fahimi <taherafahimi@linux.microsoft.com>,
	Serge Hallyn <sergeh@kernel.org>, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v3 40/90] pidfd: add PIDFD_EMPTY
Message-ID: <axYkBr5_8Zuuj2qe@kernel.org>
References: <20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com>
 <20261105-b4-cells-v3-40-bc9095937a84@toxicpanda.com>
 <axYge9SX8wyIr1Bn@kernel.org>
 <axYhibfnX8BV-0ZR@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <axYhibfnX8BV-0ZR@kernel.org>

On Mon, Dec 07, 2026 at 05:01:33AM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 04:57:04AM +0200, Jarkko Sakkinen wrote:
> > On Thu, Nov 05, 2026 at 03:02:32PM +0000, Josef Bacik wrote:
> > > Do for tasks what fsopen() did for mounts. pidfd_open() with PIDFD_EMPTY
> > > returns a pidfd that has no task yet. The caller then describes the task
> > > and starts it.
> > > 
> > > It is an ordinary pidfd, for a struct pid that has no task and no numbers.
> > > Everything that takes a pidfd already handles a pidfd without a task: it
> > > returns ESRCH, or ECHILD in the case of waitid(). Once the task exists it
> > > is still the same pidfd on the same inode, and pidfd_open() on the pid of
> > > the task finds that inode.
> > > 
> > > pidfs itself needs changes, because it takes a missing task to mean that
> > > the task has exited. Teach it the difference between "no task yet" and "no
> > > task any more" in three places:
> > > 
> > >   - poll() must not report an exit.
> > >   - PIDFD_GET_INFO has no exit status to report.
> > >   - fdinfo shows "Pid: 0" instead of -1.
> > > 
> > > The namespace ioctls already return ESRCH, and a struct pid without
> > > numbers cannot be found by file handle.
> > > 
> > > Nothing is reserved ahead of time. The struct pid gets its numbers when
> > > the task is created. So the task that is started first becomes the init of
> > > its pid namespace, an empty pidfd that is closed leaves nothing behind,
> > > and one that is never started does not keep zap_pid_ns_processes()
> > > waiting.
> > > 
> > > The size of a struct pid depends on the level of its pid namespace, so the
> > > namespace must be known when the pidfd is created. With PIDFD_EMPTY the
> > > first argument of pidfd_open() is therefore a cellfd instead of a pid.
> > > Such a task would be useful outside of a cell as well. That is not
> > > implemented, and -EBADF in place of the cellfd is reserved for it.
> > > 
> > > The configuration is attached to the file. So only the file that
> > > pidfd_open() returned can be used to configure the task, no matter who
> > > else can open a pidfd for it.
> > > 
> > > Signed-off-by: Josef Bacik <josef@toxicpanda.com>
> > 
> > Since the argument is that this ought to be better launch path than
> > clone3(), I tested the theory, and with some tweaking got a working PoC
> > with patches from this patch up until this patch. I'm for the best
> > sauce. mainly.
> > 
> > It's also worth of mentioning that up to this patch every patch is
> > somewhat clean and only fraction of total patch set LOC has been
> > accumulated. Since this at the half-way, just by experience something is
> > probably going "more right" up until this patch and "more wrong" after
> > this. Looking into what accumulates complexity would be worth looking
> > into (side-note).
> > 
> > Also doing LSM hooks would make sense because thinking those through
> > might reveal some unneeded complexity. They are a good test case
> > for that. Generally we don't know "what this is" because there is
> > "too much" so heavy hammering is better IMHO than fixing issues
> > nitpicked ATM. I mean that way we can also see the good parts
> > better.
> > 
> > So here's how I understand this.
> > 
> > PIDNS_EMPTY is only a namespace primitive. An empty PID namespace fd
> > plus setns() and fork could replace CLONE_INTO_RUNFD for PID placement
> > alone, but it still needs a process-creation call and doesn’t put the
> > child into the rest of the run or give it the prepared root.
> > 
> > I.e. however you turn this around you either need clone3() patching, or
> > completely new type of objects.
> > 
> > What runfd() is as an abstraction is really a managed clone3()
> > abstraction with allow-list shared namespaces with the hst i.e., it does
> > not try to do much more than wrap that execution life-cycle. That's
> > exactly its scope.
> > 
> > My current believe is that this from "container to run" shift of the
> > perspective is also the right pick, and yeah, SGX affects a lot
> > what has drive to that design (like pre- and post-ENCLS[EINIT]).
> > 
> > What I don't know is that the right sauce, and even am I right at
> > all in the end of the day. Presuming I have some right angle, I'm
> > trying to understand at least:
> > 
> > 1. Would there be hypothetical combination of e.g. runfd() and
> >    PIDNS_EMPTY combination that would make sense? It's an
> >    interesting feature but not ATM piece in my puzzle.
> >    This bothers me.
> > 2. I'm not sure if it is the case already but I think it would
> >    make sense to reorganize series so that anything generically
> >    applicable is at the bottom and anything main beef specific
> >    at the top.
> > 
> > I mean even in my current series I've done only 50% of the all work,
> > and this is probably a long walk exercise, so I at least don't mind
> > where the pieces come from as long as they are right pieces.
> > 
> > I'm happy to review this series in next iterations so that the
> > actual problem gets solved. I don't mind if I have my own ongoing.
> > For the next iteration in runfd(), I'll include extensive data sheet
> > type documentation of assumptions, states and stuff like that
> > when it comes to clone3() and other syscalls, which might be
> > some reflection point also for this series.
> 
> It is good to mention that NS_SET_IDMAP ioctl is completely
> runfd-independent part of the series I have.

E.g., perhaps the right solution is to have something more
"atom" like runfd() for doing sufficiently good job with
legacy software using namespaces.

And complement that with something like Cells using something
like runfd() as part of the overall solution providing
extended capabilities for non-legacy software.

And perhaps this where my clone3()-only and PIDNS_EMPTY meet
up... Something like this rolls in my head but don't have any
clear thoughts for the time being.

I don't know at this point.

Br, Jarkko
