Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535873;
	b=41UzKJVCWdKCeB0gfJhiDYUx1HoaHjnWqshf30Xn7nbYxy86pns4J+299IrKTIesBXbJ
	 W9Ny+VmOG7A2ng6uCa82lG6azS+gyGVvFRf8Ldd2TzUFxMirjsXR50Shc9Z6HTxbSDbGz
	 ihvnGaQbEGrCECJaJHh8SSllYdGBGQFLA2zxgzD/YCXclqbtautLwAKZ0xx1irVm8VdwI
	 7Ev81ReZvyaG8cRdFzfjetdtQod5XBZeIw+KvwbG1JjAPPkaSaL/p/cqxImSjX+L1ubmK
	 DJ8AOI5AWXvb3gENxltxNCVUmQjUMzouwpJRmCGW2ezfbD8uGJJtlNoUIgDoA1V5YWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Operating-System;
	bh=bLLpowEm33Jzgj4m9gKacKFeAJXdazAnzraU5w35ieY=;
	b=aWc9k3mBrBoIYzwAgomyYcweUECI/H6eJrBJQflzQsqmbmyDHZyKqQ0WxH5Xkw4pbIT+
	 90zRaRVtZfMl59jsK/0LvOC/BPwNyS/r/OSMVTLgoNLes0tXaOAGH/7xwcH8uEzPwkvz2
	 O2aG44yrGPaL8VZMf/+EAkojs9rG8d3Z2PhkVm/PFT4pbnrBiZT9aIAXPdtZnu9hzcPgX
	 1fuvL1AbSCFxcG3MvoHlZThA0UdW2C4gfSYb+ePIqiFfD0pzp6sZsoY3tLElgBJO+Ho1Q
	 sS4gN7FAUbtcKpet0wpI6yfECAUIfNsM7zyS6I8oXtz+/9n6vie0K0M7N4DG0WkIokw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ffwll.ch;
	spf=none smtp.mailfrom=ffwll.ch;
	dkim=pass header.d=ffwll.ch header.i=@ffwll.ch header.a=rsa-sha256 header.s=google header.b=dsuFAQpt;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C65B606A332
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 19:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C65B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ffwll.ch
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=ffwll.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ffwll.ch header.i=@ffwll.ch header.a=rsa-sha256 header.s=google header.b=dsuFAQpt
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso11019955e9.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 11:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffwll.ch; s=google; t=1797535871; x=1798140671; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bLLpowEm33Jzgj4m9gKacKFeAJXdazAnzraU5w35ieY=;
        b=dsuFAQptsJq7te5HlUAZd8bye+glq/PiYPDm5lmJMhXaoOkML7ZJFUOIKbLcbwY5u+
         auKznvtBv3kuQZRXUOnwA3nA7MTEGioP9zAx09P9W7hZkgvVpRm06e9g8vDn7h8uYpB2
         SX3D8Mu8EFEeQ+NLGU7dMrkWl39gSqg6UzJMI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535871; x=1798140671;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bLLpowEm33Jzgj4m9gKacKFeAJXdazAnzraU5w35ieY=;
        b=LtrvuBDiJsQWv+wvPM8pqZHXMWmmSfWapikj45Dpa/GRg5+mPNhlIappt7kImSL9Ck
         QZfGIj+y0rWOEnENRNapsVtJHxLV13w52nrptVolc/sJucBe9H6Gb6NOVyXoiyOuVDDh
         ovcoCC3WXutHOxOEeAcj6AG+Nvh+2gGx/tdwBuGqybXKTFnrEBmcgWi+DR8oLWmeHhSM
         XKha1tIqn7vlTaHZTCPu1u1GfMVhS5O+fqOHpqev9qhS8b+u02/DZG8DyjNJSpotIEOq
         x204WyQ725bMdFQCQo7j3bEY5PFlirW47YkCtO6UJflUvikBTo6F4+0nQzT06wA9hLzg
         fVEQ==
X-Gm-Message-State: AB4q+uH9QCsQUiW2kAs3PaRyG8A4JWtlUrZbTEpeji8QAB+fGqbWpXhI
	tItfdwVJi0xGBFt9bX7TLfbzQKg0aNwZv41o7ZNelZH3+2d4+K9vOnU91RAgr7lzNPU=
