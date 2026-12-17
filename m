Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797535459;
	b=hU5TxwEoVV/YySeK1GSpixhzxM/HAWIGUIF/J5BJv3sOvH+I+T+fTco8Ub5p0p6Axr2d
	 DUw3Ry9nH7ORYjk891M06yD8nnt0VFzXyFEVVuivX+8IT09v80IneSTFjMkac532UiLdl
	 XGIPHMnm4OSKwtFAH6CATXXPzP299E3CwV8VrjKPgvT/f7JxhYG7JqLqEAzP1yJDuSyiu
	 VpaigniwERc+JiC6spss059lcpd8JKZiMRIkYpWyMNYX7iw19H7Gzod7tGGcuJ5V7St9k
	 GE6tb0IVxmfqj7YsGt65Mf8lFrCzMBGTaRHdgWg552sovOLxa4VOyXFLE3+D1F+CeRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
	b=yUbrxwxGSjcs5V8TetFsZmWjJYBSKewUtmZSCoQGsxPdEQ/JAfD75YMMIBCPIDdc/682
	 xcu1RL+YuSag0+Fh0o6WVbO+k4CeLSdB/QtJQq6Syn5rJM76j1huDRIyYMMUXXV5cmuVs
	 73l81kx+MTcSXwsgFii7qQz5aTI/6O7bC17yp5ByamAfDRHd0IAquWD00oCqsGUfU8gg/
	 qUymC1UVuii4jtj29CoKa05Gj6kgqZS3cgmZtG7moRIbbF21NaXWvfaCPJb8YJqKum3DG
	 Y7KEu9x+08H5lymuLY7aWGGeheZoam5LMEkwtRUao6A8frSAMcBHzg/BFuQaEs5JFbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hs3z4ErZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03CB606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 19:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03CB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hs3z4ErZ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so1235094a12.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 11:24:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797535457; cv=none;
        d=google.com; s=arc-20260327;
        b=blSzrDXfkGjZodMcWQgZ6ofpR4DRMlBXn39TsXw0dzGN3+vvv8V9HkND8srT3fr0pH
         CgkcmMMS4ZgiFc+AqRd+1EAUxL2HAU7cg0xnSa6Xd+8K3dDyIIsZpyCmTSla5NYZRs1c
         33lGereIVC8uA/H5FEc+Jiiaq0C5motQ+eKHjccDUlkAuj+V4Ykv+e77yvz5gZmPRD3i
         K5eLU2925G0sUOfmz5hvvUOdjUfQuZUxQ+v8uIpBKjkNoIl/PSaCrFHYE1SiKUQlU+/T
         2uZcO91YcssAWMfNSYkpmMP/WeQUyCGHpWd0gI3yzD9UKOkHumQ/hqVWmlKTIsw7KU2N
         pODg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
        fh=Tc9kYFxKofEr3xExmyFgKVQqyJbU94R4/DH6EwKlLzE=;
        b=HKS3WbeOEj1xLsWT05Pq4D+qqk98n0pAlD48g30rj4ym3ErXxQJZf+suYB2Pra7Upw
         egtSBXfHkWb9uyWMRVqjslk5tVPVsRXZMZBKD+PVQYPgmtSSDWCCD6/GRnOEDprTZAVu
         GPMHBrbqLtrX8Bxwx5DtFZPQrOfoO20i2gDg3t8Wm85ONFu/Tv4MnCaqFd3BmnqXM0U6
         4JFYJYpgWZzFhGZYs2FYIdEkyUcfboUcNIPWa6iapYocwgQEqowEzOT5FZeEl+lMjH+l
         ibfSko/t/GaY9W7dGHh28fXI+kfPt3hAoFfzNJTLR79S0LppoMHt5zB2NZK08eKq7NdH
         qPGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535457; x=1798140257; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
        b=hs3z4ErZHTT1Jpnhg0fA8YGJcE+xIEuJHC1MAexs8y5EO5Kls19olIKE/etWgoYGG0
         fRsME1Od/foblIQLf/14iM+FgJ59ScyJwO6VyL0ocSp6Ijhk+/P5r86KQsMYRcFTxUXg
         bacUJjiqJbhOuY9HotvNQjrPuHPnIgYWL9M3xjqxFSQtqDUiGVNWf+Ki6BNrH5Q74jcn
         P3jGjr5Z5QVEtlwA2tTIfC8RZmJonuxMJVhihUgluqZ4vlnbZNPnlBsPaYJ606J45hzw
         p8iqq8gYObhfrjL5qCw3biUCMu671K9ISfLfnStHBz7022vo+yBsfe5U3xyKwYgSnhtu
         cHUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535457; x=1798140257;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
        b=2yf3ImdgZxG/5ifABbsTZwfdq2BLS3NQqmQJuiNhJg7Tp5+JWnB+3+wqQsIAXv+sYo
         K+clrkLl5kDgnFZs8oQwaixtwwU66uxLBcNiEhXFGeg0aF0z3onZkKHTB7SrM/cNfiES
         2qeF9q9wuN4GjvC0Nixe39iNGsJLi6vIvzPhpNaXafYz+f0pbK/3Lw4PAy+7BR71Y5f4
         IsFOyEdBq++Db9xMi90fuhm6wXETh9G/pqhBcwUU/58RP+jeAScpTZD7rZ40qNqw0NuT
         4+S99RJ4KaHVfUtRApEllUPKCsMeloAKsM7d+VprzO/1s+FUrgKoKy4BsEZzzj/+dBZu
         iXNQ==
