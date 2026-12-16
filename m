Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797434104;
	b=Ciyfcm1YkHlLLFzW2z3TFKWidCa0LpDZK821BlZeEUhzXJ09lJvreaa/bisHH2MKSNAb
	 Yn8E4aAHXVQ80ponfIv3xNuqOt4VYAwv50VtaLsvdTb0NmvnDesnye+iKJ8AuHmXTswXI
	 VOkC5rcVpaFfu85gIMTf9RtWK7vHXpA1M6DWME+cpNgBMB9x0gXU7v1it1N7ir5gL1FzU
	 D81J/SsyxhHz6cuBF7swM5APg5CAC3jSCIn+Pd1plV69GRmIFbZCEdxUQ3Nu5Oc9+8F+K
	 y+7005IM353uMCNcjNZaw2cSCjrv0SxHD/6XUSyIGpHsHIP2/aPf2iqC/SnTYy5d86g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JQ8IF32sO3IylQ2lQdoTuiaYxfmG73F1e0mj2pvr+rY=;
	b=gV/FOdJ1HWqfHu2GRBYpuiPiHHoTmqeSs2HXRnhcB7IzEjrR2L/yLKUEe45Anyf9GyjT
	 LSNUtqy0hq2XvPloCUVBcO+vDAE9OiuY0VEHH7HoBN96VRsptdnri8zHW71vZ5bw+TDwG
	 pIjPcCRejgr7xtOfRqfyfkPb5DcAC7qKa64kWo47wCiX4lYnMOFIUEGRMJj6RB3lx1mOT
	 MKVXly5paKR97hM7YfFmKaaVhJS1AVPn/IXg+3Pj9K/pBhOBfqf1jrFaluKxmxw3En3RN
	 Lz7Hjd0tIrVDJDip9vP4IefvIBwbstV9AzabzbBjGPdWQS5NA+ScfzyiV1oAU2WEYsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mihalicyn.com;
	spf=pass smtp.mailfrom=mihalicyn.com;
	dkim=pass header.d=mihalicyn.com header.i=@mihalicyn.com header.a=rsa-sha256 header.s=mihalicyn header.b=LZugxboY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4284C606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 15:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4284C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mihalicyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mihalicyn.com header.i=@mihalicyn.com header.a=rsa-sha256 header.s=mihalicyn header.b=LZugxboY
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55410acdb0so297865766b.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 07:15:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797434101; cv=none;
        d=google.com; s=arc-20260327;
        b=UGGQjN42VYgDodyLV7sh+RYuvu7B5wa3ZnX7aRbJ9lJyVFoaLc3jFtRmnuqUNYDrTE
         7X4UuncGXg0jbheBzOUI3FQ+z73g6lQeB6VOB77ufcY40lKo5nIssbf1mDbvbeT+LZV3
         ccNqwGaVZ6fS//5Pk6h0+68NSptIQrQjE1eTcaSs/NR6GfwxaaGJGJsUSbp93LWeLGRq
         dM5Ph0ht56DISpcIMc9D8G43yoo3ChjWDoAY9B0EBZZSbZS5dZJE5LJU88VhsUSjpGF/
         DGcFA4FZqkEYeyG/8AP2NC2CQfjXCAyBW9S+jDdnTItDHCPXumGWGHpL7heaFg3+PLub
         v9Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JQ8IF32sO3IylQ2lQdoTuiaYxfmG73F1e0mj2pvr+rY=;
        fh=hwa6zEEOgE8rfDr+MqCPCm1Ljv4A/b81LVUJeOI9RVo=;
        b=qvDQ5XUUlole71IS/aWiRjwNoDFHMzrfGJtoMUirH/q25QSumD+2dKCOTEqVK+84gi
         d/PiDKNNhAj6qJr4RasE4g4jrJCeDeu9Cl0BSi95/5Sp6CQpPyn8zdfmEmPDX4NUXGRL
         8mM0wra2KFJ5N9MbkrCgsBmDEDRtKbVdqzGEscat60b8EpelFEfAXs97tACAIeTeRjXj
         0jDGFch/mNgtkmtAdJ+gu860+WGnhQh46YwEm94/bgZchte6ZnAD/m2o2W9WuWTUMPF1
         yjCWsDRZWshK/MlL3x07WeCBFuy2BLYlvaA37XeyhKwojeNtMRI50CjImYpw3rLMQG9h
         bigA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mihalicyn.com; s=mihalicyn; t=1797434101; x=1798038901; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JQ8IF32sO3IylQ2lQdoTuiaYxfmG73F1e0mj2pvr+rY=;
        b=LZugxboYHWJYRkcZ5vxOGfVfwZee5Mo6rf/RN9Xf2L8t1CrY/dLnN6KDaDiZNbA8JH
         pqTrZGCxt8+N2kj4ww1gWK0azq5k9hLUz99vT11flAUgar2GtNcqULO8Vh/CxGFuee2k
         Yofu6tkkVtC2aObOZUfTFkOHYKZp+Pil5enfs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434101; x=1798038901;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JQ8IF32sO3IylQ2lQdoTuiaYxfmG73F1e0mj2pvr+rY=;
        b=VZnfi9bWG2A8WZNaj0WpvaU2L0mAp7aqCircwZ0lpcFNc2Qw9xCJZaQJNLa3Fgfg6l
         crgR7lZVB9kKEb8DrAs2lyDunk771V8baINNRdPliGbkQAJYwJIcGISakCJ6/56KHZf/
         HpovR8691HPv3XFq+rYB+zGogwCKQ+hKZgShQypKeWXEZ36IjrsOP90pSmqQM0LZE8vJ
         H8u7OHUgmwyfk3yQXf9KTO7SoDuan/THd4//R/UrDPzd5Pzp5i0cktH0PfEYIK4zjjz4
         hcxrjgvhqjannVST22jAQc++ewjhre8IDLlddh+qGVvicPS1e9cOJcurjOgqFhT5mt3P
         0yJA==
