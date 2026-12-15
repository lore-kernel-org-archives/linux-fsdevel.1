Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367125;
	b=USMvl4sMrvb8u8lFjfW8Xl6R4ynYn53Fx0LkmSCkbwFZCL0DzaDfBCfyC4lPXr6y3GFX
	 9kUWG6A0j+SD0UcAtG0vUyu9BmuS2LSl8ERRmDyNmM7fAvm0L0SehGz5pI8NACctfQOe6
	 qPgjKrgxmuqN7+cD54SK6bYUC8cRrVJdkwsYGkTJDIpFo9CaNjzZAKT16lzA3UiHc4Etp
	 ox2rA8YmUX29H+q7MazHolapim1SItt+1H3SL3UKNW/lf+Yt4RQDjX+RT4+vkl3cG870t
	 mloPc81+j6VycwPWfzL48h8z2GTBR4CikzE/eCx0bJOxgAVL+OfTg8hjMSOuXEraPpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367125;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0DqZ8pKXmstqKVsMZ9oM1ARHgdNqurVyVcturAwYZjA=;
	b=kdy2cRHnnRtJ1BJnsuka+nnA72p5FXiSc1nusOzznqUVcRtHguagZzhgk8vEzIqzC+GW
	 jhZd0/huXN8pi/JzVi0+Cth9E2oj4aq0Opye7L5TzgbO1nYZlN+NB/MvBqw4Z47DJ8O7k
	 e0E/E90Rdtf7ffsz3RCCPk1HcOR9Epnbe2k3V4oN5+o7myHwJiuZmBSrCEaeV2M/1Nwfi
	 nmoW3Tfqzvz2Eyp8aJIoAtczgTH1pN9D98p05ASWvUugEUhfJ80DdRepYuRz8QaauEXz1
	 KIUZOiDEAjvmGKiJBG50W/L4wHP0HU+Yy+s71Hss2V0nGkY2ywK0zQ7ZIyNcfUwn4qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgUhxLz3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E634606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 20:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgUhxLz3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80A9E1F00936;
	Tue, 15 Dec 2026 20:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367124;
	bh=0DqZ8pKXmstqKVsMZ9oM1ARHgdNqurVyVcturAwYZjA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EgUhxLz3dcSd0xdfExR9OD98xX1OvQigs7HHlD7/+gqbQMpKWoLriwcl2v8Nk8STZ
	 ght/DedZq65l2akNDSj+/mjd8FPAfMMG0Aqrj0pHCEHeX/tgoQBPG0kt3+sBLVsL8/
	 2aOcQfLkTfCHJIQeGwnbIRO9yv9T6m8VmGm6WfWKqPnLYR0ZYChLOFdh+JrPrk/B8Z
	 srRYiApYYrwmLRgLaLv/h/jFaZUpwhxz/bWH0YXBk6TpdvyUGWKkehtEPU7Za0WJM5
	 WB0s/aPOKCt+GCc+Nt+6iqIohOL9/kkgTPfHp6p9jVlpB3Utyu+8gm/GHFrZockRs6
	 RHRP3D0jwSmWA==
Date: Tue, 15 Dec 2026 10:38:43 -1000
From: Tejun Heo <tj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-fsdevel@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: [PATCH] kernfs: fix a race on the count of mmapped files
Message-ID: <ayGlU_fHESAcb8wI@slm.duckdns.org>
References: <5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org>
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
In-Reply-To: <5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org>

On Thu, Dec 10, 2026 at 09:23:13PM -0800, Andrew Morton wrote:
> kernfs can leave a file mapped after the file has been removed.  A
> process which has mmapped a sysfs binary attribute keeps access to the
> memory behind it after the driver has removed the attribute, where it
> should get SIGBUS.  The same race can also fire the WARN_ON_ONCE() at
> the end of kernfs_drain_open_files().
> 
> It is unlikely to be hit: two processes have to mmap or close the same
> file at the same moment, and the window is a few instructions wide.  I
> know of no report from the field.  KCSAN reports the race.  With a delay
> added in the window, the mapping stayed readable after removal in 20
> attempts out of 20, and the other ordering fired the WARN_ON_ONCE().
> With this patch the same tests get SIGBUS and no warning.
> 
> The cause: kernfs_open_node->nr_mmapped counts the mmapped open files of
> a node, and kernfs_should_drain_open_files() uses it to decide whether a
> node which is being removed has anything to unmap.  kernfs_fop_mmap()
> increments it holding only that file's of->mutex, while close and drain
> decrement it under the hashed open file mutex.  These are plain
> increments and decrements under different locks, so an update can be
> lost.  A lost increment leaves the count at zero with a file still
> mapped, and removal skips the unmap.  A lost decrement leaves it above
> zero forever, and the drain finds nothing to do and warns.
> 
> Make the count atomic.  Taking the open file mutex in kernfs_fop_mmap()
> would also do, but that nests it inside of->mutex and mmap_lock, which
> nothing does today.
> 
> Fixes: bdb2fd7fc56e ("kernfs: Skip kernfs_drain_open_files() more aggressively")Cc: Christian Brauner <brauner@kernel.org>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Tejun Heo <tj@kernel.org>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

Acked-by: Tejun Heo <tj@kernel.org>

Thanks.

-- 
tejun
