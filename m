Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839261;
	b=irGQ9/6+cV9Za7r5gm5QoON1Q3eQKvXfz+gd2OxDniU1ze9PtdkEuV2NVcIagUcBiRKe
	 g+GbI1FgK67bAB7p2MkbR9NfxFqk1Nre7VzVJsWXeCwtIGCMFc6GuwPh3vasX7URL6wCl
	 uGuM3YcD2RTR2RAaVK+X3jMxNZbpsZjv/M0vIRuACun1bQdj3O3/FqcQqkJ7Ok7zXcB8y
	 cVJ1j7kKyLOE+7sO1VpZyHgVsZ5QX/s1Y2FVTTq4GZMwocclY6YJUQEqRoTigdwTZ8Q2X
	 a3CzrfpFltW9FviqMTQHKH7Q+fuhyKDDOa35UCWrZF9xZlk+mYhd6YJEw3ZBDGOtPpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839261;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fJApL492TD2AOQI7wTujYnt9uldYxsdXtlSJN7W400U=;
	b=HyPM4ntirTrmcVzYGJtUmcKfZfaKDnxejYd2hANpZnRNC6SxcOvHYfUiKAwd/RtcHV0V
	 E0Kg3czuj/qtVY65nMRDjubvyAqsoWHEJL6AmENN64biUvM6ABAH1UT/Y//8Hf8EGxUsr
	 fLp/x7szEIsmVEqUtVMMvX8YS/1yn2rYDiwht0URHtpxvTNNhD5XTzs4QMryxZ3/lcwz8
	 kxJjQg6v59ONfV+kbFOlgvu8xLjTeKHlHz/t395v1iqOJ3jjsGLAB/c7WhXJs7xIusG0t
	 Cqgw9sbNsGXKJMRU4y///GIarugzDnqI9Qn/v+H10LQzhn01gw7O6BL+DvT+KHm6eDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f00IOkXM;
	arc=none smtp.remote-ip=95.215.58.1
