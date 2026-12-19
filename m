Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797719291;
	b=KbEHW9BLB5MtQruv7i8nDJi2C0ivTWfDh9nUOhn0JkBXB5Sa52eIglPEb0pDfx7jP69e
	 gTPOsuOhWzstf/l8ZesH9EeLFkRNwRjDn7XvBtLwP9zi4ky4saVHBpQEmDjK8D1kq55Bj
	 fhmp7uAkghrzsmVI03GgcN0IbXpKEear0LZrZ4zijr5TaAMT/eHmVAikKi7Vg03pmbDNx
	 VcIb/nvupykRO5w+YJng9PFJ4zj0Z4eqOLpa9PCUAq0jvqP0zC0m58NMACSn7WsjWOgGp
	 pSWi8a5f3DMWLhmebMXfOHzRqObDp96AX/IRvpCOOiu09ngcrduOPtYf86FBC0bZT0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
	b=aUIo8DgWTD7qnvyW2MWYCVm03omJ5Cl7rwcCzwP6v+KzAB6qRKHennphHRGrPAp1amgR
	 BLv/hqbOWGWU/ynvgsW99ed4rq9VAR35cyz5YFgBBxZdrQ8CuD4rWHG//tEBaAVH6uYAC
	 N30DZwaVN2Saa+FT6EBQ7yjkU8jzUxkdYSL45+FWW800kO2dOTwKiNaJQioH3JXPr5gHZ
	 MHOAIVFaMdbKj4yv6F41QMkxRNQ3LSWJuUY59K5NumljYwchdmy/fE7ESLfdha+MJkQOQ
	 ffVjth4Vc6tcB4HEURH3wSI3auvi0DTLPZQNJpnnjPUfsoyPUljEoqxVSles8sZ3K9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gxkt6qM5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82989606A336
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 22:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82989606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gxkt6qM5
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d5e645d1so20714037b3.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 14:28:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797719290; cv=none;
        d=google.com; s=arc-20260327;
        b=icmoDNx811hvHa0iF1aTmat2CQ7TZfS0vQeaWhxatBh+FG/DVENqZJKeS5Ak5YVMVU
         228G9J9aLY9sIg/C9ThJCV2yeiIrB/dd0XGSeUya8f4YR3gu9kuo0Ww3nr0dC2pqCpkM
         P61qeErrFTEXEYOy+2XH6R4dvMEmhiWrzqbILBHKUs0N3U45hhkHs3NYO8AXeR2hbY85
         dCEWiqYb7OKEyXl4rwiGAHk46sJ5dm4HVgifLHQSDEu30D5bLAzVsyhTdA2RMWVKk8Y+
         KXjqDa5LSqOqZ7CBzyD+aJCytziujsz8p31xc7dVmYw4hySjlCzUVKduCoMuF6kajO0R
         YGAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        fh=dqKzqjAQkSAG8QKAURRgBR97fnZdqMU8A3gpoIfDSUc=;
        b=kfFz1DF58lr+wSlyuM4YPyVh+RT5pF/tE2tpMrDCOTFaFL2L8wNplHG/TZDGL5LpLa
         9Ur09EpNWVhcEc/4ejTFMhsi6BnBELSPhqpN3E1R063x8jJDOE7E0iHp7NI2m245IXHr
         7brZMM4mHaUYuYJb0YLvkLUyatHST2m0cA1czXGXs572YyG8KCysm9VTmYNZeL6aZgTV
         uVJo25fDU6WGrsZ/vw44y+JWR1A1805WL93eHJqUgExp079obF6uDhehkyuN1UWz+s8F
         VOMzUWzhWb16QDmSDHDfrOwubqhSx3EdPmFRI/ri9Bzyn/iA3uejOaX12JU6uJbHMuHP
         nftw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719290; x=1798324090; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        b=Gxkt6qM5ZkEDC4zT0NPNbVsL7W41+yzzf9WTAPYEd8QpMFhNH1Njh933+zp8oh2Hbz
         3wRBPO6oD+vBOxsNplVtM9YU0FYE758bsut44uHFz5xa72mOjLoaxSUVpbM+Qw+/QHcR
         IXwxx652nEyjedM2Cs/B41VYMat8VVkHyiX0dE+I4Rw3TEfC15MNoWDxjlXgOkI0E2TN
         Hzb2xI2R0qMSJ6kmzZhMLhxoKjCeKBHc15c85dwj18Rhxpgy67akNUy0L1KGMXcf7/Kc
         i8FYnCXLP6hkIO1MNfDmZtINIoQQx4ZnPzeCSxOuexEtPoC0xgc+4XDXWv6it031vPCC
         ixPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719290; x=1798324090;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        b=adxqR7SPLvVShpNOY+u2AFlxYRuurNvDjxxoCKs0BguK7vRXKnM9LN8Nh1IxX3Ve66
         PLZKfvhUmrsuEVhYebb4m4QVP/oPBBLyHCDxgwGsGP71mD/FyXjDu7VJjx0FA0rnP2bH
         Zm5J86zMtug/FSmJoUVuBiIBeEGq0oLkIGPHRdE7/0zkUCsxeoYkD5aAn57xQhLvQgYd
         INFFX9QUTVp7xdCp2CD9TV9wlITGFWev5IX7sCqHFKE62SkH5UKQf2SYWJ/hYDlppoQK
         us+dRhZnXALoQ/SpF5HoyQHmotUrgHo7PdPII+teoZmxHAnxNVkz5F4Od3v0EIkUnyX4
         EPJA==
