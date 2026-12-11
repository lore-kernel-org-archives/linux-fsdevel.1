Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012703;
	b=qn574FV3b3j73o214wVy4HrIeDlq70Stlj7RBRnazgYlSXzqWV4J3ZINome+xhcziE2m
	 1vKoFTgpVE65lL7StoLWvHVhNm8CNAXpeZuUw7tnssDkgKhs+DVPHuPfDjHM1Ji15rg+K
	 LNFmZRO84OOmOvczIJ9HQXemMowbBZMTEzF9BBh/5HIZh+BzUwa8LnGKcPCrb3L9YBPyB
	 np+misdt5sRblyBV5qnX/Gom7GfRwhGqx+KxsPpR16PNEN5M7lY2wsb4pC9E9yyE9G5aU
	 7mMNVr6/j/bW0iDx0tawu2hWJLCJg7waU2HHz2LyQNdFO4d8Jb+Lx9gqAALgttrn9NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012703;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IDBaIA+waAWOgR5ZG5BKBe0MiMsgjvEo/5UAtmVnMyM=;
	b=xzWW61zhTfRmUW99yaw34yZSWphlkrruHk9h5eUy+QbqglsvMYyecAeygIDlbGwxPUAE
	 2aGWX6ocoWX7xwsSt1JHwrXJk7bNatl4qSfhJ3poMTUd55JRBztQKpEWYBNRVcW4urhNY
	 4vzBAIhCK0veluE6N8biP+atySEWIzQtHwzbZpr0pgLdaw98VbTY5vskDwPAeL0J704XD
	 Dm+w7Sp/GTwuw/GLBLGBgMchPpGdFQGty7Hzct7YdPpzwO4duoxYrToucsGkmZF9UCKau
	 xdEFJKc/DV9RGyKaj18KvI8zyIczlajtT97rvJEk/srRVXc9eBjkFs0Lt4h6gJVrJcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z8Ef0wdx;
	arc=none smtp.remote-ip=95.215.58.63
Received: from mta1.migadu.com (out-63.mta1.migadu.com [95.215.58.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19220606A327
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 18:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19220606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Z8Ef0wdx
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gUOwmg1UWCvU7U3eAB8aD7E1NMWpoXEB7VaMEkIp+I8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797012699; v=1; x=1797617499;
 b=Z8Ef0wdxPqNd3EMjkJnEeKKG9bBjw36x8o++hwLe4UNRlvcXoGXFs+v8FDS7GVXtFhmi5PYJ
 Z9cHsEJ9Rt2ArpvUSza7ZuyRdsR/dmAuCiHmPPslMpoveSrxwRRI0hteqSk0zuCjqaE9KGAX+r2
 pdohh3z8pTrCLv2yjZFaGKuo=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 14c0c8bf3c435275;
	Fri, 11 Dec 2026 18:11:39 +0000
X-Mizu-Trace-ID: 14c0c8bf3c435275
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 10:11:38 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Christian Brauner <brauner@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel
 buffer
Message-ID: <axw7O3XwIyNrGYTs@linux.dev>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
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
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>

On Thu, Dec 10, 2026 at 03:01:14PM +0100, Christian Brauner wrote:
> This is Linus' series from [1] with what we discussed on top: getdents()
> and friends fill a kernel buffer with the directory locked and copy it
> out once the lock is dropped. So a fault in the caller's buffer no
> longer holds up everyone else on that directory (cf. [2]).
> 
> On top of Linus' patches:
> 
> - a 32k buffer and a loop instead of truncating to a page, so a 32k read
>   is one call again and FUSE sends as many READDIR requests as before
> - names are checked while they're copied, no signal check in the actors
> - btrfs, kernfs and procfs emit under their locks for actors that don't
>   sleep
> - a directory read to its end is parked at a fixed position, as ext4 and
>   btrfs already do privately (cf. [3]). getdents returns 0 from there
>   without allocating, locking or calling into the filesystem.
> - one helper for the 32-bit position rule, shared with ext4 and nfs
> 
> Big directories list 10-29% faster than on mainline, 100 entries 19%.
> 
> The first patch is a mainline fix: /proc ended before the pids when read
> from a position between its entries and its pids. Linus' patches have
> two fixes folded in, each noted in the commit.
> 
> [1]: https://lore.kernel.org/gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org
> [2]: https://lore.kernel.org/axmImqkuJWawV-K1@linux.dev
> [3]: https://lore.kernel.org/CAHk-=wi3eCbtj=PxL2TMLxVunhx-XiRbd2i3ZLyZ5DPCwWev4w@mail.gmail.com
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Hi Christian, are you planning 7.5 for this series or later? My work on removing
kernfs_rwsem from kernfs readdir need some work and this series touches same
area, so I am wondering if I base my work on your series.

Shakeel

