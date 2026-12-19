Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713899;
	b=Lc9ePdePNjxgbel1UjoEifxgws+kcJOLQyRlu32sWxoyK4SLl6zXXvcNzoFQae0G25nI
	 V6uw8KisRhdahOIf4DoBRo09WOlkgeyzL634U1IDG0IzOteCq4uH79CHBKr/b2R1E3w1M
	 KmcarnKbZk54WIuP+UWZ/JLFksU+EJydyIPlVeV6ZTtnUkocgmLhqzZ12Bpzp4fhCiJWB
	 Eq7VqNCwLFJE/dNQ1cqnfthqYg7syrZXc4ogeW1q4e1sjdoYDKqYYxgws4/zjugBCpS/n
	 le+SpOgdan8daOhzDPHlPbjD0oBGgoK9JC7VT2d3ejqC5+gjn5FAS++JkE36nlSTjeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=MQdGBVwF/35acPU8zpOXtPFgt4sgBbITs/MOGuIzmOQ=;
	b=awBOOSoVkERxkIM0H0zOSZ44l81oz1kZ56PhgBBa13lgmuYdbfoBCXHsGziLzlRVEj70
	 S6gBwK3fHbR61szqdvzQiQSlBJZ78Ih+wBFkZyEV70hyuM2Bl1uNAdUrhom39xVVXLyGj
	 YbAMncS/xyyLXGp7k0pd98VK8KGbfxq7lMPumLSuagCeuajUbn+4URO+/CniiRvZWZmeA
	 EJeAsR3Qm3ldoIG3L3kUpyyxEcA+r2QhLHeR9Kuvr8jDMQEZY25I375FPCUmDsDTt0KN9
	 lld51xZbhgUOulu/b7VrBJmSaf+ngKLsngeWgm7vMbwT8iy7GlGIFXBbR8xH/iVpQnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=q1up7koN;
	arc=none smtp.remote-ip=83.166.143.173
Received: from smtp-8fad.mail.infomaniak.ch (smtp-8fad.mail.infomaniak.ch [83.166.143.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DE7606A32F
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 20:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DE7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=q1up7koN
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch [10.7.10.107])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jsH0x6Z7Wz3L5j;
	Sat, 19 Dec 2026 21:58:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797713889;
	bh=MQdGBVwF/35acPU8zpOXtPFgt4sgBbITs/MOGuIzmOQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=q1up7koNeIiBJzKRFonHiYdfs597sdUppGCLcbB2IUVI2yvewdhA1bCs9iaI+yPXp
	 M4ZFpOlLjjfZdzypdQNKs+UrxlM6PGKdccb8gmXRSuRjvzGgIdZpxUKQQiTCLyIqRG
	 v3HrllUUe8PfX8uBQMje9qbPztYcNv4x9rOQSKGs=
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jsH0w3Pkrz9py;
	Sat, 19 Dec 2026 21:58:08 +0100 (CET)
Date: Sat, 19 Dec 2026 21:58:03 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: Christian Brauner <brauner@kernel.org>, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>, stable@vger.kernel.org, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, Lee Seong Hyeon <ihopenre@gmail.com>, 
	Oleg Nesterov <oleg@redhat.com>, Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/4] landlock: serialize TSYNC without exec_update_lock
Message-ID: <20261219.eehevae7tieT@digikod.net>
References: <20261208-work-landlock-tsync-v3-0-1ae3f5699eff@kernel.org>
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
In-Reply-To: <20261208-work-landlock-tsync-v3-0-1ae3f5699eff@kernel.org>
X-Infomaniak-Routing: alpha

Looks good to me, thanks Christian!  It's been in linux-next since last
week (I just noticed this email was still in my draft, forgot to send
it).

I noticed these patches are also in your kernel-7.5.misc branch (also in
linux-next), please remove these patches, they will be part of my PR.

Regards,
 Mickaël

