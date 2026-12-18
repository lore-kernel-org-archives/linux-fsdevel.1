Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611667;
	b=BZx2+/ctiP3zJmIIjn4yQw84xoSL4ocv6s3u4EkQIm0cAATjJodHqPVNy/ynKBY0QwAX
	 ujp9S2ami1IcqslwkjLhZ85vlHslIII+NvAbEA+mHu6WNzzHZf2/oUB9mT6RDFRr0eKH3
	 23JjlplAR4lehapYrD/EGv7OtBoTsibZfdnNCIJvX43z0YB5smbIqfeZ7NNQJ1V2P0bAc
	 xLrXbZ7B7CULz8Ns6qsPllIp8bY2ZsQLq0WWVlGSWiaXb6fbGQ9n0E/VDOcUP+IPL92U/
	 7OHKS/Fghz1/TuWnK1198gOUTH8yjYJaTk8XO8qx2A2wCk1q1CuJ9HvaVFjW9O6bXYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
	b=BNluTF8l4k0BgOcOinlQns4YiFw1lnf11IGk+P9Zh+tOZvmTChfwehx4wqfS3JSXZ4ja
	 fSGb21zCeU+pUsVFA+Fc5TnsLnBFuZguk9pWxi8RSM++5WTYYr2skQUNLfyf5KA4BCwmG
	 jBGzL6I9D0L1q2ybh/PgZgtWAtZ16PvFsjKVDbBRBqwE59CUgAWzZa3qozkF6lfivRATG
	 XyLDEjy7jfcnt3UJCcctDJLhpM3xJvdQW3CzNrvApHLaQpx+hxXr00A/vna6W2kADXvnD
	 MO0ykvKgbHSUCIqQt45xhVQYz4E7DaIEnpRMNMQFZohL4ML2vpW73nzETbyIeCqK5vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZHcCL9+u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F246606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 16:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F246606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZHcCL9+u
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-560369c1dbbso22931cf.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 08:34:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797611666; cv=none;
        d=google.com; s=arc-20260327;
        b=eX55qTTgp5FGNVBqgF5gMfSJk/LcYRx1sWgUVXKTngUVoHB7NDO5NaB62gX+jRUMXw
         qLozT6ICmQsbeWdqHkrC9A7Bg78Um+t/RzmoNL/wSiqIT3gOu4pBPHdxkv17Hr+nr9mM
         zmjTDpBoyzRnsvtx2Q++vfhVZIHgDgHgmA1A9lfn1FHgENFx5Hs5TZOq1Hy98aj7dymz
         F+ikVSqBvMDIEDpJxZV/sBeVOk4az2bIRC0UZDE2hgdhE67raPMcZyE0iBtd5NsSkmr4
         g3KTiyPM4/1L278Z+2Qbz9Jn9G0rzTrGDogRIcP5hAvWxe8NLvHIc9fpc2OHFmNo6o6C
         CE9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        fh=RUUO6cMoDZOtb77I5eoNAJRSj+KPch+oIXumhZovDVA=;
        b=bnyPfwddMDh0hMpdsgr6Rx3sDuIPn6iXTzJ22Ii04/BUUdLBTPKUQcc8i9DAlVzRwK
         bfjcZorjfJfIODpk3gQwU+8fLHjtbwYgFcIWgzERCqhuUY+MFs3gBKRMsL9sec3b4mhk
         VCBHtdgDsYtb1lirzcT7x4Fzt5B0p8wYw5zxyeFzM+BZ+AWL6lrKx7Eg523c3ZE3n3MZ
         WUf0r1DOm6DpTO4TS2QZ+TYpKsjnXYHgerK9ZSR5jHpU0S4aoGwxGhTu5ytcGmFke5yL
         zjBxR8t1flcvtPFxmeT+21Tc0+PdG9FVWA2w5ipDSMhv7M5ip7IBW/DVtyWXDL+/rnSA
         VcIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797611666; x=1798216466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        b=ZHcCL9+uxxss1af2lgVG1kkYzOtmbqKRw0MQkSF9jVbL2PrYBovYShZz+iN+tYxy8+
         1jcqzll+itAp99FUuavnIa7Rsv7NDNm0Bt5F2IKDaHoU9O1QOZei9IXBnPO8fT2kbO7S
         mlhxyBjRRk+r/fiy742OmVgPvCzbpNaZhlx3ML3rkjCSOSUBZCo/nr+io0R3RrUKy+U1
         MVe6RAFMI/MKvtzPpKEGzc4lb0VeeHKHg95Fa9DW1VU1szwvCRRafgp3q6abfZD1q1KR
         6p/3jF8WjT/edyM3mNmz3biREDGvQMwoCC4eDAnc9rWVdJjMvdczgVCxP1oo182mKC83
         QKqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611666; x=1798216466;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/F95ZTF7a1XYh7gJmZI05lMWV8Xwz7Nf4CM0yo0J9ak=;
        b=OwnBWiT0k6vPqX6OKPwhBZqvlKglURgcdPeJ41xjE13YGmUPmFHtkySs6azj15OnA1
         Tq+z8z6lUCXE7w6OIV8C4skBB57cYiBFGRSG6tNYYyKzC8/A0btoQyMEWFzhYoXTR7qW
         xEebZJBcOnYMYo058UZbH8UcA/Jn1lb152a6MPT6F4X0ghRE2qc1k7MZJxJy7JaPUb9i
         YccfKqZgrj2US9az7g6KiWEnXAPxNDLV45wT38//YaVsWHx6Ka7efHEzW3wOhKAaBbs1
         P74Cik5tw9d0myiQ/WlbBqZIKacQcA+XGTUK1vRxXNaYLopz4uWcuzeBGNOYvIMSCRaM
         4R0Q==
