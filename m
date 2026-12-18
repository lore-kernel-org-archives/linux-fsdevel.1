Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611536;
	b=tq95wXK5knvOGrzDQNucvcWs+FKISYnIDiBvH0bubQ6UuGRohrJpSBvZ0ztB9y7ZbqFC
	 OK/c1/pXxAJIDH8yXkwL7vUtzEQRGkoDppoKlEtGlMq3JOlIPT/rWjDgvUgg33kcSoQnB
	 ow/9kg1q+jYhAlABKOqptRdl7DhEAfe2cEsdO6SH8Rvz5KY92axa/twR+EIKhE7nWvfQ5
	 rEv0MqJ4lACUIXNHeIBhLvCTn6hsiAlAWt+TI2lxW7YQ/cIsyOmpyUhzBtKwHbeWfmgca
	 9DJwJBXqYxpV1NNgM+COy+3ecilh9cRxnhyBFGrOmvHAGOuhJqQrZyjAegw5xHPiLqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sOSFvkn0lhiss0hCg0o8fujN1k6I1+JjeIePZBXACIk=;
	b=nGzCQCmWeGs0rDDGQdhJB5lj2dKHX6rWKMid9V069lZfbqGaip5pIkkiu2MzQpLfYrAm
	 evCFqA1yGQ1PhoZzIBKRwiSng+IKZN9ITw2cTjNUi5dB7zoV3VAjvjQAatssZiKdmFDHF
	 1iHbdwY09LwvHZBox0T4GfWHhyBUWjlzf87C98xk5KZk625jDuf8+n9ifGXObLPWqLQHq
	 HUpLKZ95/dXV2UEVzP/B2khH+WKJ1sHwf7izNTBCnop5fEjGw0LQhIRhLY1+4aS2owUYQ
	 SfUqIUcSbIXb3csDWuqB3a5GFE6FkEdi7vo7UY1NMHLI/EJh3ZydBVMS9aZyASLB/Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UltVyzUQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A82A606A32F
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 16:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A82A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UltVyzUQ
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5605ae666fcso20131cf.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 08:32:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797611534; cv=none;
        d=google.com; s=arc-20260327;
        b=EOHN/zNeSKyDk0l6mnPZixjvGKvmA5uBfHY8PcjccvUQZXjP1duKOoX2k+XMACOm+W
         RZVHtCrSv5uMtcWt6cZXa1yFHpYgxwm4tW5WqNYYf0LVbOh5dlRf3RXbMr3tMhVvRr4z
         lLFBtAxKZ6jtWQQpojKqENcbKD70HUckbr9GbbZkAKcGhxiShIOBpgziuNEKbjjq/6mO
         fqQ9iSs5Q6GvZn7ILbpPf+s+8fcQWeK9KXTwo0vxID0EzLV+SOnOOYC1WhY4ru0AKth2
         nqTrtOL+sfU2YO+pmNj+4uABTBQND5vEcL5z7+oUBIl6F9c3Tn9IUPQdfBhjZ9kjY423
         y16A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sOSFvkn0lhiss0hCg0o8fujN1k6I1+JjeIePZBXACIk=;
        fh=yhFqdxF91q2uQuDDRQAbHNLx1ZSGQf4sR5kp2atP2Ec=;
        b=h/+a/MjibSi5btO17zjSixw/PmLWgPPjN3j1Hu/tY8Q5Tl6i12Wl0MTdDOOk+3ETHf
         A08P1Fnwpw7uuinxtHvDoapzoMhgbLh/gWznnjECD7YVcWdeBhPvH5Sh7AQvrOdvjxOz
         fEhHjcp1w40mLkyxQAv2I14K6Owb2/ToJkPjQEH4w1Ru9q4DXemM1sE+UQ9/KhOu5lcw
         i5xPtEnnDnSCLjKTBnme1h5z9Q8VSWVirXoNKys0YP0MRy+xwhxiCBUj6xQriYDxSKJp
         SLtD5CIJ6tQXPpD+MDREGfc2FjETDUfiF3SgK3MNdtVa7b2azFdG9VCQ8VwjxGpEs9ao
         zM2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797611534; x=1798216334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sOSFvkn0lhiss0hCg0o8fujN1k6I1+JjeIePZBXACIk=;
        b=UltVyzUQgotObeFSlkniuMf/A5QGoh4WO+vczLPDiOX9mZSVv3w9MjjlICMgZmZGKa
         RJ+Xm+Yaw6FnsyqRnSj6WY6Hk+NUOiiXJo6v9CB0Tsoj5PeedpTsgByqpsKhJva0KRZP
         s4lgrpOfr55a7GCkQcuOiu2m16mF+9OLOyfMGKHdLKBM0v4C6SIiBOAZEisuakmerBDj
         5lnGY8DOvj/diWGA7YCxT68wC/FQ+a85/7C6DsqRhnOynY8qlHK1zYRTXIu30QIrAn+E
         CyNCiXF+eY3rULhSCZJHg5oZoV2G+4XUrCQMn2ygaYyE7C9BAm4VyAPBSJrHVaqr6XVY
         p9XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611534; x=1798216334;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sOSFvkn0lhiss0hCg0o8fujN1k6I1+JjeIePZBXACIk=;
        b=VrgKYcjqtxlY396CVKpYTNXg0ZnGxP5wO3uDEls7Wf6HPOgqkmxrQISMEoLgL1H6N8
         sQSnaZGR8EaQ+iuxLzau7Bs1NeGXj3bi2v/vMVIeT3Z22ABbeY9nZVqvKbVlCQtbIjVg
         iAWnO6B2Q2ElAQL55giO4KOiiLBklwFWxhlOYkWAmhJs8bo1Fi1mrH8Rltbdd1F8P2dZ
         3/FBjoI35i8OET3MU1rG4/iftxxsqR5OUqAbqWCvaIb8OnuVfKytOTh5TOJRx+TOuQK9
         TGLRLtPdw+wfNdN36U+42xpaJfr++sHhblXK6gjSNCJ+M0ypZ+su17+hrddEPoXC/XhA
         uxzA==
