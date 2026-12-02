Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796249488;
	b=xGtvfLA8hSgXvkhC8RQG6gKe81ZrmJTn0fSvbhjqv4xIGQNhHQGnFTYhnqc8NA3YHuIg
	 Nn7hjy1IWJO2z5+VYn83RUa+lUdnwur74ELKJYLKalLPPqilMhpcEhJIO19QVJDwOk9Ce
	 akcsUyYP+0cqXp+hwGar6sYYJhJNagf9Go6YMr7Im5NPT7Q9DpCp4XHIz4kNJ7y5O9+xw
	 FGYG7KSRbiGJBzyuwkjG1A2I3kJlL6TA9nPVOZ80Z7s7VSdAq0q403OP5cSSHHpa0Ncr5
	 V6MM5+8PtNwtwWn4Etod6jxMD67LDXHhpGS5vQQLAwDiMoWKIARPvPg5QCfmc35O3sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E+kF7vDKHqjgFC7UPRlQooJZb4Bg9y5FIIjS3La/jwI=;
	b=Xt3icJ2R+DwQSoS33GYuB8ZiY8hsduH5/EaQ7L/7J6v2iUNQ6LG543HweaDPkIMmbqEE
	 Crhlvg8ZKPLw7FEimSQu5p1nY0X/Dj+fVjTe0AoB++kjMYLj6EeTl9wFYJULIdUsVfv8E
	 D4FYfATDDUUkDqpYVFK1DJ7llHIHeLsiaSd086PTG7uc9IDN5jZmuwHSUYK15rpwKpmzn
	 u9J5hkB7Qfq1p5mDKze2AzVquef5Wfz0zXyiG/zahOLdiBdJ9aeQuzoxQbxkSPgd9RX9f
	 p/aHzTbsanUWilvqiHspOc7AE9pZX7Bc87Ye4xsUBgBJ3NemUSLfR5N8m9+ISLM+s9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBme54V+;
	arc=fail smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705D5606A32D
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 22:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 705D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBme54V+
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso10046704a12.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 14:11:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796249487; cv=none;
        d=google.com; s=arc-20260327;
        b=qEJUe59fdylI3Kb9pcfbpndLB+7tRv4bKck9ZoAp9KVdiHWZhaZaLDhOS+BZWpFAnp
         e6Pb5mir78pVoy4CDUAYS1Zvok9DEVbV718+miSIZhUqeMpdUa+6xlfc94qPeOuwBzXH
         KAo75yzDRkSVq27bSlK6Yf5N5sJdzZYrIcdn7p1UO3xZKW0UOi6znhhfWUKUtkr5+vUv
         WMIn21FeI3a+QVMCT3xLAl+87p/RMH5gMD8Mf/9pur0um79LeSCdT3qjz7L0ywn5RBQM
         E2orc1TfjQFHnIDqKQd+HMz0QZ4ZqiKHt7gk88FXgQmrEbcRBS6sN4DpSoMxsQQ/Aekt
         zGkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E+kF7vDKHqjgFC7UPRlQooJZb4Bg9y5FIIjS3La/jwI=;
        fh=74fd53q28A03kWJbXN2Av52rDP+x82dzwVU3Oi6Gs/A=;
        b=Akm5FUwQ9Vzqr3QaUxDzvF1QqQwaUhwO07xVau2nNbaORxEVGd7hHjsYLGWiA613YQ
         6oAqB9qgGfBzSPR6smLIOe8FHmOq+xdSePQrzZa8pLK3tSko5USH2rJpwLbAiTmD/k5E
         JA2ruTHdstdUauKEZ5M3CEQSXXYsrd6waMkC8ANTHvJg4n/7WiIzgaGeJ6FiJJSyxMX2
         I1q9ZKfGQpJ8l4sNIcg3ZBB5PtzB6muht7mmmMJC02vGAVSJugoTCIoktIGhj+W8UZ4e
         4ta2YTl7JGZiiCD3iRK5Ss21p+h+FPY/pHACjmk4mG2mHMP7ioEupnM0HtzzXWGXGR6U
         UodA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796249487; x=1796854287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E+kF7vDKHqjgFC7UPRlQooJZb4Bg9y5FIIjS3La/jwI=;
        b=OBme54V+qhsbHGayFYDGK44PMimKsNxN9+tVC/KoLByEvqxcgV7TyevzQk1G2J9jG8
         3GCAix+8hoCYlxLZMRwyfb3skccPLoMW7Iez3kpILCi7Q+06pdjt9hh6wJ2slw29Cpwa
         wXFAJ1cbmkZzeKzeDYgbYWFFfhU0/k3uxXJOeyDYxJu3zaDAqEtTrZ7KfoMjw4uK3T+0
         TYPWCg8jtSOeFU1Kx/UJMxlacrGDohOZVZl1pPTlknvCWrMg1W3qLFV993Qs/I9URD9v
         kJ0ul4Ju1vW1pCKUYVXhpRY14LbSv05GtQ7V020tapxHmzaPlrCq9b7nMOMsE/lPVl6O
         85LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249487; x=1796854287;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+kF7vDKHqjgFC7UPRlQooJZb4Bg9y5FIIjS3La/jwI=;
        b=v/XHpU3FtIc3m9U6ehYP2kvAt90zd+ORgMxanhukgXlq2UycNalZVRG99rcAjcO0sl
         RmjJ5n2W0TtGzy3c08r/wT5EjyNdvXBo3QPO66JONp8sR+CbYvP54O+A3SJVqgP3sTX9
         hkY8Pe+D8iegEz52FZWXkLzNseYy5D8mSMPG/MBk7aI9EhvCm41iKC6/hXH2Z15CrrDe
         MbY9BtH6P+tfncPX9sxIs/icqgSowLrJlXS8dQScqcwIwU4bj5DqniMRCi/j8KRr0MpM
         mDRHLisMOXA3fj7rgVj3+Sj8+IvIRR0PlcmG6OW7+Qh5atSr0u4/cvCIr1oA4WyUfuqq
         zpRw==
