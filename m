Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266145;
	b=qkrj/4ZHtTZpGPwAOly5kFTFT/Xmijv57vDPVNKVU0PKwF3XhAU7XsrSREOE+qBOFA7A
	 ZfXaK7vxkyNWzosVbHne2ZWX+LTQyZxkbkYbmAiMfyV7AlD0A3xtkAVrfMJkgxgJyjNoO
	 r1qWSgkIUV1M+kBQ+hXzLAP466S+ZmRSown8S8H2y5inP3Lsjo4qbtxiBEzk1KGcWpNmb
	 qbKlM+WjkvjeFM6MTVmFy8Y1dwTEIwFxkPuHvztOETtTpBJYsTuHGgn+Q3SY8cmbPcHZv
	 3uZUmfoGUkUfRHsWydRmTlbSAGBaFfsHph8o0vwQi72f6f7IpMVj8RDKdo4iUP3zuPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
	b=XlUeV35jPM23rxMkndbuEFcJVcB/9AAmuRWd4JytjCB08LTrtQ8FwRf6wCCJB8nedC+U
	 JrcDZOTbphyuRTLKfUcQQaMT4krYPc1ByeguNy5liz558WG5HLuDCxa21Lcr3dYIGvmZ+
	 TBY/q4Tq4ncQcwpYD/lMgqvDuoj+4JEzbmc+2AOBFtupGm+2CIQyIInAlA9I8chn2BLOz
	 ab6Mo0D5oqYdMKjGsbCyyufsOlkdoOIr6fkudUACb3s8tp6jeiz5LcFa2y1zFMgTg4pxo
	 9E4kpRfPp8dm6BatrHW9q4nMRfWKwu71L9nwncIJBc43GrewjLfMCBG/RaQrLCM9asg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SfhY8ljc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B0D606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 16:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SfhY8ljc
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55c7445cf85so22581cf.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 08:35:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266144; cv=none;
        d=google.com; s=arc-20260327;
        b=cheJoA1Oz5EeN/VXQlplUoaX+q3GS6kblOB2Q/g1pC88YvE5XBYtiLRfK14UZGKEsA
         b5Cmu9pgYMZUpA5+4Ci8pc+NGhmZ8spYuaQWgfj0S5dyogGlosAX+RvReHiAWjeJNMGr
         UbM9XNZH7J7DvGOBpn00qqNNSaYtIw2RnP9RunUJLVKtQfAkLoZYsKmD1FeePOeDzXWJ
         BOKc8bvrOeqcinyRrcVZLCsFidlRgmwLrSmRpPAJxpPziLmi/emMWIPVQRXcctJ+8UsG
         xm2xOtMYKDFL+h5xU2j/bPin7iuDgAi9PZB5X9cWY0MYW7RNMwdh4iIgorl3mDYmlkJ5
         cQ7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
        fh=tesVPu1jj/InE01e2/7wIDahpbUnqokuv6qmYxlltBY=;
        b=c1nmVNzYoOCOdBtIHLW1HzD4xiwFacZJN3vEoSI0vYjPeFOXdL+T0hAQAPDjJ3xbc9
         EGXiLlnL+IYmKD7HnQGUSKJD63h+vvIyevlz0JAD0mh5WFTw1azR7fkm26Ms0AdKMnrX
         o/AbXUtjfAWAumzPdwWtVnmVUa7FqK6c7xuXUbATvQU6+fJOAiDpPX8Kp8tquE9CqeXj
         kKZLsIN4xy5Cjv539XTFmJyxUz86YlwnYeG1keEgP5uQPw8lEAOn3CXrd6zwgJx3OWiZ
         K4TnTtiYatpKnLGq51uZ+KaePfPM4Yv6+xTBpHDNduhdUUjJTO/ETpqMnoR801jV57fR
         Jo5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797266144; x=1797870944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
        b=SfhY8ljc4r5Pqr6PuI3xEuH90kE8GkCIh0RW9j8POREz5gchc/PDPgXs7N8qpUfqhL
         ZkqcmUGxOaK3Sw9DSX1mUTOm4LUFG2rA/Ao1yBOoSVxKn2uArM8BKofQIJmd3GzBukgZ
         yifILVmxkd2Qkn7fU+en4juvVzoB6VG1qKepYFZvmFjMf5HrtnwQPra5x6BSRBeBtML/
         BwKGQzpvbPMzFVK6Uq2g9dWnohbOzpLkVZ/dDzplSNpf2yaUxo/+lJcTVhLA8lh1Mpqj
         g7qi6+2b/7lLcHATVmVzW8faZPFY6A/06tyZdmEFtNIvvMXMSfMnpQ5Xxay58lLFfIt6
         YvIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266144; x=1797870944;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW5iYoE5MkfDXuypcYmE4IhqC1jbuu4VcyB4BLcGvlI=;
        b=CsLJf41BonR6fJu214yn76Zzl85DOx9kY3G4C7hFKrGCLOOIWV0kwlZEFqdbn7S/1v
         S7ZOeQN6cCMCFmLGJBLKPXQVDW2mCkpNtBvaRz77OdZT7fn3MsDhYMPSYIOiaZbrlVTe
         SLcjw7T0FJUi615o9nR+lqypN37D8FA+3Q4jWdiqhX4NPLtYcASTRnYDudYGt2Zpctss
         V+auUDfuuGcWZx5jZI8ftJrtdwOMHvYGFCIW2Ex/vO4nBTuxaQo3syFGgegx3P/pnHad
         di2Vhd81zQBo/iV30+6NiIBq7NMCp8kfFCB6HolDufIM4GOgfW+TtBY0QR34+ThpqK97
         ak9w==