X-Gm-Gg: AZFdTZck5xDKF1hEQ83krjsxzkp2XlymYY/nZve+aVhE1OVrecJLz9YKoROYeFw8RgL
	5Fi366k7zu/gQViu6rCEO6DTv1Y/ghJFccdDbC0KDfI0GC4zqrLJc9ZuHg7QrZ4Kut4CAWlthp/
	9Xr7PVREfluX08USMri0y91LzwpQcKrYM04rRcM9xmIKL5KE2fUvDDv0tX0kQk3WO8uorX89bbW
	EpNFdpGWXJCy9oLIRyjT7+FDPiXNkZdU98iouppG/ERtsxFfSSIcDwhivnELdup35tx7YVb2+eX
	GLCfbwMmpeZzMUsfGjHSSnP9E1zfsHXMALRRn1N4vSzao+0lmVYRdIk8J7W/IUNSuYGvHUJhXJ7
	hUf4D4LKYaShc5yF6LCHhCIwTZEwXLeh7eLLA9b0lQ93jY/CYv0scQ5XC9PXwpnQXjXmmfNNRFi
	1v0MZseVNBzzCM43MlVLOJtIPQIK/8UjC8YGdVeHG+8j3glc8ATT+R9w9pAWJM2vRuyuECVSaKj
	O3hSfS8w1RxOs8W8afXZikz3NZ0Gg/MN4CZpkTWmggBTdiWLMtKQL0KBn1WZC8LY+PD6iRmQrx+
	gt4Q0R379pVf+ax6tyc4JkEcAbo62CYgO9oBAwTR0wHC3MqIztrPKUuZQjUUR8i5TXTO3UJqgwv
	rBblA1iiv
X-Received: by 2002:a05:600c:348c:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bd9e0da087mr53783495e9.29.1797535870858;
        Thu, 17 Dec 2026 11:31:10 -0800 (PST)
Received: from phenom.ffwll.local ([2a02:168:57f4:0:5485:d4b2:c087:b497])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm994765e9.3.2026.12.17.11.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:31:10 -0800 (PST)
Date: Thu, 17 Dec 2026 20:31:08 +0100
From: Simona Vetter <simona.vetter@ffwll.ch>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, adrianvovk@gmail.com,
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
	Jeff Layton <jlayton@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>, linux-doc@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	DRI Development <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH 0/3] fuse: allow to refuse mounts from user namespaces
Message-ID: <ayQ4fEbAKkqCz4TY@phenom.ffwll.local>
References: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-work-fuse-userns_sysctl-v1-0-80c8613af5f9@kernel.org>
X-Operating-System: Linux phenom 7.3.3+deb14-amd64 

On Mon, Dec 07, 2026 at 11:17:01AM +0100, Christian Brauner wrote:
> Unprivileged fuse servers are being used to stall, wedge and deadlock
> core parts of the system and of the kernel itself. This isn't a trickle
> of reports anymore. It's a flood.
> 
> Since 4ad769f3c346 ("fuse: Allow fully unprivileged mounts") anyone who
> can create a user namespace can mount fuse and run a server that simply
> never answers. Every task that touches one of its files then waits for
> as long as the server likes. That's the whole trick and it keeps being
> reused against more and more parts of the system:
> 
> - systemd's security tracker is "keeling over" from reports of fuse
>   file descriptors being sent to system services (cf. [1]). Closing
>   such a file calls into the fuse server and the service hangs until
>   the server answers. systemd is now asking the kernel for ways to stop
>   fuse files from being sent in the first place.
> 
> - We keep fixing kernel locks that are held across user copies one lock
>   at a time because fuse-backed memory can hold them indefinitely, e.g.,
>   a3fdd924d88c ("net/smc: fix sleep-inside-lock in __smc_setsockopt()
>   causing local DoS") and 43c973a0887d ("can: raw, isotp: copy socket
>   options outside of lock_sock()"). This is whack-a-mole.

Well it's anything that might_fault() and in drm I've made a pretty clear
stance that fixing these critical sections for fuse is silly. It's a good
idea for performance/concurrency reasons, where that's justified. But if
we want to do that as a guarantee, we'll have to redesign the subsystem.

So on the series:

Acked-by: Simona Vetter <simona.vetter@ffwll.ch>

> - Suspend fails because tasks waiting on a fuse server refuse to freeze.
>   It doesn't even take a malicious server. One report has logind
>   retrying suspend every ~100 seconds for six hours with the lid closed
>   because an rclone server was waiting on the network (cf. [2]).
>   14cbb72d7595 ("fuse: use freezable wait in fuse_get_req()") was an
>   earlier round of the same problem.
> 
> - sync(2) waited forever on a server that doesn't answer writes until
>   we taught writeback to not wait for fuse at all (f9a49aa302a0,
>   76f9377cd2ab). FUSE_SYNCFS is only sent to privileged servers because
>   an untrusted one "can use it to stall sync() indefinitely"
>   (989db66818a4).
> 
> - Folios a fuse server never lets go of block page migration,
>   compaction, CMA and memory hotunplug. David's conclusion was that "we
>   should advise people from not using unprivileged FUSE if they care
>   about any features that rely on page migration or page reclaim"
>   (cf. [3]).
> 
> - On a system with hung_task_panic set a non-privileged user can panic
>   the machine by tripping the hung task detector with a stuck fuse
>   server (cf. [4]).
> 
> - It's the go-to primitive for widening race windows in exploits.
>   userfaultfd was locked down for exactly that reason, first with
>   vm.unprivileged_userfaultfd and then with UFFD_USER_MODE_ONLY, whose
>   commit already calls fuse "similar to userfaultfd in this respect".
>   Since then the advice is "if you can create unprivileged user
>   namespaces, you can still use FUSE to get an equivalent effect"
>   (cf. [5]).
> 
> This is not acceptable. Not without giving userspace a way to say "I
> don't want unprivileged users to run fuse servers on this system". And
> right now there's no such way.
> 
> Request timeouts don't solve this. They're off by default, they can't
> be made universal because there's no good general timeout value (cf.
> [6]), and they don't cover everything. Fixing every kernel lock that can
> be held across a fault on user memory doesn't scale either. We'll keep
> doing that where it makes sense but we also need a switch.

