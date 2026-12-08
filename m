Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731744;
	b=x1bZuxcCBdwGrI10JU+PUjC9OAfKBSg4Rvq93wDeT8E7B3AqvW77mFgSVIlHdo+Cd1QJ
	 rrCZhncm/Gtst+A0iJIpUvPO8gAhwHcMPaCyQNl6rRxK5B+zH6k0UasU4y+j1WDKyHDhI
	 dmqT7u06vufDdTkIhydRirrxVyVzDAt4tKpzTjV/+CV7Cup8g+ITPhqXH9p7t3tSgISYM
	 xzeJjcjv/gz1LZ2b39vIfjDaOliiGERVvEB6vOVOSUsNzgo99uMcxS4Sv9ZT1U+2CFR83
	 qSw2/SwR6UGaWhFHk5vu8JP9i2QY4xdct0lXmefWF3zauC9uOkElhBBgymgvIoFpypQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731744;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=img8ykixotTjV3CDql5p5Vokbu0l5FQ7amNTmboKVy4=;
	b=kCtVVSUuY232u+YRa7qxT3tAA9wfeVBKvuyNsJ3CBKchrwaiHRtL9sCibzfmT+OsEk1y
	 WSPA8gJalvaLZAVkprYCthxyRAsbhbfagtQB9yvZYqxm9Bo0OA2O45NX41YqOlIWeywq2
	 vK1/CjBHalmxWGxk3RDMTuugSIKxhbB8cMHH96oj+ni8yktSBULp9Pjlbo7m8KByQdhju
	 WOZATmbGHq9OPQEYtkgZ4/p4SxJZxhU85wvkpP0Qin8tXCpPBqKxshlfaTWUbelyaW+3k
	 V/hTwsaSW/rlXha/uvXxwRgIliCntoEGhKB8O35iXyCyw2ER2HKpbrO8JUeA+9eO+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XbQ9Mr/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8643C606A691;
	Tue,  8 Dec 2026 12:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XbQ9Mr/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D77451F0092B;
	Tue,  8 Dec 2026 12:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731744;
	bh=img8ykixotTjV3CDql5p5Vokbu0l5FQ7amNTmboKVy4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XbQ9Mr/JBcX+CA0wf6pW9sZ4k20maTOdKfTGm54qpJnhje4fLMb2wTcAI4X7GVLT0
	 Noh5nh8QjpEGDHI0swU0HusgxQSF7aU9HAkkdDapzGtVyBD9Iy8yJFJXntBl45ab4y
	 IsJcjp3kPM9Z41GCNnhtdXULD3gqWakY9iVbAIdqXEG5WbGfe2md2n+nx4QUjCdCrz
	 6WI8gKTVTySlVatbxLTVv8DKz1ElwsrcKgMhYR3ZfSauw5Fyeqw8Fn+JDKnkJysPKu
	 CAtZoPcyeUPuNrnMiE3tIXconjwebhx8P9MHW4bvX81oY/nBQARVFCdo9jeUKe9tU7
	 utW8d+Cyby/lA==
Date: Tue, 8 Dec 2026 13:08:59 +0100
From: Christian Brauner <brauner@kernel.org>
To: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
Cc: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>, stable@vger.kernel.org, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, Lee Seong Hyeon <ihopenre@gmail.com>, 
	Oleg Nesterov <oleg@redhat.com>, linux-kernel@vger.kernel.org, Jann Horn <jannh@google.com>
Subject: Re: [PATCH v2 1/4] landlock: don't sleep uninterruptibly in the
 TSYNC task work
Message-ID: <20261208-baurecht-gentherapie-atheismus-b1946a816e90@brauner>
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
 <20261207-work-landlock-tsync-v2-1-c81abb696388@kernel.org>
 <20261207.poc0IaL1Johp@digikod.net>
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
In-Reply-To: <20261207.poc0IaL1Johp@digikod.net>