X-Forwarded-Encrypted: i=1; AL+hErFi3dLq3jBGmIlLoZaMQEh8EGyvgg+MfOH47z0evSTnIw7JOR/W+l5RFZqOkjzbhk4lwjStVDWdyLHH73QN@vger.kernel.org
X-Gm-Message-State: APuU4Z8fNH/cUAzsyhA1djozTpL4y/trMZIbGOUiJor7FY3aAiVZdv5Z
	GGTpolAqPDut7qbaYuerPcLmV8mvVCj1GEUROGLj3rf2ytHp9gEZqxTdJRSMZUlLJ1tYCSRM/Ub
	ZLaW1sYFAmOx982pMQ5WBPHnCHAPefok=
X-Gm-Gg: AZFdTZe+/rFNYEgPtiEBir4+HfA++7UTDLm2T1TOJRTHObSxMvlynbulGiKtyMzscqD
	TgD7hTolIrsrDU+qa0RSed/o3RbkLnj2ZNfd9bLe9aKJgvU1wdaBNjazfKX2KT2GcNFs3LyFL1D
	QcT6ERZEFDEbiN78AROVwI6cc52HoPHMrmTRdgV8xEY8ZuCllWUnWVBapsK2FW/Ka1jyXhXbPtU
	izVULzWFO8rKUYdFYk5s8wvhR3DTB9S4Ma6lpV/BPOguCKN95fBxwF2fltR3j+X9t+Di6Jczx4n
	XySTRvFT8bJzP77C0kR0LbUz0ftmfijBk2TJ8t4TwPoqYiUloUyGDdoxPgNDzlTshpeo4reWJSA
	lN/tIclYQRJEIIjU41noeZYOpK4zuPp7NRadwbs9+PnfvzLjIBs7P64CJikqJXTrJtW9SQA==
X-Received: by 2002:aa7:df08:0:b0:6b7:1c:eae6 with SMTP id 4fb4d7f45d1cf-6ba37d63d91mr22143110a12.10.1796249486604;
 Wed, 02 Dec 2026 14:11:26 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-b4-ovl-containerized-sync-v7-0-54f45743fe55@toxicpanda.com>
 <CAOQ4uxhXTeTv_ydiQoq6-dvbw-ttFKkdNVUJanKmF6haSnbFWg@mail.gmail.com>
 <CAOQ4uxgMO7DQVFwOsK2NTad2bwyktYr4fyeCEFWWVZK5pmqdAA@mail.gmail.com> <179615492018.2.4940547056624271653@bacik.io>
In-Reply-To: <179615492018.2.4940547056624271653@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Wed, 2 Dec 2026 23:11:15 +0100
X-Gm-Features: Aa3M54puSWvVJpH3fhhr-HXRqgmVL3bGj3t6--gPiYPeY5goAJHp9DHzyF5B6ls
Message-ID: <CAOQ4uxg_NhTiVhG2TgQuVOB70e-EmvVBqtw29iwwYhcpOt+5hA@mail.gmail.com>
Subject: Re: [PATCH v7 0/7] ovl: only sync what was written through the overlay
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Christoph Hellwig <hch@infradead.org>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Chengguang Xu <charliecgxu@tencent.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:08=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> > 1. Serialize syncfs calls with ovl s_sync_lock and use dirty list as v1=
2 did
>
> Done in v8, and the wait on s_sync_lock is killable.
>

