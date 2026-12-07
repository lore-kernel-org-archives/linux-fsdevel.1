Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612492;
	b=bY8fpmKo0HMabS0byn2w6p1wUjiQO9Fu6ibPIJbvWvf/4gb6iG5NnKd92mT9GJ1ziKXB
	 zYpeEK/PTJXZCTvtNtx+5nF4Hzq5/NcWKOrFSg+VkUQdks3h4Prr7YdNxEs7iJpiXpZyo
	 0/izvpmYm0CwahB6TlqTSmcAo7AGWRarQMt/eM6HxmLtJ/4haqh0nX7tjC86YHwMM9V9X
	 GhLkhmG2Tlk6n/8cYogl4NsQ1NYNsHVJsZiNAe7KgOGJAdq8z/psic39kQYrvcKiOwrzY
	 NCAuEa4UDwGeqY+l0k++FmjqVQKNYaKHaLzAMpKLRf6gyA3EsZmt2oEGSZt9xTqgmlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612492;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=xE7jgL+Zs2G5Ybylq/ji22AOB0dnkfsrb1Fw5He0gvc=;
	b=aWlO2L25C3qLs/AAe/aQlxahCon+8pXeIqso6KVvsJk1WcfxlAZ3WjRFOEm0pEoZWbKm
	 KIh5vW7ZpZIUVuEnKwH6ydr3rwevtMlsoZJxcgWZ/UrXT67HdUiuWYeZ85409r0K8CgZE
	 hScea0chlpCnwMtrOq5n5Rqox+XVh5LYWln5vZfxtZPYY2ay5EOCRdY177uI6bgDS+s04
	 kwNETTSrA/MMTYIJhF0tlqYUke/BlXzPCfmphIFqA98k4P/Kkn/VUf8waTB3hISSXqzfg
	 ++uBFuZkgnXkuYr5wsnyk7mVS2DjNyGfCTwjiyHWFsQQae8dPBWhN2pz+CkcVAIva4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M++/lalf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D64D8606A334;
	Mon,  7 Dec 2026 03:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M++/lalf
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2950F1F00936;
	Mon,  7 Dec 2026 03:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796612492;
	bh=xE7jgL+Zs2G5Ybylq/ji22AOB0dnkfsrb1Fw5He0gvc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M++/lalfaj9NJ3biclUjg0056WsPVOQ0Ymp/vge0Umdn7mEr7voPdajMLiGMkbjcg
	 bu2ovrqagya8WoV40avHW2VrR13iHvyUS5QIqzXni9UoFVkdMofDiCWyt7UTGWEGOv
	 ZrqtgP3e9cf/3S9Z1MZCk+YxlFdTm7wqr1CvH6j4rauIYIHK09vXkd369SNFsO3nKg
	 3Z63rVCByYBH/tOt8aYUBxOgfJR61IAlN4v9JTwUcxPC4VxWeN/P6kXEzDs5nGGpjY
	 mtSAi4iO/gPsO2MfLGJnvOUDF1+9phFoHwfbrgV2GmqShOkgwhCMbSfo73Vcb6nRrC
	 0iiMl56y8tkjw==
Date: Mon, 7 Dec 2026 05:01:29 +0200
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
Message-ID: <axYhibfnX8BV-0ZR@kernel.org>
References: <20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com>
 <20261105-b4-cells-v3-40-bc9095937a84@toxicpanda.com>
 <axYge9SX8wyIr1Bn@kernel.org>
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
In-Reply-To: <axYge9SX8wyIr1Bn@kernel.org>