X-Forwarded-Encrypted: i=1; AL+hErFlSEwpGe0whiAvuGg4+PiNbvABEBgdyYA7Kmg7Vx06g7e9VK+8eujq4zSACGSHBbugRmcCiqygNL9PPFiA@vger.kernel.org
X-Gm-Message-State: AB4q+uGRiKyIf5e5DBGlPX2iUqEAuv2PdEiXCB19JwCfxgHT4MuckiAQ
	DZoHVQMliK9b1xb2+73cLAtptmt9j6KJZ8QKBJs4movbZAf9v2hitMYZv0ecsLCRh5Mvy4E1pLD
	dfwSrgRjuT25+6TSpJIN4Su0gke+Np4AMMoNNH9YyLQ==
X-Gm-Gg: AZFdTZd7UX70kmHKeWV9NGSMCJtqke3BbxA6gAY7v9I39grKhsd8wwf/bhqb6Dwa40l
	DUWlqEZ7DGla+e44NzQUAOZ+fqEMl9pHFZer8EFS4ni1sExImAfWZnknCQKCArgxXCfJMo1hHTP
	zEBge0ryBt5RQVapIaMnL+VprO6QInGOT8qKXDsuIfiC4o1Cy0c2+EeWfRn7pvzU6X8o/18OPcC
	sYrU8zuxWFVK/Ow+JTINlYOGvDRqo27bGxeorlMD3WJw0GEiPkOr4OG4Gz0To3ZYqT3TkeMNkdF
	1DBzOLkTobQ28ziQBkTfN3d6unSmSLVGL0RtHZKIz6DITGF3tvu1LSoUS4mKzxuyCw1kbYwex72
	P1hkOobMmJp4mLl5rwe7LJX5oRURgR8+hS3CVBu+5T5K+HMAREIBTMmaz5kPXWayierDJPLn6jt
	zFWo6MO/tblcKYU35ybPhoz49/p4uxVGA2OzlLspmmUjKeYPXL5g==