Personally I think we need the belt&suspenders approach here and also the
timeout (and that maybe by default for unpriviledge fuse mounts). But I
understand that others don't agree here that this is reasonable, I guess
gpu folks are a bit too used to the pain of just having to have a
hangcheck timeout because gpus (at least historically, they're slowly
getting better) just sucked a bit too much for guaranteed request
completion.

Cheers, Sima

> So this adds fs.fuse.userns_mounts_disabled:
> 
> 0: Mounting fuse from a non-initial user namespace is allowed. That's
>    today's behavior and stays the default.
> 
> 1: Mounting fuse from a non-initial user namespace is refused. The
>    admin can switch back to 0.
> 
> 2: Same as 1 but locked. Every write that would change the value fails
>    until reboot.
> 
> Various distros are reconsidering +s on fusermount3 too. Installing a
> setuid helper is a decision a distro or an admin makes. A user namespace
> mount isn't - not without turning user namespaces off completely which
> sucks. It needs no helper at all and it's what's available in every
> rootless container. With this series the admin gets to make that
> decision too.
> 
> [1]: https://lore.kernel.org/r/CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com
> [2]: https://lore.kernel.org/r/179455883014.1731541.16877509095558539853@free.fr
> [3]: https://lore.kernel.org/r/1577c4be-c6ee-4bc6-bb9c-d0a6d553b156@redhat.com
> [4]: https://lore.kernel.org/r/CAMHPp_SwH_sq9vCHMyev6QJbtGFkNL5fpX3ZXSHLF4zz0T3_+w@mail.gmail.com
> [5]: https://googleprojectzero.blogspot.com/2021/10/how-simple-linux-kernel-memory.html
> [6]: https://lore.kernel.org/r/CAJfpegv_qh6u+GSFuPp8-PDXLoAqVWwz+kkwXv_zsxyL1PnkPA@mail.gmail.com
> [7]: https://lore.kernel.org/r/CAOssrKf+d3PcHxT-GTfpESONywk9kFanmnzrX4EN=1XUpizFsg@mail.gmail.com
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> Christian Brauner (3):
>       fuse: allow to refuse mounts from user namespaces
>       fuse: allow to set fs.fuse.userns_mounts_disabled at boot
>       selftests/fuse: add tests for fs.fuse.userns_mounts_disabled
> 
>  Documentation/admin-guide/sysctl/fs.rst            |  25 +
>  fs/fuse/Kconfig                                    |  17 +
>  fs/fuse/cuse.c                                     |   6 +-
>  fs/fuse/fuse_i.h                                   |  12 +
>  fs/fuse/inode.c                                    |  39 +-
>  fs/fuse/sysctl.c                                   |  41 ++
>  .../testing/selftests/filesystems/fuse/.gitignore  |   1 +
>  tools/testing/selftests/filesystems/fuse/Makefile  |   1 +
>  .../filesystems/fuse/fuse_userns_mounts_test.c     | 514 +++++++++++++++++++++
>  9 files changed, 654 insertions(+), 2 deletions(-)
> ---
> base-commit: 5dff0c81e94cd72d52bdfbb6044462c1be10f8d0
> change-id: 20261207-work-fuse-userns_sysctl-a54d9cee46b4
> 

-- 
Simona Vetter
Software Engineer
http://blog.ffwll.ch