X-Forwarded-Encrypted: i=1; AL+hErG5gprohx44FnOiYAF/j+eIIJ1v5PQPuCpTOek1Zry9bkWEYvI4zVZMWtTN7kA7zBHS8IakDGb/X2Wn4THM@vger.kernel.org
X-Gm-Message-State: AB4q+uEXaLs5a3PEz7njwrabs5y2aragD9xGsoj9PsAN5lEvKq/7f0cT
	CItE5zT7BhIc7E88Pq99dvERY+ZCqlurSprrDSue8hA1XzDom79vJEOeEot6MMEE66nbuUyzzCN
	60UrCfUdyZVodoqacvwLaqRCbHzrbjKUD5tXQFHdD
X-Gm-Gg: AZFdTZeLnJF85DWz9yrVd4ymZZPz8T5vR5wCZXM1y0QhiUF292+2gnu+DuDAFtc1xUn
	K999dPxlgvmU32CFcYZjG8CwDZxAZULtScF+nLtkhSR2FXiVaFoeJbYjSW84x+daIWBnqSbwd+W
	QqXwSLs3rB2wGn3Hairc9cQaxTAx3MYYOjIWqaqIiV2XrM6KhB6+biqVBcSJMPu3YXs3HYxLhRv
	/OrvWkQoAZq0tjWtT3Ad88iwsxCdsrSa6FX7QMfmiOM7l/YaKmDrVE0kL3o8s8nfjvEdbN7qQFs
	BGFy3HcU2zb7APsugTmlwgcbiA8kTBsBK+y/Xp6piTj+nU+gkxwo/PrDGxlfs7PGJholgJu/X9J
	2A4aapazPauf6Vb45W1wI+R5R/8a0Xtx9RqM/ZK0+WlUMIJVS5rsRiAj+toxcT6Feu4tA0diLwj
	XPGRBmCB6g+sRVLsPG
X-Received: by 2002:a05:622a:480e:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-560671b9804mr269361cf.7.1797611665289; Fri, 18 Dec 2026
 08:34:25 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com> <20261217155756.3506853-4-surenb@google.com>
 <ayVHNPdWoUnB2ebI@gremlin>
In-Reply-To: <ayVHNPdWoUnB2ebI@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:34:13 -0800
X-Gm-Features: Aa3M54oomYAomF81wAhPg3aIEpRiI-kSkPk07jHu-HkAzoSoVpYmgFjWF5jFz1w
Message-ID: <CAJuCfpGdHkiNt3upOcmverxfAx6-W3sjk3NbgqUEjfg1Obw_gg@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] mm/vma: handle !CONFIG_MMU consistently in VMA
 locking APIs
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
	rppt@kernel.org, mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:48=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 17, 2026 at 07:57:54AM -0800, Suren Baghdasaryan wrote:
> > Per-VMA locks are not used on !CONFIG_MMU: vma_mark_attached() and
> > vma_start_write() are no-ops, so vma->vm_refcnt stays zero and
> > vma->vm_lock_seq is never set. Several public VMA locking APIs do not
> > handle !CONFIG_MMU explicitly:
> >
> > - vma_start_read_locked_nested() (and vma_start_read_locked()) attempts
> >   to increment vma->vm_refcnt, which always fails on !CONFIG_MMU becaus=
e
> >   vm_refcnt is zero, rather than returning false up front.
> >
> > - vma_start_read_unlocked() falls back to taking mmap_read_lock(),
> >   looking up the VMA, and calling vma_start_read_locked() only to alway=
s
> >   return NULL on !CONFIG_MMU.
> >
> > - lock_next_vma() finds a VMA and calls vma_start_read(), which sees
> >   vm_refcnt =3D=3D 0 and returns -EAGAIN, causing lock_next_vma() to lo=
op
> >   indefinitely on !CONFIG_MMU.
> >
> > - vma_end_write_all() invokes __mm_reset_vma_seqcounts() on mm_lock_seq
> >   wraparound even though vma->vm_lock_seq is never used on !CONFIG_MMU.
> >
> > Handle !CONFIG_MMU explicitly across these APIs:
> >
> > - Return false from vma_start_read_locked_nested() and NULL from
> >   vma_start_read_unlocked() on !CONFIG_MMU.
> > - Return ERR_PTR(-EOPNOTSUPP) from lock_next_vma() on !CONFIG_MMU.
> > - Skip __mm_reset_vma_seqcounts() in vma_end_write_all() on !CONFIG_MMU=
.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> One small comment below about desired follow-up but LGTM so:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Thanks!