X-Forwarded-Encrypted: i=1; AL+hErGBPmKV6IBWch6pHeTldSqQGN1q4B2UwyZw34oezXkkwS2Y6GWjvRNW3vKx6/dIJ0WAb/02+OW7QovWbxxd@vger.kernel.org
X-Gm-Message-State: AB4q+uEctFMNaQIlc5bcmVbhcnGdR1HCqX5vL3Q8hi115Vx5lv7j+ySE
	rvL/gt8jlmf7hKoqY0jTWCjaexKw1WOLXvJunjhKVUA9/pmtiZurJHKApr5CHWAQRE+HVAAdoCc
	4RuOtyc2dgOVYU1KkC7gjmDEPy501vIY=
X-Gm-Gg: AZFdTZctdsX6Tp5SW6O9d3tDR7snOoUGBB6stt81foTmJRmtxnZNBxgSyVTs+/bZO0P
	4RMvAL9tVbr9dp7Mbu2LKFZ4TOvhSYQdNDM+LZ0r2t9DqCI6ML1D8V0Ms13JVesww+d613SNyK2
	ZVHyac0G4W2dAhSkx3LTczk2uiqg/4H5Z0s87/czIuFwqfKNg4qTK85dBzCkf1PwDAaeo3lI1m2
	RGYJX0YM0tVc64WoYApPGYwWzj1RCvGmgp6GFSzWPWFsDMQhVZAI1VMBL7GtmXOoQMOAufncSAq
	iHMCmn+UUeuaG5ovCUX7+SYfVj1X+cCw9GnXygNzxbhQ5G0Ua0eZSE2yOY96I6XGKBlNUwuqvaU
	j6q5ZAgPQ0haZb2FRO1UAHZTYxeHKS14vlxGM5U9fiH2fQKJvGu+YnskZKl/Ug6UAeqT/ILusF/
	RtVgc=
X-Received: by 2002:a05:6402:1585:b0:6c6:2dec:7017 with SMTP id
 4fb4d7f45d1cf-6cb348bdf9amr1853555a12.14.1797535456720; Thu, 17 Dec 2026
 11:24:16 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216165236.49641-1-technoboy85@gmail.com> <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
 <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk> <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
 <883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk>