X-Forwarded-Encrypted: i=1; AL+hErG3ELONWn0WanMa5occyngxdYTXY83tm+97HNs+cGyw+Q+TRiJwHBjqaPxtpiIiSOM4HOSTfxWUoQjxrZhV@vger.kernel.org
X-Gm-Message-State: AB4q+uFetkOqrvOiU4EwpG5g3N67/VqzyxYt/rYVOycPBpSlBvYdLlSe
	6bsv1GM6PqD9cCwcTHNzNuBVodQ5D+BcfoVoW0fwb1v5LU3hEsl8t6itIyst8v2XKYZfhWvL0iT
	ElZVo/8cB5LOFJTm8B4ojDpVnbzONXUlYZm4FnOVQ
X-Gm-Gg: AZFdTZcWHbkLV58q8WkkYOttObRiN9bFKZQoPNCvinQDjhvCyJhJV1bGkkXkUi36iys
	nAQseEcKw2RXd4+Nyeu3YVbElgagCcSaQV3LMYqdvX3Eq5gdi208SweNxh2oTBNcIAWkUZxPxM6
	saoigtsXkssEmnZ+jIY4Cm2VCqSRWVLrGkWUSNRUdBjXGdNqoTcCHpDxLMXohV6MC0PvbXGmhTq
	ZRmvEfcnhl/TWm00StamSYJHV9MoZBgoTRCQg1mgySF+MyYrky+cPaQVdcbJQMskEITqSsIchIs
	xgjVbAM7m22xxXRbI1qXq5gvIaEr9U6vsZSsKVbj93TtaQ77+zYp/wjxzBo9obgvHsWZAbI+mvg
	FYtssysHBazgidKYbPPEPxaFcwXfY3ylVwTzH1f6rL1LVauGN0POqcVqDP2buEBmEAuQiuVkcsp
	g87XGQyUrUP0ep3qQiHv6gjICxZS58qOpy88bFJQ==
X-Received: by 2002:a05:622a:6f18:20b0:532:eff8:3491 with SMTP id
 d75a77b69052e-56067102d95mr396781cf.14.1797611533678; Fri, 18 Dec 2026
 08:32:13 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217155756.3506853-1-surenb@google.com> <20261217155756.3506853-3-surenb@google.com>
 <ayVAhBV89BlkkKf1@gremlin>
In-Reply-To: <ayVAhBV89BlkkKf1@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 18 Dec 2026 08:32:01 -0800
X-Gm-Features: Aa3M54qYcShsAI89dLRdiWhH6zPAqS_pMiB_8IqnvSk8FK0X-fbtsMTlpybBzzc
Message-ID: <CAJuCfpGox0bP6R1WjnwShGpqtYB+bg-xNeRfMfZzL-LLFWDj9Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] mm/vma: return distinct error codes from vma_start_read()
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