X-Forwarded-Encrypted: i=1; AL+hErGvRS1kEbZVWJI9dfPLLbf7i3kyZ4kmkviqyot3qi+QGNKKo0P96KAihgI96jk6ZcbkRi4lkk3IhzGX1Dev@vger.kernel.org
X-Gm-Message-State: APuU4Z93bRQhz7oBWuijnB2nfVUUZvGuVbrg7leg2eQI92M/PD5rOZvA
	9k6SNr9gtByGFLDumJQ4OvLJ+TGBsKKmdBv1qhSLH0Jp+Z1TRVfostzuF5/3fABPSbPrdoMDuPQ
	OOEfebnfGJvuKuFzdWqhgnKMBzXqD9x0E+dD+bsNh
X-Gm-Gg: AZFdTZf/m+VKhP1Tnuqm1EATsLK1cPUs1pnKqa+GbtNKap5YdM6A4zFT0ku3wQahiXj
	hGYBdycpeBG7bsPlZCovJgIwCqJtTUNNshw9iAt9hvs5i7g/TxHnnNkFJmLZbxao+8LBh8y5Iy7
	g+99uDlhTZVW6V0fh0DsfOyyuLpMpVvqnPVIqOSkr1eoIwbNH0RfC9jc59S5AMMbOsWu+vt8+/v
	LMDml9mwJIbrvKgYeSdGUkfjCyGstqZxHIfoRAAqPSYkRDaq0psZytpkDTgdgxbMGl4a0U8/rFj
	X7Yfu7qF7mONefSMgkEQ05CepONoVhv3pj508J2e+slpqXh6BM5iyFpmfG2iRfvNETJQ/uPUsS2
	2XkaaztYBNhByCxyhwpRQykU+UVilpU/vcNY3IauDk5PDp40u1/GPbyqt0iWRpBz9dmLct5yQf1
	4Xlwxosg4Aud6N2qhJ
X-Received: by 2002:a05:622a:7915:10b0:560:2907:1a61 with SMTP id
 d75a77b69052e-56029071e6amr5649081cf.31.1797266143414; Mon, 14 Dec 2026
 08:35:43 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-3-surenb@google.com>
 <ax_kE5jcHZkROhBt@gremlin>
In-Reply-To: <ax_kE5jcHZkROhBt@gremlin>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 14 Dec 2026 08:35:24 -0800
X-Gm-Features: Aa3M54p8_I4TvMysYbcjfPDLjEwnEHm5AwHgEn2sOLOqt8Aw214DixSTjzFPDdU
Message-ID: <CAJuCfpF488U4hoA9oG=GOA_qi7H0iudXE--VFAba=Ni6=kqx6A@mail.gmail.com>
Subject: Re: [PATCH 2/4] mm/vma: return distinct error codes from vma_start_read()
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

On Mon, Dec 14, 2026 at 4:43=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Sun, Dec 13, 2026 at 06:21:23PM -0800, Suren Baghdasaryan wrote:
> > vma_start_read() reports failure in two ways: ERR_PTR(-EAGAIN) if the V=
MA
> > got detached, in which case the lookup should be repeated, and NULL for
> > everything else. The latter lumps together a write-locked VMA, which is
> > worth waiting for by taking the mmap lock, and a vm_refcnt overflow,
> > which is not going to go away by retrying.
> >
> > Give each failure its own error code and stop returning NULL from
> > vma_start_read():
> >
> >   -EAGAIN     the VMA got detached, repeat the lookup;
> >   -EBUSY      the VMA is, or appears to be, write-locked;
> >   -EOVERFLOW  the VMA has too many readers.
> >
> > Use -EOVERFLOW for the vm_refcnt overflow reported by lock_next_vma() t=
oo
> > and update its users in fs/proc/task_mmu.c accordingly.
>
> OK this is good but it doesn't go far enough :))
>
> ERR_PTR() is a code smell IMO, it's really easy to screw up and dereferen=
ce
> these things, and since we're eliminating a NULL VMA return, can we pleas=
e just
> change the function signature to return an error code?