If the fallback to sync_filesystem(upper) stays, this would cause
a (false positive) lockdep warning.

And unmount and ro remount must not skip the sync on a fatal signal.

> > Holding upper s_umount shared during the walk will remove complexity
> > around freeze of upper and reduces the 3 states to just one dirty/track=
ed state.
>
> It does get it down to one state.  The sb_start_write_trylock() and its
> fallback have to stay though, because freeze_super() sets
> SB_FREEZE_WRITE and drops s_umount before it calls sync_filesystem().
>

It takes s_umount again before sync_filesystem().
If the walk holds upper s_umount shared, could a single
"skip if frozen or ro" check replace the per-inode trylock
and the fallback? That may be simpler and won't have the
lockdep issue above.

> > 2. Replace inode references and shrinker with reclaim list
> >
> > Only an evicted tracked an linked ovl_inode needs to be added to the
> > reclaim list and ihold the upper inode
> > syncfs synced the tracked list (no extra upper ref) and the reclaim
> > list (with extra upper ref)
> > This should get rid of the shrinker hooks
> >
> > This is not simple but maybe a lesser evil than the shrinkers?
> > Not sure.
>
> I tried this and it has a problem.  I haven't run v8 yet, so this is
> from reading the code, and I haven't reproduced it.
>
> The reclaim list gets one entry per eviction, not one per upper inode.
> The upper inode isn't ours, so there's nowhere to note that it's already
> on the list, and one upper inode can have many overlay inodes over time.
>
> A user doesn't need memory pressure to force the evictions.  We have
> .drop_inode =3D inode_just_drop, and ovl_instantiate() and
> ovl_remove_upper() both d_drop(), so writing to a file, hard-linking it,
> unlinking the old name and opening the new one evicts a tracked, linked,
> dirty overlay inode every time around.
>
> Each round adds an entry and a
> reference on the same upper inode, and pruning the 4 oldest frees
> nothing because they all name that inode.  The memory isn't charged to a
> memcg, killing the task doesn't free it, and only a syncfs, an unmount
> or the loop stopping ends it.  The next sync then writes the same inode
> once per entry while it holds s_sync_lock.  v7 didn't have this because
> it pinned the overlay inode, so each one had at most one entry.
>
> An entry can also outlive its file.  A file that's evicted while dirty,
> looked up again and then unlinked stays pinned by the old entry, so the
> final iput() that does the delete runs in whichever eviction prunes it.
> That can be kswapd, and it can block on a frozen upper.  v7 had a work
> item to keep that iput() out of reclaim.
>
> I see four ways to deal with the first one:
>
> 1. Cap the list.  Past some number of entries add no more, and have the
>    next sync do sync_filesystem() on the upper.  A user can then only
>    take their own overlay's sync back to what it is today.
> 2. Index the entries by upper inode.  That brings back the xarray your
>    first suggestion gets rid of.
> 3. Don't evict a tracked, linked overlay inode right away, so the next
>    lookup finds it again through iget5_locked().  I haven't checked what
>    else relies on overlay inodes going away at once, and it probably
>    still needs the cap.
> 4. Go back to v7's pinned overlay inode and the shrinker.
>
> For the second, skipping the prune when the eviction runs in reclaim
> and treating an unlinked upper inode as droppable would keep that
> iput() out of reclaim.  Which would you prefer?

Let's go with 4 with mutex and the single list.

One thing to watch: in v7, ovl_untrack() clearing WRITEBACK stopped
ovl_wait_inode() from re-dirtying an inode unlinked during the wait.
With a list, untrack can't see the inode the walker holds, so re-check
the link count before putting it back.

>
> > 3. Try to gate more ovl_track_inode() in existing helpers
>
> Done in v8.  There are 13 tracking calls outside sync.c now, against 19
> in v7.

Nice!

But we need a way to tell us if we missed a tracking now or will
miss one in the future.
Please add a check that warns untracked dirty upper inode when its
overlay inode is evicted, at least at unmount after the final sync.
We probably want to use pr_warn_once() rather than WARN_ON,
because there may be false positives, but then we also need
to teach fstests to catch these warnings.

Thanks,
Amir.