On Fri, Dec 18, 2026 at 6:34=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 17, 2026 at 07:57:53AM -0800, Suren Baghdasaryan wrote:
> > vma_start_read() takes a VMA pointer and returns that same pointer on
> > success, while reporting failure in two ways: ERR_PTR(-EAGAIN) if the V=
MA
> > got detached, in which case the lookup should be repeated, and NULL for
> > everything else. The latter lumps together a write-locked VMA, which is
> > worth waiting for by taking the mmap lock, and a vm_refcnt overflow,
> > which is not going to go away by retrying.
> >
> > Change vma_start_read() to return an int instead of a VMA pointer: 0 on
> > success and a distinct negative error code for each failure:
> >
> >   -EAGAIN     the VMA got detached, repeat the lookup;
> >   -EBUSY      the VMA is, or appears to be, write-locked;
> >   -EOVERFLOW  the VMA has too many readers.
> >
> > Use -EOVERFLOW for the vm_refcnt overflow reported by lock_next_vma() t=
oo
> > and update its users in fs/proc/task_mmu.c accordingly.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>
> Very nice and LGTM so:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> > ---
> >  Documentation/mm/process_addrs.rst |  8 +++--
> >  fs/proc/task_mmu.c                 |  4 +--
> >  include/linux/mmap_lock.h          | 19 ++++------
> >  mm/mmap_lock.c                     | 56 ++++++++++++++++++++----------
> >  4 files changed, 50 insertions(+), 37 deletions(-)
> >
> > diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/proc=
ess_addrs.rst
> > index 04b649818cc1..e62924d0d437 100644
> > --- a/Documentation/mm/process_addrs.rst
> > +++ b/Documentation/mm/process_addrs.rst
> > @@ -801,9 +801,11 @@ reference counter and sequence numbers belonging t=
o the containing
> >  :c:struct:`!struct mm_struct` and the VMA.
> >
> >  Read locks are acquired via :c:func:`!vma_start_read`, which is an opt=
imistic
> > -operation, i.e. it tries to acquire a read lock but returns false if i=
t is
> > -unable to do so. At the end of the read operation, :c:func:`!vma_end_r=
ead` is
> > -called to release the VMA read lock.
> > +operation, i.e. it tries to acquire a read lock, returning 0 on succes=
s or a
> > +negative error code if it is unable to do so: ``-EAGAIN`` if the VMA g=
ot
> > +detached and the lookup should be repeated, ``-EBUSY`` if the VMA is
> > +write-locked, or ``-EOVERFLOW`` if there are too many readers. At the =
end of the
> > +read operation, :c:func:`!vma_end_read` is called to release the VMA r=
ead lock.
> >
> >  Invoking :c:func:`!vma_start_read` requires that :c:func:`!rcu_read_lo=
ck` has
> >  been called first, establishing that we are in an RCU critical section=
 upon VMA
> > diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
> > index 1a3e04c4fd78..c7394f80157e 100644
> > --- a/fs/proc/task_mmu.c
> > +++ b/fs/proc/task_mmu.c
> > @@ -219,7 +219,7 @@ static struct vm_area_struct *proc_get_vma(struct s=
eq_file *m, loff_t *ppos)
> >       /* Store previous position to be able to restart if needed */
> >       priv->last_pos =3D *ppos;
> >       if (IS_ERR(vma)) {
> > -             if (PTR_ERR(vma) =3D=3D -EAGAIN && fallback_to_mmap_lock(=
priv, *ppos))
> > +             if (PTR_ERR(vma) =3D=3D -EOVERFLOW && fallback_to_mmap_lo=
ck(priv, *ppos))
> >                       goto retry;
> >
> >               /* Advance to avoid spurious buggy seq warning in dmesg *=
/
> > @@ -541,7 +541,7 @@ static struct vm_area_struct *query_vma_find_by_add=
r(struct proc_maps_locking_ct
> >               return vma;
> >       }
> >
> > -     if (PTR_ERR(vma) =3D=3D -EAGAIN) {
> > +     if (PTR_ERR(vma) =3D=3D -EOVERFLOW) {
> >               /* Fallback to mmap_lock on vma->vm_refcnt overflow */
> >               mmap_read_lock(mm);
> >               vma =3D find_vma(mm, addr);
> > diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> > index bada7a03ddf4..e42f391a8ab7 100644
> > --- a/include/linux/mmap_lock.h
> > +++ b/include/linux/mmap_lock.h
> > @@ -246,6 +246,8 @@ static inline void vma_refcount_put(struct vm_area_=
struct *vma)
> >   * VMA can't be detached while we are holding mmap lock, therefore in =
practice this
> >   * function can fail only when there are so many readers that vm_refcn=
t overflows.
> >   * The failure case is very unlikely and is already annotated as such =
internally.
> > + *
> > + * Returns true if the vma is now read-locked, false on vm_refcnt over=
flow.
> >   */
> >  static inline bool vma_start_read_locked_nested(struct vm_area_struct =
*vma, int subclass)
> >  {
> > @@ -260,17 +262,7 @@ static inline bool vma_start_read_locked_nested(st=
ruct vm_area_struct *vma, int
> >       return true;
> >  }
> >
> > -/*
> > - * Use only while holding mmap read lock which guarantees that vma loc=
k is not
> > - * contended (nobody can concurrently write-lock the vma). vma_start_r=
ead() need
> > - * not be used in such cases, as the mmap lock already excludes VMA wr=
iters so
> > - * its sequence number checks are redundant.
> > - * This functionality is used to obtain vma read lock and drop the mma=
p read lock.
> > - *
> > - * VMA can't be detached while we are holding mmap lock, therefore in =
practice this
> > - * function can fail only when there are so many readers that vm_refcn=
t overflows.
> > - * The failure case is very unlikely and is already annotated as such =
internally.
> > - */
> > +/* See vma_start_read_locked_nested(). */
> >  static inline bool vma_start_read_locked(struct vm_area_struct *vma)
> >  {
> >       return vma_start_read_locked_nested(vma, 0);
> > @@ -551,8 +543,9 @@ static inline void vma_rcu_iter_init(struct vma_rcu=
_iter *rvmi,
> >   * Locks next vma pointed by the iterator. Confirms the locked vma has=
 not
> >   * been modified and will retry under mmap_lock protection if modifica=
tion
> >   * was detected. Should be called from read RCU section.
> > - * Returns either a valid locked VMA, NULL if no more VMAs or -EINTR i=
f the
> > - * process was interrupted.
> > + * Returns either a valid locked VMA, NULL if no more VMAs, -EINTR if =
the
> > + * process was interrupted or -EOVERFLOW if the VMA has too many reade=
rs, in
> > + * which case the caller may fall back to using the mmap lock.
> >   */
> >  struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
> >                                    unsigned long from_addr);
> > diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> > index e2651ebfd689..785ebd909c18 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -217,13 +217,19 @@ static bool vma_seqcount_is_write_locked(unsigned=
 int vma_seq, unsigned int mm_s
> >   * using mmap_lock. The function should never yield false unlocked res=
ult.
> >   * False locked result is possible if vma gets reused and attached to =
a
> >   * different mm before we lock it.
> > - * Returns the vma on success, NULL on failure to lock and EAGAIN if v=
ma got
> > - * detached.
> > + *
> > + * Returns 0 on success (the vma is now read-locked), otherwise one of=
:
> > + *
> > + * -EAGAIN    - The vma got detached from under us. The caller should =
repeat
> > + *              the lookup, it will find a different vma or none at al=
l.
> > + * -EBUSY     - The vma is write-locked. The caller may wait for the w=
riter
> > + *              by taking the mmap lock.
> > + * -EOVERFLOW - There are too many readers. The caller may use the mma=
p lock
> > + *              instead.
> >   *
> >   * The RCU read lock must be held by the caller.
> >   */
> > -static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
> > -                                          struct vm_area_struct *vma)
> > +static int vma_start_read(struct mm_struct *mm, struct vm_area_struct =
*vma)
>
> Nice :)
>
> >  {
> >       unsigned int vma_seq;
> >       unsigned int mm_seq;
> > @@ -241,7 +247,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       vma_seq =3D READ_ONCE(vma->vm_lock_seq);
> >       mm_seq =3D READ_ONCE(mm->mm_lock_seq.sequence);
> >       if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
> > -             return NULL;
> > +             return -EBUSY;
> >
> >       /*
> >        * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
> > @@ -253,8 +259,14 @@ static struct vm_area_struct *vma_start_read(struc=
t mm_struct *mm,
> >        */
> >       if (unlikely(!__refcount_inc_not_zero_limited_acquire(&vma->vm_re=
fcnt, &oldcnt,
> >                                                             VM_REFCNT_L=
IMIT))) {
> > -             /* return EAGAIN if vma got detached from under us */
> > -             return oldcnt ? NULL : ERR_PTR(-EAGAIN);
> > +             /* The vma got detached from under us. */
> > +             if (!oldcnt)
> > +                     return -EAGAIN;
> > +             /* A writer is excluding readers. */
> > +             if (oldcnt & VM_REFCNT_EXCLUDE_READERS_FLAG)
> > +                     return -EBUSY;
> > +             /* Too many readers. */
> > +             return -EOVERFLOW;
> >       }
> >
> >       __vma_lockdep_acquire_read(vma);
> > @@ -284,10 +296,10 @@ static struct vm_area_struct *vma_start_read(stru=
ct mm_struct *mm,
> >       mm_seq =3D raw_read_seqcount(&mm->mm_lock_seq);
> >       if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
> >               vma_refcount_put(vma);
> > -             return NULL;
> > +             return -EBUSY;
> >       }
> >
> > -     return vma;
> > +     return 0;
> >  err_unstable:
> >       /*
> >        * If vma got attached to another mm from under us, that mm is no=
t
> > @@ -301,7 +313,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       vma_refcount_put(vma);
> >       mmdrop_async(other_mm);
> >
> > -     return NULL;
> > +     return -EBUSY;
> >  }
> >
> >  /*
> > @@ -314,6 +326,7 @@ struct vm_area_struct *lock_vma_under_rcu(struct mm=
_struct *mm,
> >  {
> >       MA_STATE(mas, &mm->mm_mt, address, address);
> >       struct vm_area_struct *vma;
> > +     int err;
> >
> >       if (!IS_ENABLED(CONFIG_MMU))
> >               return NULL;
> > @@ -322,19 +335,22 @@ struct vm_area_struct *lock_vma_under_rcu(struct =
mm_struct *mm,
> >       rcu_read_lock();
> >       vma =3D mas_walk(&mas);
> >       if (vma)
> > -             vma =3D vma_start_read(mm, vma);
> > +             err =3D vma_start_read(mm, vma);
> >       rcu_read_unlock();
> >
> > -     if (IS_ERR_OR_NULL(vma)) {
> > +     if (!vma)
> > +             goto inval;
> > +
> > +     if (err) {
> >               /* Check if the VMA got isolated after we found it */
> > -             if (PTR_ERR(vma) =3D=3D -EAGAIN) {
> > +             if (err =3D=3D -EAGAIN) {
>
> So much nicer :)
>
> >                       count_vm_vma_lock_event(VMA_LOCK_MISS);
> >                       /* The area was replaced with another one */
> >                       mas_set(&mas, address);
> >                       goto retry;
> >               }
> >
> > -             /* No VMA at this address, or we failed to lock it */
> > +             /* Failed to lock the VMA */
> >               goto inval;
> >       }
> >
> > @@ -410,7 +426,7 @@ static struct vm_area_struct *lock_next_vma_under_m=
map_lock(struct mm_struct *mm
> >       if (vma) {
> >               /* Very unlikely vma->vm_refcnt overflow case */
> >               if (unlikely(!vma_start_read_locked(vma)))
> > -                     vma =3D ERR_PTR(-EAGAIN);
> > +                     vma =3D ERR_PTR(-EOVERFLOW);
>
> It's be nice to fix up this function too but maybe can be a follow-up.

Ok, I'll look into it after this cleanup is complete.

>
> >       }
> >
> >       mmap_read_unlock(mm);
> > @@ -448,6 +464,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >       struct mm_struct *mm =3D rvmi->mm;
> >       struct vma_iterator *vmi =3D rvmi->vmi;
> >       struct vm_area_struct *vma;
> > +     int err;
> >
> >       RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
> >  retry:
> > @@ -465,19 +482,20 @@ struct vm_area_struct *lock_next_vma(struct vma_r=
cu_iter *rvmi,
> >               goto fallback;
> >       }
> >
> > -     vma =3D vma_start_read(mm, vma);
> > -     if (IS_ERR_OR_NULL(vma)) {
> > +     err =3D vma_start_read(mm, vma);
> > +     if (err) {
> >               /*
> >                * Retry immediately if the vma gets detached from under =
us.
> >                * Infinite loop should not happen because the vma we fin=
d will
> >                * have to be constantly knocked out from under us.
> >                */
> > -             if (PTR_ERR(vma) =3D=3D -EAGAIN) {
> > +             if (err =3D=3D -EAGAIN) {
> >                       /* reset to search from the last address */
> >                       vma_iter_set(vmi, from_addr);
> >                       goto retry;
> >               }
> >
> > +             vma =3D NULL;
> >               goto fallback;
> >       }
> >
> > @@ -499,7 +517,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >
> >  fallback:
> >       rcu_read_unlock();
> > -     if (!IS_ERR_OR_NULL(vma))
> > +     if (vma)
> >               vma_end_read(vma);
>
> All very nice :)
>
> >       vma =3D lock_next_vma_under_mmap_lock(mm, vmi, from_addr);
> >       rcu_read_lock();
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
>
> --
> Cheers, Lorenzo