X-Forwarded-Encrypted: i=1; AL+hErEX6sXFaYcVkR+JNvdk5+o2+RTCPXCLSrdTOnjgTiD3FvOBSysqkTjaGOD/oKSNwNJ60SBhEDC9LbRCEN26@vger.kernel.org
X-Gm-Message-State: AB4q+uE4KDnQuRHC4dfPmntxlSCArluo6mXzqjN5kst+Ve6iUmAXDdcx
	KDooBqJfksPcqlZXmmJE0r2T1UvzklHWRU/9Esyt9rPLdn2x9UYz3fh8wuPbEqdXunm1qiBu9Jm
	VwHqGCoPfq1S+dsFam8yj9gWZmN4OYiY=
X-Gm-Gg: AZFdTZexYl8302KgKMfpCrcl4gQaZM8ukPbUK52YaAVPuS1yTJZa+pCGPxOaz+8g5OP
	+OkraMdeoVrZtexuLAzDNnQbyPTVEDUw+nL6N+xdDAngpdqAiVeN16Brnl663y0+UuyOVj5uNqX
	4hv/L6W2Pedw2iHCQOE8knthRg7pwCmOw6j6L0d5C73+kgJk4PZMV0nSlueLeQMe/tQdjI8Y9kw
	30N1X1TgnEec+fk2s2yBN0l87Ekor/oDP2JwuUT8IPX3hOS7K0Nb8Ub34ck2gfD7pucl4bPcHb8
	cNKIhvbHqn/zA0pReL19B2vA/1UGB7x+D3iVIn6TCj2DY3SAwr1zXqbWYwaGViG06LIIHBlN2FR
	RLMvJ6G8SEbfbvOI9bcKiORgjKNAsTe4sEPsVz+CgGCW3BtYuzoARt8rq
X-Received: by 2002:a05:690e:1385:b0:67d:a511:5e71 with SMTP id
 956f58d0204a3-681d9f7e39dmr701031d50.150.1797719290336; Sat, 19 Dec 2026
 14:28:10 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219023133.45-1-ndokutovich@gmail.com> <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
In-Reply-To: <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 19 Dec 2026 17:27:59 -0500
X-Gm-Features: Aa3M54qhptAZ5WZlCgkLfcOPSfobMYso63eDaVSPfdtEcikc7BjHO7p0ad8Oa0M
Message-ID: <CABJonzaHQSWPR1fs6Hqi=UgLunxuSds8iJ+LWsmUC3wxMDZTEw@mail.gmail.com>
Subject: Re: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-cifs@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Nikolai,

I tested your patch against my isolated two-VM CIFS reproducer using
identical v7.4-rc5 builds (kernel 7.4.0-rc5-cifslab, same .config,
taint=0, separate fixed-kernel Samba 4.17.12 server VM on 6.1.0-54)
swapping only the signed netfs.ko module (pre-patch blob 42ca521fcad3,
patched blob cab03444b9d5).

1. With controlled memcg reclaim pressure and default dirty ratios
   (MemoryHigh=2500M, MemoryMax=4G, MemorySwapMax=4G,
    vm.dirty_ratio=20, vm.dirty_background_ratio=10):
   - Unpatched: FAIL, write() returned -EFAULT at 2,782,920,704 bytes
     (netfs_perform_write returned -14; source buffer readable and
     matched; ~4.6 MiB swap; high 166, max 0, oom 0).
   - Patched: PASS, full 10 GiB (10,737,418,240 bytes) copied, fsync
     and SHA-256 verified in 292.3s (~4.6 MiB swap; high 31009, max 0,
     oom 0). A kprobe on the new copy_failed branch recorded 2,432
     retries (2,445 in kprobe_profile) with zero negative returns from
     netfs_perform_write across 24,883 calls.

2. With my original lab settings (MemoryMax=4G, MemorySwapMax=4G,
   vm.dirty_ratio=80, vm.dirty_background_ratio=10):
   - Unpatched: FAIL with -EFAULT at 4,598,005,760 bytes (no OOM).
   - Patched (2/2 runs): hit copy_failed 36 and 13 times with zero
     negative returns from netfs_perform_write across 4,403 calls, but
     then hit a memcg OOM kill at 4,616,880,128 bytes with
     file_dirty=4,261,412,864 and file_writeback=12,582,912.
   - Note: this same memcg OOM also occurred earlier on unpatched 6.10
     when avoiding -EFAULT via mlock (file_dirty=4,276,813,824), so it
     appears unrelated to your retry patch (just dirty cache exhausting
     the 4 GiB cgroup once -EFAULT no longer aborts the write early).