In-Reply-To: <883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk>
From: Matteo Croce <technoboy85@gmail.com>
Date: Thu, 17 Dec 2026 20:23:40 +0100
X-Gm-Features: Aa3M54q_VMaBKhsgefkqzGeQPu-0ptnKZigE3hbZH5_M1qc6vB1jw62OdSU7lG4
Message-ID: <CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: Jens Axboe <axboe@kernel.dk>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Il giorno gio 17 dic 2026 alle ore 20:14 Jens Axboe <axboe@kernel.dk>
ha scritto:
>
> On 12/17/26 12:11 PM, Matteo Croce wrote:
> > Il giorno gio 17 dic 2026 alle ore 17:55 Jens Axboe <axboe@kernel.dk>
> > ha scritto:
> >>
> >> On 12/17/26 9:49 AM, Jan Kara wrote:
> >>> On Wed 16-12-26 17:52:36, Matteo Croce wrote:
> >>>> rw_verify_area() fails with -EINVAL any read or write where
> >>>> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> >>>> Such a request should not fail: a read should return the bytes that
> >>>> are there up to the maximum offset, or 0 at end of file, and a write
> >>>> should write what fits and return a short count.
> >>>>
> >>>> This breaks ordinary programs that read a file up to an end at or near
> >>>> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
> >>>> the last block, where it should get a short read, and cat fails where
> >>>> it should get end of file:
> >>>>
> >>>>   $ truncate -s $((2**63 - 1)) hugefile
> >>>>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
> >>>>   dd: error reading 'hugefile': Invalid argument
> >>>>   1+0 records in
> >>>>   1+0 records out
> >>>>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
> >>>>
> >>>>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
> >>>>   cat: -: Invalid argument
> >>>
> >>> Err, guys, is there a *real* usecase for this? It's hard to imagine some
> >>> application just for fun accesses a file close to 2^64 boundary, has larger
> >>> length and expects things to work... I understand that theoretically things
> >>> should be working like what you write but IMHO it complicates the code for
> >>> no practical benefit and only opens avenue for bugs where the shortening
> >>> will surprise some other code in the kernel.
> >>
> >> Agree, I feel the same way. If we could fold it in with existing checks
> >> it'd be a lot better too, if it needs to happen. Also not convinced
> >> that's the case.
> >>
> >> --
> >> Jens Axboe
> >
> > Hi Jan, Jens,
> >
> > Fair question. The 2^63 file is only the simplest reproducer, the real
> > problem is with large counts, and it shows up with ordinary file sizes.
> >
> > I hit this while experimenting with splice() in cat [1]. Like the
> > existing copy_file_range() code in cat, it passes a count of SSIZE_MAX
> > rounded down to 1 GiB (0x7FFFFFFFC0000000) and loops until splice()
> > returns 0. With off_in == NULL, splice() fails with EINVAL as soon as
> > the file position reaches 1 GiB, because pos + count then exceeds
> > LLONG_MAX:
> >
> >   lseek(fd, 1 << 30, SEEK_SET);
> >   splice(fd, NULL, pipefd[1], NULL, 0x7FFFFFFFC0000000, 0) = -1 EINVAL
> >
> > So piping any file bigger than 1 GiB fails, no huge file needed.
> >
> > copy_file_range() with the very same count works, because
> > generic_copy_file_checks() already shortens the range. And short
> > counts are nothing new for callers: the VFS already shortens every
> > read and write to MAX_RW_COUNT.
> >
> > That said, I agree v3 touches too much. For v4 I'd keep only the paths
> > where userspace actually hits this, read/readv, splice and sendfile,
> > and leave aio, io_uring, the write side and FOP_UNSIGNED_OFFSET out.
>
> Not sure what that means, why is userspace only hitting it on those
> paths?
>

Hi Jens,

Indeed it doesn't, aio and io_uring hit it the same limit, just I
don't have a real program doing that.

> > Jens, I can also try to fold the clamp into rw_verify_area() itself
> > so the callers don't grow extra checks. Would that be acceptable?
> >
> > [1] https://github.com/teknoraver/coreutils/commit/2f424e60d29df6ba0e654bf0354e238ee5ec90d6
>
> Yep I think that'd be much better honestly.
>

I'll fold it into rw_verify_area() instead so all callers get the same
behavior and nobody grows a separate clamp.

Callers that work on an iov_iter will truncate the iterator to the new count.

Thanks,
Matteo

-- 
per aspera ad upstream