On Tue, Dec 08, 2026 at 01:04:26PM +0100, Christian Brauner wrote:
> Landlock's TSYNC holds exec_update_lock for writing until every sibling
> thread ran its task work. That can take forever and in the meantime
> every reader of exec_update_lock blocks. The current implementation
> is suboptimal and so is the other proposal as Linus pointed out.
> 
> So here's another option. The loser doesn't have to spin. TWA_SIGNAL
> wakes TASK_INTERRUPTIBLE sleepers and signal_pending() reports
> TIF_NOTIFY_SIGNAL. So the loser can sleep interruptibly and get kicked
> out once to run the winner's task work and then go back to sleep until
> the winner is done. That's no different from an execve() that gets
> interrupted in prepare_bprm_creds().
> 
> The whole serialization mechanism doesn't need to be visible outside of
> Landlock. The TSYNC operations in flight are tracked in a small
> hashtable keyed by the signal_struct. The entry lives on the caller's
> stack so there's nothing to allocate.
> 
> I started with the hashed waitqueue Linus suggested. It works but
> thread groups that share a bucket walk each other's losers on every
> wakeup. So the losers queue up on the operation itself and when it ends
> the first one is handed the rest of the queue.
> 
> I looked at cred_guard_mutex as well. It works but ptrace_attach() takes
> it. So strace -p and friends would wait for a TSYNC that may never
> finish and a debugger that stopped one sibling before attaching to the
> caller deadlocks. And seccomp takes it killably for its own TSYNC so a
> sibling doing that would never run Landlock's task work. So no.
> 
> While looking at this I noticed that the siblings wait for the commit in
> TASK_UNINTERRUPTIBLE. That trips the hung task detector as soon as a
> sibling sits in vfork() for long enough. An interrupted caller that has
> to wait for siblings that already dequeued their task work does the
> same. I'm fixing both while at it. There's also a selftest with a
> sibling in vfork().
> 
> So I've tested this with lockdep and KASAN kernels against
> (1) mainline
> (2) the other proposal
> (3) a cred_guard_mutex variant
> 
>                                 |    base     |    v3    | cred_guard_mutex |  This Series    |
> --------------------------------|-------------|----------|------------------|-----------------|
>  root's /proc/<pid>/stat,       |             |          |                  |                 |
>  pidfd_getfd, process_vm_readv  | block 4.5 s | <=0.3 ms | <=0.3 ms         | <=0.3 ms        |
>  during a 5 s TSYNC             |             |          |                  |                 |
> --------------------------------|-------------|----------|------------------|-----------------|
>  TSYNC while kcmp+userfaultfd   | spins, 2.7  | 0.1 ms   | 0.1 ms           | 0.1 ms          |
>  holds the lock 3 s             | s CPU       |          |                  |                 |
> --------------------------------|-------------|----------|------------------|-----------------|
>  realtime loser, default fair   | ~950 ms     |          |                  |                 |
>  server                         | spin per    | same     | sleeps           | sleeps          |
>                                 | round       |          |                  |                 |
> --------------------------------|-------------|----------|------------------|-----------------|
>  realtime loser, fair server    | livelock    | livelock | completes        | completes       |
>  off                            |             |          |                  |                 |
> --------------------------------|-------------|----------|------------------|-----------------|
>  hung-task reports              | yes         | yes      | yes              | none            |
> --------------------------------|-------------|----------|------------------|-----------------|
>  debugger stopped a sibling,    | ok          | ok       | deadlock         | ok              |
>  then attaches to the caller    |             |          |                  |                 |
> --------------------------------|-------------|----------|------------------|-----------------|
>  sibling already in seccomp     | ok          | ok       | deadlock 5/5     | ok              |
>  TSYNC                          |             |          |                  |                 |
> --------------------------------|-------------|----------|------------------|-----------------|
>  5000 threads, 64 concurrent    | 42-45 s     | 46 s     | -                | 2.4 s           |
>  callers                        |             |          |                  |                 |
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> Changes in v3:
> - Let the siblings wait in TASK_IDLE instead of killably and drop the
>   commit decision word (Mickaël).
> - Initialize the bucket locks at boot so they share one lockdep class.
> - Pick up Lee's Tested-by for patches 2-4 (patch 1 changed).
> - Link to v2: https://patch.msgid.link/20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org
> 
> Changes in v2:
> - Abort the whole operation when a sibling gets killed unless the
>   calling thread already decided to commit.
> - Queue losers on the operation itself instead of a hashed waitqueue.
> - Close unused pipe ends in the selftest and handle vfork() failure.
> - Link to v1: https://patch.msgid.link/20261206-hasst-kalium-vergolden-0c5b7efcf7bd@brauner
> 
> ---
> Christian Brauner (4):
>       landlock: use TASK_IDLE in the TSYNC task work
>       landlock: wait for the TSYNC siblings in TASK_IDLE
>       landlock: serialize TSYNC without exec_update_lock
>       selftests/landlock: add a TSYNC test with a sibling in vfork()
> 
>  security/landlock/setup.c                     |   2 +
>  security/landlock/tsync.c                     | 152 ++++++++++++++++++++++++--
>  security/landlock/tsync.h                     |   3 +
>  tools/testing/selftests/landlock/tsync_test.c | 110 +++++++++++++++++++
>  4 files changed, 259 insertions(+), 8 deletions(-)
> ---
> base-commit: 5dff0c81e94cd72d52bdfbb6044462c1be10f8d0
> change-id: 20261206-work-landlock-tsync-d2f45db3e76a
> 
> 