With the caveat about the separate dirty_ratio=80 + MemoryMax=4G OOM
above, your patch fixes the CIFS -EFAULT regression in my tests.

Tested-by: Roman Rus <rus.roman@gmail.com>

On Sat, 19 Dec 2026 at 01:29, Roman Rus <rus.roman@gmail.com> wrote:
>
> Hi Nikolai,
>
> Sorry, not a kernel dev here :)
> Tried to run some repeat tests on my proxmox using the same
> `7.4.0-rc5-cifslab` kernel, with and without your patch:
>
> | Result | Unpatched | Patched |
> | --- | --- | --- |
> | Data written | 4.28 GiB | 4.30 GiB |
> | `EFAULT` | Yes | **No** |
> | Retry branch triggered | N/A | **36 times** |
> | OOM killed | No | Yes |
> | Full 10 GiB copy | Failed | Incomplete |
>
> Will try to get more details, but Codex is refusing to do anything,
> considers it cyberthreat
>
> On Fri, 18 Dec 2026 at 21:31, Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
> >
> > netfs_perform_write() faults in the source iov before grabbing the
> > destination folio, then copies with copy_folio_from_iter_atomic().  The
> > faulted-in pages are not pinned and can be reclaimed again between the
> > fault-in and the atomic copy, for example while waiting for the folio or
> > under memory pressure.  If that happens, the atomic copy can return zero
> > and netfs_perform_write() returns -EFAULT when no bytes were written in
> > the syscall, even though the source buffer is valid; retrying the write
> > with the same buffer succeeds.
> >
> > This was reported for CIFS buffered writes under memory-cgroup pressure,
> > where the write fails with -EFAULT after several GiB while the mapped
> > source buffer remains readable afterwards.  The bug was introduced when
> > netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
> > path since then, while CIFS only began routing buffered writes through it
> > in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
> > the regression appeared.  On the unpatched kernel the same race can also
> > end the syscall as a short write.  The failure is reproducible on 9p with
> > concurrent reclaim of the source pages: write() returns -EFAULT and a
> > retry of the same buffer succeeds, so the same mechanism can explain the
> > reported CIFS regression.
> >
> > Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
> > drop the folio, reduce the chunk size if allowed, fault the source pages
> > back in on the next iteration and retry the loop.  Only return -EFAULT
> > if the source pages cannot be faulted in.
> >
> > At the minimum chunk size, retries continue until the source pages stay
> > resident or the task is interrupted.  Each retry passes through
> > balance_dirty_pages_ratelimited_flags(); when that does not return an
> > error, cond_resched() allows the task to reschedule.  Signals are checked
> > after acquiring the folio.  A genuinely unreadable source still returns
> > -EFAULT at the loop-top prefault when no bytes were written, and partial
> > progress is returned as a short write.  On the same base kernel with this
> > patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
> > the invalid-buffer, resident-buffer, fsync and readback controls passing.
> >
> > Reported-by: Roman Rus <rus.roman@gmail.com>
> > Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
> > Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> > ---
> >
> > Roman, could you please test this patch against your original CIFS
> > reproducer? I reproduced the same failure mode on 9p, but have not yet
> > confirmed the fix with your CIFS workload.
> >
> >  fs/netfs/buffered_write.c | 16 ++++++++++++++--
> >  1 file changed, 14 insertions(+), 2 deletions(-)
> >
> > diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
> > index 42ca521fcad3..cab03444b9d5 100644
> > --- a/fs/netfs/buffered_write.c
> > +++ b/fs/netfs/buffered_write.c
> > @@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
> >                         break;
> >
> >                 cond_resched();
> > +               continue;
> > +
> > +copy_failed:
> > +               /*
> > +                * The source pages can be reclaimed after the fault-in above,
> > +                * e.g. under memory pressure, in which case the atomic copy
> > +                * above can return zero.  Drop the folio, fault the source back
> > +                * in on the next iteration and retry instead of returning
> > +                * -EFAULT.
> > +                */
> > +               folio_unlock(folio);
> > +               if (max_chunk > PAGE_SIZE)
> > +                       max_chunk /= 2;
> > +               goto retry;
> >         } while (iov_iter_count(iter));
> >
> >  out:
> > @@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
> >         _leave(" = %zd [%zd]", written, ret);
> >         return written ? written : ret;
> >
> > -copy_failed:
> > -       ret = -EFAULT;
> >  error_folio_unlock:
> >         folio_unlock(folio);
> >         folio_put(folio);
> > --
> > 2.43.0
> >