X-Received: by 2002:a17:907:d0a:b0:c55:a0c8:f8fb with SMTP id
 a640c23a62f3a-c5674a5e003mr179082566b.7.1797434101336; Wed, 16 Dec 2026
 07:15:01 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
 <20261207-work-pidfs-inode-owner-v5-2-0ed934e3fd23@kernel.org> <457e4ca187409f73164f8b8eb9c17d8af58a516b.camel@amutable.com>
In-Reply-To: <457e4ca187409f73164f8b8eb9c17d8af58a516b.camel@amutable.com>
From: Alexander Mikhalitsyn <alexander@mihalicyn.com>
Date: Wed, 16 Dec 2026 16:14:49 +0100
X-Gm-Features: Aa3M54o-TGIaD_ys_xq0fnz6vi24qiK9t5nET6lGGKXLQv1Gdg1eusRvuljr6ac
Message-ID: <CAJqdLro0HFDDKChmByDei8KwDhyzAhkr-v4vSPqYWiOO8b2jXg@mail.gmail.com>
Subject: Re: [PATCH RFC v5 2/9] pidfs: add inode ownership and permission checks
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
	Jann Horn <jannh@google.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>
Content-Type: text/plain; charset="UTF-8"

Am Mi., 16. Dez. 2026 um 15:59 Uhr schrieb Alexander Mikhalitsyn
<alex@amutable.com>:
>
> On Mon, 2026-12-07 at 15:36 +0100, Christian Brauner wrote:
> > Right now we only support trusted.* xattrs which require
> > CAP_SYS_ADMIN
> > which doesn't really require any meaningful permission checking. But
> > in
> > order to support user.* xattrs and custom pidfs.* xattrs in the
> > future
> > we need permission checking for pidfs inodes. Add baseline permission
> > checking that can later be extended with additional write-time checks
> > for specific pidfs.* xattrs.
> >
> > Make the {u,g}id of the task the owner of the pidfs inode. The
> > ownership
> > is set when the dentry is first stashed and reported dynamically via
> > getattr since credentials may change due to setuid() and similar
> > operations. For kernel threads use root, for exited tasks use the
> > credentials saved at exit time.
> >
> > The inode's ownership is dynamically updated via pidfs_update_owner()
> > which is called from the getattr() and permission() callbacks. It
> > writes
> > the uid/gid directly to the inode via WRITE_ONCE(). This doesn't
> > serialize against inode->i_op->setattr() but since pidfs rejects
> > setattr() this isn't currently an issue. A seqcount-based approach
> > can
> > be used if setattr() support is added in the future [1].
> >
> > Save the task's credentials and thread group pid inode number at exit
> > time so that ownership and permission checks remain functional after
> > the
> > task has been reaped.
> >
> > The permission callback updates the inode's ownership via
> > pidfs_update_owner() and then performs standard POSIX permission
> > checking
> > via generic_permission() against the inode's ownership and mode bits
> > (S_IRWXU / 0700).
> >
> > This is intentionally less strict than ptrace_may_access() because
> > pidfs
> > currently does not allow operating on data that is completely private
> > to
> > the process such as its mm or file descriptors. Additional checks
> > will
> > be needed once that changes.

Ah, and another important thing here. ptrace_may_access() checks capability
against task's credentials user namespace, while VFS checks capabilities against
current user ns (with extra check that UID/GIDs are mapped into
current user_ns).

This is also something semantically very different.