>
> > ---
> >  include/linux/mmap_lock.h | 21 +++++++++++++++------
> >  mm/mmap_lock.c            |  9 +++++++--
> >  2 files changed, 22 insertions(+), 8 deletions(-)
> >
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index e42f391a8ab7..8013e3d6dfa4 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -244,15 +244,20 @@ static inline void vma_refcount_put(struct vm_are=
a_struct *vma)
> >   * This functionality is used to obtain vma read lock and drop the mma=
p read lock.
> >   *
> >   * VMA can't be detached while we are holding mmap lock, therefore in =
practice this
> > - * function can fail only when there are so many readers that vm_refcn=
t overflows.
> > - * The failure case is very unlikely and is already annotated as such =
internally.
> > + * function can fail only on !CONFIG_MMU or when there are so many rea=
ders that
> > + * vm_refcnt overflows. The failure case is very unlikely and is alrea=
dy annotated
> > + * as such internally.
> >   *
> > - * Returns true if the vma is now read-locked, false on vm_refcnt over=
flow.
> > + * Returns true if the vma is now read-locked, false on !CONFIG_MMU or=
 vm_refcnt
> > + * overflow.
> >   */
> >  static inline bool vma_start_read_locked_nested(struct vm_area_struct =
*vma, int subclass)
> >  {
> >       int oldcnt;
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return false;
> > +
> >       mmap_assert_locked(vma->vm_mm);
> >       if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_re=
fcnt, &oldcnt,
> >                                                             VM_REFCNT_L=
IMIT)))
> > @@ -543,9 +548,10 @@ static inline void vma_rcu_iter_init(struct vma_rc=
u_iter *rvmi,
> >   * Locks next vma pointed by the iterator. Confirms the locked vma has=
 not
> >   * been modified and will retry under mmap_lock protection if modifica=
tion
> >   * was detected. Should be called from read RCU section.
> > - * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if =
the
> > - * process was interrupted or -EOVERFLOW if the VMA has too many reade=
rs, in
> > - * which case the caller may fall back to using the mmap lock.
> > + * Returns either a valid locked VMA, NULL if no more VMAs, -EOPNOTSUP=
P on
> > + * !CONFIG_MMU, -EINTR if the process was interrupted or -EOVERFLOW if=
 the VMA
> > + * has too many readers, in which case the caller may fall back to usi=
ng the
> > + * mmap lock.
> >   */
> >  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> >                                    unsigned long from_addr);
> > @@ -602,6 +608,9 @@ static inline void vma_end_write_all(struct mm_stru=
ct *mm)
> >       mmap_assert_write_locked(mm);
> >       mm_lock_seqcount_end(mm);
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return;
> > +
> >       /*
> >        * VMA seqcounts are not updated on unlock, so once the mm seqcou=
nt has
> >        * wrapped, any VMA still carrying a sequence number from before =
the
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index 785ebd909c18..af0f46fa7af3 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -386,14 +386,17 @@ struct vm_area_struct *lock_vma_under_rcu(struct =
mm_struct *mm,
> >   * looked up, if a stronger guarantee is required, take an mmap_lock.
> >   *
> >   * Return: If a VMA exists which spans @address, return that VMA, read=
-locked.
> > - * If no VMA is mapped there or, very unlikely, a reference count over=
flow
> > - * occurred, return NULL.
> > + * If no VMA is mapped there, VMA locks are unavailable (!CONFIG_MMU),=
 or, very
> > + * unlikely, a reference count overflow occurred, return NULL.
> >   */
> >  struct vm_area_struct *vma_start_read_unlocked(struct mm_struct *mm,
> >                                              unsigned long address)
> >  {
> >       struct vm_area_struct *vma;
> >
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return NULL;
> > +
> >       /* Fast path: return stable VMA covering 'address': */
> >       vma =3D lock_vma_under_rcu(mm, address);
> >       if (vma)
> > @@ -467,6 +470,8 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >       int err;
> >
> >       RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> > +     if (!IS_ENABLED(CONFIG_MMU))
> > +             return ERR_PTR(-EOPNOTSUPP);
>
> Again, would be nice to eliminate these things, but can be a follow up :)

If what you mean is eliminatig ERR_PTR return then it's done later in
the series for this function.

>
> >  retry:
> >       /* Only trust the iterator's position if the tree cannot have cha=
nged. */
> >       if (vma_rcu_iter_maybe_changed(rvmi)) {
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
>
> --
> Cheers, Lorenzo