On Mon, Dec 07, 2026 at 05:00:28PM +0100, Mickaël Salaün wrote:
> Thanks for these patches, they look good.
> 
> On Mon, Dec 07, 2026 at 03:09:34PM +0100, Christian Brauner wrote:
> > Once a sibling prepared its credentials in restrict_one_thread() it
> > waits for the calling thread to tell it to commit or abort and it does
> > so in TASK_UNINTERRUPTIBLE. But the calling thread only gets there once
> > every other sibling prepared as well. A single sibling that sleeps in
> > vfork() keeps all of them waiting for as long as the vfork() child
> > likes.
> > 
> > The hung task detector reports TASK_UNINTERRUPTIBLE tasks that weren't
> > scheduled for hung_task_timeout_secs. So an unprivileged task can
> > produce hung task warnings at will and panic the machine if
> > kernel.hung_task_panic is set:
> > 
> >   INFO: task P-S1:183 blocked for more than 5 seconds.
> >   Call Trace:
> >    <TASK>
> >    __schedule+0x1694/0x4b10
> >    schedule+0xe0/0x2e0
> >    schedule_timeout+0x1ab/0x290
> >    wait_for_completion+0x199/0x3b0
> >    restrict_one_thread_callback+0x451/0xab0
> >    task_work_run+0x12c/0x240
> >    get_signal+0x1ab/0x1e80
> >    arch_do_signal_or_restart+0xc8/0x700
> >    exit_to_user_mode_loop+0xd8/0x560
> >    do_syscall_64+0x412/0x600
> >    entry_SYSCALL_64_after_hwframe+0x77/0x7f
> > 
> > Wait killably instead. A fatal signal kills the calling thread as well
> > but the sibling can't just abort its credentials and bail. The calling
> > thread wouldn't notice and would still commit everyone else. So let the
> > calling thread record its decision in preparation_error before it tells
> > the siblings and never change preparation_error once it's set. A killed
> > sibling then aborts the whole operation unless the calling thread
> > already decided to commit. In that case it commits as well.
> > 
> > Fixes: 42fc7e6543f6 ("landlock: Multithreading support for landlock_restrict_self()")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> > ---
> >  security/landlock/tsync.c | 43 ++++++++++++++++++++++++++++---------------
> >  1 file changed, 28 insertions(+), 15 deletions(-)
> > 
> > diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
> > index cfa73a2a67ca..948acf679b70 100644
> > --- a/security/landlock/tsync.c
> > +++ b/security/landlock/tsync.c
> > @@ -36,7 +36,11 @@ struct tsync_shared_context {
> >  	/* True if sibling tasks need to set the no_new_privs flag. */
> >  	bool set_no_new_privs;
> >  
> > -	/* An error encountered in preparation step, or 0. */
> > +	/*
> > +	 * 0 until the operation is decided, then either TSYNC_COMMIT or the
> > +	 * first error that a sibling or the calling thread ran into.  It is
> > +	 * only ever changed from 0, so whoever gets there first decides.
> > +	 */
> >  	atomic_t preparation_error;
> >  
> >  	/*
> > @@ -59,6 +63,9 @@ struct tsync_shared_context {
> >  	struct completion all_finished;
> >  };
> >  
> > +/* The calling thread decided to commit, see tsync_shared_context. */
> > +#define TSYNC_COMMIT 1
> > +
> >  struct tsync_work {
> >  	struct callback_head work;
> >  	struct task_struct *task;
> > @@ -83,7 +90,6 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
> >  {
> >  	const struct landlock_domain *new_dom =
> >  		landlock_cred(ctx->new_cred)->domain;
> > -	int err;
> >  	struct cred *cred = NULL;
> >  
> >  	if (current_cred() == ctx->old_cred) {
> > @@ -105,7 +111,7 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
> >  		cred = prepare_creds();
> >  
> >  		if (!cred) {
> > -			atomic_set(&ctx->preparation_error, -ENOMEM);
> > +			atomic_cmpxchg(&ctx->preparation_error, 0, -ENOMEM);
> >  
> >  			/*
> >  			 * Even on error, we need to adhere to the protocol and
> > @@ -129,14 +135,18 @@ static void restrict_one_thread(struct tsync_shared_context *ctx)
> >  		complete_all(&ctx->all_prepared);
> >  
> >  	/*
> > -	 * Wait for signal from calling thread that it's safe to read the
> > -	 * preparation error now and we are ready to commit (or abort).
> > +	 * Wait for the calling thread to decide whether we commit or abort.
> > +	 *
> > +	 * A sibling that doesn't get to run its task work holds this up for
> > +	 * as long as it likes, so don't sleep uninterruptibly.  A fatal signal
> > +	 * kills the calling thread as well, so abort the whole operation
> > +	 * unless the calling thread already decided to commit it.
> >  	 */
> > -	wait_for_completion(&ctx->ready_to_commit);
> > +	if (wait_for_completion_killable(&ctx->ready_to_commit))
> > +		atomic_cmpxchg(&ctx->preparation_error, 0, -ERESTARTNOINTR);
> 
> What about using TASK_IDLE for the sibling's decision wait, as in patch
> 2 for the caller's final drain?
> 
>   wait_for_completion_state(&ctx->ready_to_commit, TASK_IDLE);

Yes, done in v3.