> >
> > Link:
> > https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git/log/?h=work.inode.seqcount
> >  [1]
> > Signed-off-by: Christian Brauner <brauner@kernel.org>
> > ---
> >  fs/pidfs.c | 116
> > ++++++++++++++++++++++++++++++++++++++++++++++++++++---------
> >  1 file changed, 100 insertions(+), 16 deletions(-)
> >
> > diff --git a/fs/pidfs.c b/fs/pidfs.c
> > index 114d2713a79e..2566b69facdd 100644
> > --- a/fs/pidfs.c
> > +++ b/fs/pidfs.c
> > @@ -47,21 +47,30 @@ void pidfs_get_root(struct path *path)
> >  }
> >
> >  enum pidfs_attr_mask_bits {
> > -     PIDFS_ATTR_BIT_EXIT     = 0,
> > -     PIDFS_ATTR_BIT_COREDUMP = 1,
> > +     PIDFS_ATTR_EXIT         = (1U << 0),
> > +     PIDFS_ATTR_COREDUMP     = (1U << 1),
> > +     PIDFS_ATTR_KTHREAD      = (1U << 2),
> >  };
> >
> > -struct pidfs_anon_attr {
> > -     unsigned long attr_mask;
> > -     struct /* exit info */ {
> > -             __u64 cgroupid;
> > -             __s32 exit_code;
> > -     };
> > +struct pidfs_exit_attr {
> > +     __u64 cgroupid;
> > +     __s32 exit_code;
> > +     kuid_t exit_uid;
> > +     kgid_t exit_gid;
> > +};
> > +
> > +struct pidfs_coredump_attr {
> >       __u32 coredump_mask;
> >       __u32 coredump_signal;
> >       __u32 coredump_code;
> >  };
> >
> > +struct pidfs_anon_attr {
> > +     struct pidfs_exit_attr;
> > +     atomic_t attr_mask;
> > +     struct pidfs_coredump_attr;
> > +};
> > +
> >  static struct rhashtable pidfs_ino_ht;
> >
> >  static const struct rhashtable_params pidfs_ino_ht_params = {
> > @@ -106,6 +115,9 @@ struct pidfs_attr {
> >       };
> >  };
> >
> > +/* pidfs_attr_cachep is SLAB_HWCACHE_ALIGN so stay within 64 bytes.
> > */
> > +static_assert(sizeof(struct pidfs_attr) <= 64);
> > +
> >  #if BITS_PER_LONG == 32
> >
> >  static DEFINE_SPINLOCK(pidfs_ino_lock);
> > @@ -409,7 +421,7 @@ static long pidfd_info(struct file *file,
> > unsigned int cmd, unsigned long arg)
> >               smp_rmb(); /* pairs with smp_mb__after_atomic() in
> > pidfs_exit() */
> >
> >       if (mask & PIDFD_INFO_EXIT) {
> > -             if (test_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask))
> > {
> > +             if (atomic_read(&attr->attr_mask) & PIDFS_ATTR_EXIT)
> > {
> >                       smp_rmb();
> >                       kinfo.mask |= PIDFD_INFO_EXIT;
> >  #ifdef CONFIG_CGROUPS
> > @@ -421,7 +433,7 @@ static long pidfd_info(struct file *file,
> > unsigned int cmd, unsigned long arg)
> >       }
> >
> >       if (mask & PIDFD_INFO_COREDUMP) {
> > -             if (test_bit(PIDFS_ATTR_BIT_COREDUMP, &attr-
> > >attr_mask)) {
> > +             if (atomic_read(&attr->attr_mask) &
> > PIDFS_ATTR_COREDUMP) {
> >                       smp_rmb();
> >                       kinfo.mask |= PIDFD_INFO_COREDUMP |
> > PIDFD_INFO_COREDUMP_SIGNAL | PIDFD_INFO_COREDUMP_CODE;
> >                       kinfo.coredump_mask = attr->coredump_mask;
> > @@ -784,6 +796,8 @@ void pidfs_exit(struct task_struct *tsk)
> >  {
> >       struct pid *pid = task_pid(tsk);
> >       struct pidfs_attr *attr;
> > +     const struct cred *cred;
> > +     unsigned int mask;
> >  #ifdef CONFIG_CGROUPS
> >       struct cgroup *cgrp;
> >  #endif
> > @@ -813,17 +827,23 @@ void pidfs_exit(struct task_struct *tsk)
> >        * is put
> >        */
> >
> > -#ifdef CONFIG_CGROUPS
> >       rcu_read_lock();
> > +#ifdef CONFIG_CGROUPS
> >       cgrp = task_dfl_cgroup(tsk);
> >       attr->cgroupid = cgroup_id(cgrp);
> > -     rcu_read_unlock();
> >  #endif
> > +     cred = __task_cred(tsk);
> > +     attr->exit_uid = cred->uid;
> > +     attr->exit_gid = cred->gid;
> > +     rcu_read_unlock();
> >       attr->exit_code = tsk->exit_code;
> >
> >       /* Ensure that PIDFD_GET_INFO sees either all or nothing. */
> >       smp_wmb();
> > -     set_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask);
> > +     mask = PIDFS_ATTR_EXIT;
> > +     if (unlikely(tsk->flags & PF_KTHREAD))
> > +             mask |= PIDFS_ATTR_KTHREAD;
> > +     atomic_or(mask, &attr->attr_mask);
> >       /*
> >        * Whoever sees that the task is unhashed must see the bit,
> > see
> >        * pidfd_info(). Taking tasklist_lock does not order the two
> > stores.
> > @@ -851,7 +871,7 @@ static void pidfs_coredump_pid(struct pid *pid,
> >       attr->coredump_signal = cprm->siginfo->si_signo;
> >       attr->coredump_code = cprm->siginfo->si_code;
> >       smp_wmb();
> > -     set_bit(PIDFS_ATTR_BIT_COREDUMP, &attr->attr_mask);
> > +     atomic_or(PIDFS_ATTR_COREDUMP, &attr->attr_mask);
> >  }
> >
> >  void pidfs_coredump(const struct coredump_params *cprm)
> > @@ -864,6 +884,50 @@ void pidfs_coredump(const struct coredump_params
> > *cprm)
> >
> >  static struct vfsmount *pidfs_mnt __ro_after_init;
> >
> > +static int pidfs_update_owner(struct inode *inode)
> > +{
> > +     struct pid *pid = inode->i_private;
> > +     struct task_struct *task;
> > +     struct pidfs_attr *attr;
> > +     const struct cred *cred;
> > +     unsigned int mask;
> > +
> > +     VFS_WARN_ON_ONCE(!pid);
> > +
> > +     attr = READ_ONCE(pid->attr);
> > +     VFS_WARN_ON_ONCE(!attr);
> > +
> > +     guard(rcu)();
> > +     task = pid_task(pid, PIDTYPE_PID);
> > +     if (task) {
> > +             /* Kernel threads don't have an owner. */
> > +             if (unlikely(task->flags & PF_KTHREAD))
> > +                     return -EPERM;
> > +             cred = __task_cred(task);
> > +             WRITE_ONCE(inode->i_uid, cred->uid);
> > +             WRITE_ONCE(inode->i_gid, cred->gid);
> > +             return 0;
> > +     }
> > +
> > +     /*
> > +      * During copy_process() with CLONE_PIDFD the task hasn't
> > been
> > +      * attached to the pid yet so pid_task() returns NULL and
> > there's
> > +      * no exit information as the task obviously hasn't exited.
> > If
> > +      * copy_process() fails it never will be. Nobody owns the
> > inode
> > +      * then.
> > +      */
> > +     smp_rmb(); /* pairs with smp_mb__after_atomic() in
> > pidfs_exit() */
> > +     mask = atomic_read(&attr->attr_mask);
> > +     if (!(mask & PIDFS_ATTR_EXIT))
> > +             return -ESRCH;
> > +     if (unlikely(mask & PIDFS_ATTR_KTHREAD))
> > +             return -EPERM;
> > +     smp_rmb(); /* pairs with smp_wmb() in pidfs_exit() */
> > +     WRITE_ONCE(inode->i_uid, attr->exit_uid);
> > +     WRITE_ONCE(inode->i_gid, attr->exit_gid);
> > +     return 0;
> > +}
> > +
> >  /*
> >   * The vfs falls back to simple_setattr() if i_op->setattr() isn't
> >   * implemented. Let's reject it completely until we have a clean
> > @@ -879,6 +943,9 @@ static int pidfs_getattr(const struct mnt_idmap
> > *idmap, const struct path *path,
> >                        struct kstat *stat, u32 request_mask,
> >                        unsigned int query_flags)
> >  {
> > +     struct inode *inode = d_inode(path->dentry);
> > +
> > +     pidfs_update_owner(inode);
> >       return anon_inode_getattr(idmap, path, stat, request_mask,
> > query_flags);
> >  }
> >
> > @@ -890,10 +957,22 @@ static ssize_t pidfs_listxattr(struct dentry
> > *dentry, char *buf, size_t size)
> >       return simple_xattr_list(inode, &pid->attr->xattrs, buf,
> > size);
> >  }
> >
>
> Hi Christian,
>
> >
> > +static int pidfs_permission(const struct mnt_idmap *idmap, struct
> > inode *inode,
> > +                         int mask)
> > +{
> > +     int ret;
> > +
> > +     ret = pidfs_update_owner(inode);
> > +     if (ret)
> > +             return ret;
> > +     return generic_permission(&nop_mnt_idmap, inode, mask);
>
> I really like the idea of this series, but what worries me is that
> we start using CAP_DAC_{OVERRIDE, READ_SEARCH} caps basically, against
> process object.
>
> For IPC namespace, for example, we have CAP_IPC_OWNER (allows to bypass
> uid/gid-based checks).
>
> On procfs, we sometimes rely on ptrace_may_access() checks and it in
> turns depends on CAP_SYS_PTRACE (also, allows to bypass uid/gid-based
> checks).
>
> I'm not against this, but just want to make sure that we thought about
> this. ;-)
>
> Kind regards,
> Alex
>
> > +}
> > +
> >  static const struct inode_operations pidfs_inode_operations = {
> >       .getattr        = pidfs_getattr,
> >       .setattr        = pidfs_setattr,
> >       .listxattr      = pidfs_listxattr,
> > +     .permission     = pidfs_permission,
> >  };
> >
> >  static void pidfs_evict_inode(struct inode *inode)
> > @@ -952,7 +1031,10 @@ static struct pid *pidfs_ino_get_pid(u64 ino)
> >       attr = READ_ONCE(pid->attr);
> >       if (IS_ERR_OR_NULL(attr))
> >               return NULL;
> > -     if (test_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask))
> > +     if (atomic_read(&attr->attr_mask) & PIDFS_ATTR_EXIT)
> > +             return NULL;
> > +     /* Not attached yet, e.g., during copy_process() with
> > CLONE_PIDFD. */
> > +     if (!pid_has_task(pid, PIDTYPE_PID))
> >               return NULL;
> >       /* Within our pid namespace hierarchy? */
> >       if (pid_vnr(pid) == 0)
> > @@ -1136,7 +1218,8 @@ static struct dentry *pidfs_stash_dentry(struct
> > dentry **stashed,
> >                                        struct dentry *dentry)
> >  {
> >       int ret;
> > -     struct pid *pid = d_inode(dentry)->i_private;
> > +     struct inode *inode = d_inode(dentry);
> > +     struct pid *pid = inode->i_private;
> >
> >       VFS_WARN_ON_ONCE(stashed != &pid->stashed);
> >
> > @@ -1144,6 +1227,7 @@ static struct dentry *pidfs_stash_dentry(struct
> > dentry **stashed,
> >       if (ret)
> >               return ERR_PTR(ret);
> >
> > +     pidfs_update_owner(inode);
> >       return stash_dentry(stashed, dentry);
> >  }
> >