On Mon, Dec 07, 2026 at 04:57:04AM +0200, Jarkko Sakkinen wrote:
> On Thu, Nov 05, 2026 at 03:02:32PM +0000, Josef Bacik wrote:
> > Do for tasks what fsopen() did for mounts. pidfd_open() with PIDFD_EMPTY
> > returns a pidfd that has no task yet. The caller then describes the task
> > and starts it.
> > 
> > It is an ordinary pidfd, for a struct pid that has no task and no numbers.
> > Everything that takes a pidfd already handles a pidfd without a task: it
> > returns ESRCH, or ECHILD in the case of waitid(). Once the task exists it
> > is still the same pidfd on the same inode, and pidfd_open() on the pid of
> > the task finds that inode.
> > 
> > pidfs itself needs changes, because it takes a missing task to mean that
> > the task has exited. Teach it the difference between "no task yet" and "no
> > task any more" in three places:
> > 
> >   - poll() must not report an exit.
> >   - PIDFD_GET_INFO has no exit status to report.
> >   - fdinfo shows "Pid: 0" instead of -1.
> > 
> > The namespace ioctls already return ESRCH, and a struct pid without
> > numbers cannot be found by file handle.
> > 
> > Nothing is reserved ahead of time. The struct pid gets its numbers when
> > the task is created. So the task that is started first becomes the init of
> > its pid namespace, an empty pidfd that is closed leaves nothing behind,
> > and one that is never started does not keep zap_pid_ns_processes()
> > waiting.
> > 
> > The size of a struct pid depends on the level of its pid namespace, so the
> > namespace must be known when the pidfd is created. With PIDFD_EMPTY the
> > first argument of pidfd_open() is therefore a cellfd instead of a pid.
> > Such a task would be useful outside of a cell as well. That is not
> > implemented, and -EBADF in place of the cellfd is reserved for it.
> > 
> > The configuration is attached to the file. So only the file that
> > pidfd_open() returned can be used to configure the task, no matter who
> > else can open a pidfd for it.
> > 
> > Signed-off-by: Josef Bacik <josef@toxicpanda.com>
> 
> Since the argument is that this ought to be better launch path than
> clone3(), I tested the theory, and with some tweaking got a working PoC
> with patches from this patch up until this patch. I'm for the best
> sauce. mainly.
> 
> It's also worth of mentioning that up to this patch every patch is
> somewhat clean and only fraction of total patch set LOC has been
> accumulated. Since this at the half-way, just by experience something is
> probably going "more right" up until this patch and "more wrong" after
> this. Looking into what accumulates complexity would be worth looking
> into (side-note).
> 
> Also doing LSM hooks would make sense because thinking those through
> might reveal some unneeded complexity. They are a good test case
> for that. Generally we don't know "what this is" because there is
> "too much" so heavy hammering is better IMHO than fixing issues
> nitpicked ATM. I mean that way we can also see the good parts
> better.
> 
> So here's how I understand this.
> 
> PIDNS_EMPTY is only a namespace primitive. An empty PID namespace fd
> plus setns() and fork could replace CLONE_INTO_RUNFD for PID placement
> alone, but it still needs a process-creation call and doesn’t put the
> child into the rest of the run or give it the prepared root.
> 
> I.e. however you turn this around you either need clone3() patching, or
> completely new type of objects.
> 
> What runfd() is as an abstraction is really a managed clone3()
> abstraction with allow-list shared namespaces with the hst i.e., it does
> not try to do much more than wrap that execution life-cycle. That's
> exactly its scope.
> 
> My current believe is that this from "container to run" shift of the
> perspective is also the right pick, and yeah, SGX affects a lot
> what has drive to that design (like pre- and post-ENCLS[EINIT]).
> 
> What I don't know is that the right sauce, and even am I right at
> all in the end of the day. Presuming I have some right angle, I'm
> trying to understand at least:
> 
> 1. Would there be hypothetical combination of e.g. runfd() and
>    PIDNS_EMPTY combination that would make sense? It's an
>    interesting feature but not ATM piece in my puzzle.
>    This bothers me.
> 2. I'm not sure if it is the case already but I think it would
>    make sense to reorganize series so that anything generically
>    applicable is at the bottom and anything main beef specific
>    at the top.
> 
> I mean even in my current series I've done only 50% of the all work,
> and this is probably a long walk exercise, so I at least don't mind
> where the pieces come from as long as they are right pieces.
> 
> I'm happy to review this series in next iterations so that the
> actual problem gets solved. I don't mind if I have my own ongoing.
> For the next iteration in runfd(), I'll include extensive data sheet
> type documentation of assumptions, states and stuff like that
> when it comes to clone3() and other syscalls, which might be
> some reflection point also for this series.

It is good to mention that NS_SET_IDMAP ioctl is completely
runfd-independent part of the series I have.


Br, Jarkko