That's a good idea, especially since vma_start_read() takes the VMA as
an input, so the caller already knows which VMA we are locking. Will
make the change. Thanks!

>
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
> >  Documentation/mm/process_addrs.rst |  8 +++++---
> >  fs/proc/task_mmu.c                 |  4 ++--
> >  include/linux/mmap_lock.h          | 19 ++++++------------
> >  mm/mmap_lock.c                     | 32 +++++++++++++++++++++---------
> >  4 files changed, 36 insertions(+), 27 deletions(-)
> >
> > diff --git a/Documentation/mm/process_addrs.rst b/Documentation/mm/proc=
ess_addrs.rst
> > index 04b649818cc1..e2f00cf3f12c 100644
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
> > +operation, i.e. it tries to acquire a read lock but returns an error p=
ointer if
> > +it is unable to do so: ``-EAGAIN`` if the VMA got detached and the loo=
kup should
> > +be repeated, ``-EBUSY`` if the VMA is write-locked, or ``-EOVERFLOW`` =
if there
> > +are too many readers. At the end of the read operation, :c:func:`!vma_=
end_read`
> > +is called to release the VMA read lock.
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
> > index e2651ebfd689..83dda71b59c4 100644
> > --- a/mm/mmap_lock.c
> > +++ b/mm/mmap_lock.c
> > @@ -217,8 +217,16 @@ static bool vma_seqcount_is_write_locked(unsigned =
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
> > + * Returns the read-locked vma on success, otherwise one of:
> > + *
> > + * ERR_PTR(-EAGAIN)    - The vma got detached from under us. The calle=
r should
> > + *                       repeat the lookup, it will find a different v=
ma or
> > + *                       none at all.
> > + * ERR_PTR(-EBUSY)     - The vma is write-locked. The caller may wait =
for the
> > + *                       writer by taking the mmap lock.
> > + * ERR_PTR(-EOVERFLOW) - There are too many readers. The caller may us=
e the
> > + *                       mmap lock instead.
> >   *
> >   * The RCU read lock must be held by the caller.
> >   */
> > @@ -241,7 +249,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       vma_seq =3D READ_ONCE(vma->vm_lock_seq);
> >       mm_seq =3D READ_ONCE(mm->mm_lock_seq.sequence);
> >       if (vma_seqcount_is_write_locked(vma_seq, mm_seq))
> > -             return NULL;
> > +             return ERR_PTR(-EBUSY);
> >
> >       /*
> >        * If VM_REFCNT_EXCLUDE_READERS_FLAG is set,
> > @@ -253,8 +261,14 @@ static struct vm_area_struct *vma_start_read(struc=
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
> > +                     return ERR_PTR(-EAGAIN);
> > +             /* A writer is excluding readers. */
> > +             if (oldcnt & VM_REFCNT_EXCLUDE_READERS_FLAG)
> > +                     return ERR_PTR(-EBUSY);
> > +             /* Too many readers. */
> > +             return ERR_PTR(-EOVERFLOW);
> >       }
> >
> >       __vma_lockdep_acquire_read(vma);
> > @@ -284,7 +298,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       mm_seq =3D raw_read_seqcount(&mm->mm_lock_seq);
> >       if (unlikely(vma_seqcount_is_write_locked(vma_seq, mm_seq))) {
> >               vma_refcount_put(vma);
> > -             return NULL;
> > +             return ERR_PTR(-EBUSY);
> >       }
> >
> >       return vma;
> > @@ -301,7 +315,7 @@ static struct vm_area_struct *vma_start_read(struct=
 mm_struct *mm,
> >       vma_refcount_put(vma);
> >       mmdrop_async(other_mm);
> >
> > -     return NULL;
> > +     return ERR_PTR(-EBUSY);
> >  }
> >
> >  /*
> > @@ -410,7 +424,7 @@ static struct vm_area_struct *lock_next_vma_under_m=
map_lock(struct mm_struct *mm
> >       if (vma) {
> >               /* Very unlikely vma->vm_refcnt overflow case */
> >               if (unlikely(!vma_start_read_locked(vma)))
> > -                     vma =3D ERR_PTR(-EAGAIN);
> > +                     vma =3D ERR_PTR(-EOVERFLOW);
> >       }
> >
> >       mmap_read_unlock(mm);
> > @@ -466,7 +480,7 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu=
_iter *rvmi,
> >       }
> >
> >       vma =3D vma_start_read(mm, vma);
> > -     if (IS_ERR_OR_NULL(vma)) {
> > +     if (IS_ERR(vma)) {
> >               /*
> >                * Retry immediately if the vma gets detached from under =
us.
> >                * Infinite loop should not happen because the vma we fin=
d will
> > --
> > 2.56.1.987.g2ec0ab4260-goog
> >
>
> --
> Cheers, Lorenzo