Received: from mta1.migadu.com (out-1.mta1.migadu.com [95.215.58.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7A7606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 18:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B7A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=f00IOkXM
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UCMndLqUvS4xjFg48Y5rfm+7fBsJUu9zrCDFXNvdsDc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796839258; v=1; x=1797444058;
 b=f00IOkXMElcKT25Z1Dilwo1Loua055SEGkvoNBFwjG/hS8BnOUfrEBGMUUVECacDuquGvS9e
 qTwETtTVNRoAsdzbJR/nogh1GHb/sy3JTKj2oyD2Rf6yDf8SHGegfGke6HbYmaHnGMEVB0J59ex
 1JhaX85Y2ppLRZY6Tg+6plkA=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c356e1d0999b8062;
	Wed, 09 Dec 2026 18:00:58 +0000
X-Mizu-Trace-ID: c356e1d0999b8062
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 10:00:56 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
Message-ID: <axmImqkuJWawV-K1@linux.dev>
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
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
In-Reply-To: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>

On Tue, Dec 08, 2026 at 06:39:51PM -0800, Linus Torvalds wrote:
> From: Linus Torvalds <torvalds@linux-foundation.org>
> Date: Tue, 8 Dec 2026 15:46:59 -0800
> Subject: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
> 
> This is an attempt at both avoiding nested locking issues due to page
> faults during the getdents loop, and actually improving performance.
> 
> While the extra copy in double-buffering data typically leads to worse
> performance, in the case of getdents the typical case is to copy small
> entries to user space, and the overhead of CLAC/STAC at least on some
> machines is quite noticeable (well, it is on my old Zen2 based
> Threadripper, at least).
> 
> So staging things in a kernel buffer and then copying one whole buffer
> at a time ends up actually improving performance at least on this
> machine.  And at the same time it avoids the issue of the filesystem
> holding locks over the user copy.  Win win.
> 
> Important note: going through a kernel buffer changes more than just
> "there's an extra copy".  In particular, it means that the padding both
> inside the 'struct linux_dirent64' and between dirent entries now
> _matters_.
> 
> In particular, when writing the dirent directly to user space, we could
> just skip the padding entirely, since it was just whatever contents the
> user space already had.  Same went for the inter-record padding.  That
> is no longer true when we write to a kernel buffer and then copy the
> whole buffer in one fell swoop into user space.  Now we need to clear
> that padding while writing the entries, in order to not have to clear
> the whole buffer before-hand.
> 
> That then causes this code to have a couple of unusual patterns. That
> 
> 	// Use a structure initializer to clear and padding
> 	// inside 'struct linux_dirent64'
> 	*dirent = (struct linux_dirent64) {
> 		.d_ino = ino,
> 		.d_reclen = reclen,
> 		.d_type = d_type,
> 	};
> 
> looks like admittedly odd code, but it's intentional: using an
> initializer, together with our use of "-fzero-init-padding-bits=all" is
> what makes something like that write not just the three dirent fields in
> question, but also any padding between them.
> 
> [ Side note: I don't think that kind of padding actually happen to be a
>   case for any of our directory entry types, but I was too lazy to
>   check, and so preferred that "defensive programming" kind of strange
>   syntax so that we can use the same pattern for all the cases ]
> 
> The kernel buffer is arbitrarily limited to one page.  That said, it may
> be arbitrary, but I looked not only at a real load ("git status" on the
> kernel tree) where one page covered 98% of all cases, but I also ran
> some benchmarks with large directories against the default 32kB buffer
> that glibc uses.
> 
> And using a 4k kernel buffer still outperformed the old "copy to a
> larger 32kB user space buffer" code.
> 
> Whether that was due to the CLAC/STAC overhead or just because a smaller
> buffer just stays in cache better, or a combination of the two (or some
> other issue entirely) I didn't bother to try to figure out - I was just
> happy to see improved performance with simpler code.
> 
> [ The buffer size may not be noticeable - and we could also loop over a
>   smaller buffer in kernel space - but a *real* performance improvement
>   would probably be to teach user space to not do the extra final
>   getdents call at EOF just to see a 0 return value for "no more
>   entries".
> 
>   That's a completely separate and independent issue with the getdents
>   interface, though ]
> 
> Note that this _only_ does the standard getdents64() system call.  The
> old interfaces - getdents and old_readdir, and their compat
> counterparts, along with the alpha-specific osf_getdirentries() and the
> special VFAT filesystem ioctls - still copy the filesystem directory
> iterator data to user space directly.
> 
> Converting them is a separate automated "rinse and repeat" phase.
> 
> It's worth noting that there are other users of the directory iterators,
> and while they don't write to user space memory, they can do things like
> allocate memory, take their own locks or wait for user space action:
> overlayfs and ecryptfs both do allocations, and ecryptfs can do things
> like request_key().
> 
> But getting rid of user space accesses would be at least one big step,
> and this is the first part of that.
> 
> Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
> ---
> 
> I already sent this patch for comments to Christian earlier, but then
> I wrote a whole commit message for it, so I might as well do this more
> widely and properly.
> 
> The impetus was to avoid the nasty lock issues with taking a page fault
> while iterating a directory, but a secondary hope was that it would
> actually improve performance too. It does for me, even if that is
> probably more about a particular microarchitecture than anything more
> fundamental.
> 
> It changes EFAULT cases and now writes zeroes into padding, but other
> than that it should not have any behavioural changes.
> 
> If this looks good to me, I do have a whole series to change all the
> other cases too, but they are literally just more of the same, being
> a tool-run duplication of this.
> 
> And yes, I know this has variable declarations in the middle of 
> code. I don't love it, but the alternative looked worse.
> 
> Al? Others?
> 
>  fs/readdir.c | 88 ++++++++++++++++++++++++++++------------------------
>  1 file changed, 48 insertions(+), 40 deletions(-)

Hi Linus,

I have not looked deep into the patch but I can provide data from Meta to
further provide the motivation:

1. Hung tasks waiting for a directory lock whose owner is another
   getdents64() caller in direct reclaim from a fault in filldir64().
   From a 7.1-based kernel, on overlayfs:

     INFO: task python3.12:2926588 blocked for more than 122 seconds.
      rwsem_down_write_slowpath
      down_write
      wrap_directory_iterator
      iterate_dir
      __se_sys_getdents64
     INFO: task python3.12:2926588 <writer> blocked on an rw-semaphore likely owned by task python3.12:2926117 <writer>
     task:python3.12      state:R  running task
      ...
      shrink_node
      do_try_to_free_pages
      try_to_free_pages
      __alloc_frozen_pages_noprof
      vma_alloc_folio_noprof
      handle_mm_fault
      do_user_addr_fault
      exc_page_fault
      asm_exc_page_fault
     RIP: 0010:filldir64+0xdb/0x180

   Several hundreds of such reports. Also we saw it on btrfs too:
   openat() waiting in btrfs_opendir() behind a readdir that held
   the lock exclusive (for delayed items) and was in reclaim from a
   fault in filldir64().

2. There were several hundreds of daily "page allocation stall" reports
   (our kernels warn after 10 seconds) with a call trace through a fault
   in filldir64(), almost all from different machines. Median 16
   seconds, p99 956 seconds, worst 29 minutes, each with the directory
   lock held. The directories were on tmpfs, cgroupfs (including our
   userspace OOM killers listing cgroups), btrfs and procfs.

3. Our sampling BPF monitor of sleeping locks held across reclaim (it
   only records locks that had waiters) caught directory i_rwsem holds in
   reclaim entered from a fault in filldir64(). It caught instances on
   btrfs with the lock held exclusive.

Shakeel
