Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433158;
	b=Ckfn+sUbvzhJ4omyu81wM0UV/VZ5pGf+s+r11IPCWl/UGWiBjwSyrXgOhNszUelNt6j3
	 hJNEq8l17jbW06IWiCz+wV8A9JKGIGIonAgYkJp5z3UydjTJ5JeIKoBrT0bsxe6hWw+v6
	 qSSeyldmxkPiESlL88AxGipizLbavde0UubLDHU2qS0ejVgiZS09P5pgWSCah1WGiHOoH
	 CjBJPRF9NgAMu78mEfVzk6iep6M4V1kOBFZcfnv9QdBD1qVelIaqAdjMWATr3fNOzKWpj
	 5S73tPGjsTl2DztNu2q+PE0Yntvj1kJOCZjRdovf3B6uY8FokXG8X0potVJzv9MEdXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Dxgi5gO3pLWKDPRDolt7ThIDSKgul4KWZbTLYCzEtN0=;
	b=B9QmXHWneI2t0+r0Tx3dViXHRPvBx+1c6nNaTnnc0UQl9oRm8CLkHcdM5G1P0G/Pfz73
	 ZPb/GRtfpqQy5HpxrOVifDQgf7JigfUE1YueOH/8F+JFn2hDTA/51jEI4JoCfxs6T7EZv
	 OY7cni+h+Q/RWTfJBcKqdevmDktRtsXGCxven4HXZ91x0h4VSuDq3MK5AbCqhSxILmIab
	 fVfPVJAd1QdbXKdLM9F/zDiyUaLSJdVqvnlNUiU+QPUZ0SAsyRqk0xF/4Jd2rPxmHCbFf
	 VT/5FeBWOX3NUBTKg/V2nXEADV5H27fq95xa3fa0U62QbpzmnoUkzyBBY6Pc2omFkiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ihQBwQWS;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6089606A320
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 14:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6089606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ihQBwQWS
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so206621a12.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 06:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797433156; x=1798037956; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Dxgi5gO3pLWKDPRDolt7ThIDSKgul4KWZbTLYCzEtN0=;
        b=ihQBwQWSUrvddqC7P9YGByzbq50Ut6GsFV83RevMelwkwFzFQhfPlmJqZojn8UJwtr
         eq5CWp/dONN4u9JjZEyoX7aiFykKYh19DG/9ZxuddYPyATh08RbKoA7tDm/kZ0aptQEt
         P0vfravAADDLj2X3No8mRxkxuPTG5e3S/eQYu1KPYKs5Bo1Zr+w9BctXwTTQoiVdqKKA
         D53mnm7XBhVWWCruyuN3Pcv4d2iTMWwWsGheBOYXE7Pm0RH+9wOUrRVlkCdrZ/dD1pnT
         hch1gmGKtdecUk8lHDvj4cwRG468jBv3D36bZe3bBoA0lDzmTxi2HXHr3OZdFViPJ0Op
         csEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433156; x=1798037956;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dxgi5gO3pLWKDPRDolt7ThIDSKgul4KWZbTLYCzEtN0=;
        b=jKcQfHLal41HFbXLF47u9D37uqPh/85xzL2uWQ/sNu3gsdfdnOTVWVraY/lSCHD4Cd
         vIgM7nX217MY8Gd7CX7gTejCovR/kT0Dnk78TwDFm6gq6v+YGVYrtmBczP9fp1mwaaLe
         dh2cGy0kJOtipc29Q4PlNZa/v/0ELkZWl3NOmBq3S9x4jpmyx2vfbmu7rIEfJu3dt36U
         0I0aKF7TEWNNofv10oOephdroVi6dqnu3nClbqRTzHpBFsdpZDoFvrdttEKt6br+pIuW
         gzOceSItoYdcCTez3czjR4LmCKoiF5ZfssLflzOkvFihP4vkFki0VZzYV/4eLGBMCzRj
         TfUQ==
X-Forwarded-Encrypted: i=1; AL+hErFRQClyHMr+iiIoBoW6ukookNx8UCLGmmc+RRk2lrVgvuI/wfpDlJZVXU8dIfuDj0md4efGsSLYScj4WrED@vger.kernel.org
X-Gm-Message-State: AB4q+uEss+hA8aP5PibsQliDPZqGujvifLbkM3Nqufrj8XjQqzoKxRJB
	Y0hPA5BDaNxijCDtO1X6xyaRLWyulMwSYBKndsxgOY/p6Zbj/mD8F/PrbvhdDAIQhKCgqpfclEk
	IfK7J9lpM
X-Gm-Gg: AZFdTZfX3KhhuZJEUvAN2zIzz5lswUqGZPWIiCzHcB2aDl+yst4YDmDaws7TXD0vQyH
	c4ueBn10YfewwL5y0UIsNlVroXw1M4HhCJnH3+KRPW5XyW+xIIsxquPf2zdG/MH6RsEWyCNscNV
	WavE7Zzm6iwuj2nGHYRpMf7YeaG0y4KyVXwbn6pDMHVXmIXPvuqSG0wJbr6SQORDV4kvO7Yb/Mu
	FzBQ5KVua4DTlTEHJ8ji8+XzS5ZJW7qlkP5aiMMSrEPTHMU0vdJf+TGrDLLL4feyoAUYh7NU7ra
	il51Uy49mT3X5b+bBZ7wLT58r/0VFNLdNDTGlM/e3TSPgqs2PgAzmrMPMwZLlX16mXSrmhME7Za
	Ilcx+jNDIP7jIfchuRlqSAyqW6SMQhc2mx0fTf/g3Ox3rsqD9MFufQ5jXeOy08xJ5LGaCxiI17z
	8EzpeJKirifJHx9TKjxKB0Y7dchfprtQYC1AZaHApLOo17iHgeNaZsq3FfR36Z+emzaL8NO7sgh
	/v3uYTZKnTRgEBjPc42rVyxQAA4ADDWgPRNp19Wcz3R2jID/DLfPm7FY2HHMbQj0E2gBjk1PrB8
	VM5dq0wMdnfjP5EeNShlWvzFfQS3+2hGO6JlT7FGxBARGJKNhSXM1shwc5AZjaJnQdUMWWPmssL
	OfU4aq/LnQ69FbTnG5ioe1yHv+Xsj7j2U4h87EkBrdwvTZ+XpEgFfY6jDNNadBx3d2s/kxdD3OS
	H3Dg==
X-Received: by 2002:a05:6402:454b:b0:6c2:89ac:db0f with SMTP id 4fb4d7f45d1cf-6ca907a75aamr201057a12.6.1797433155757;
        Wed, 16 Dec 2026 06:59:15 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:258f:9364:3a86:9fb8? (p200300cf57139e00258f93643a869fb8.dip0.t-ipconnect.de. [2003:cf:5713:9e00:258f:9364:3a86:9fb8])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28464sm1846514a12.14.2026.12.16.06.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:59:15 -0800 (PST)
Message-ID: <457e4ca187409f73164f8b8eb9c17d8af58a516b.camel@amutable.com>
Subject: Re: [PATCH RFC v5 2/9] pidfs: add inode ownership and permission
 checks
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
 Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, Alexander Viro
	 <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>
Date: Wed, 16 Dec 2026 15:59:14 +0100
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-2-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
	 <20261207-work-pidfs-inode-owner-v5-2-0ed934e3fd23@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 15:36 +0100, Christian Brauner wrote:
> Right now we only support trusted.* xattrs which require
> CAP_SYS_ADMIN
> which doesn't really require any meaningful permission checking. But
> in
> order to support user.* xattrs and custom pidfs.* xattrs in the
> future
> we need permission checking for pidfs inodes. Add baseline permission
> checking that can later be extended with additional write-time checks
> for specific pidfs.* xattrs.
>=20
> Make the {u,g}id of the task the owner of the pidfs inode. The
> ownership
> is set when the dentry is first stashed and reported dynamically via
> getattr since credentials may change due to setuid() and similar
> operations. For kernel threads use root, for exited tasks use the
> credentials saved at exit time.
>=20
> The inode's ownership is dynamically updated via pidfs_update_owner()
> which is called from the getattr() and permission() callbacks. It
> writes
> the uid/gid directly to the inode via WRITE_ONCE(). This doesn't
> serialize against inode->i_op->setattr() but since pidfs rejects
> setattr() this isn't currently an issue. A seqcount-based approach
> can
> be used if setattr() support is added in the future [1].
>=20
> Save the task's credentials and thread group pid inode number at exit
> time so that ownership and permission checks remain functional after
> the
> task has been reaped.
>=20
> The permission callback updates the inode's ownership via
> pidfs_update_owner() and then performs standard POSIX permission
> checking
> via generic_permission() against the inode's ownership and mode bits
> (S_IRWXU / 0700).
>=20
> This is intentionally less strict than ptrace_may_access() because
> pidfs
> currently does not allow operating on data that is completely private
> to
> the process such as its mm or file descriptors. Additional checks
> will
> be needed once that changes.
>=20
> Link:
> https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git/log/?h=3Dwork=
.inode.seqcount
> =C2=A0[1]
> Signed-off-by: Christian Brauner <brauner@kernel.org>
> ---
> =C2=A0fs/pidfs.c | 116
> ++++++++++++++++++++++++++++++++++++++++++++++++++++---------
> =C2=A01 file changed, 100 insertions(+), 16 deletions(-)
>=20
> diff --git a/fs/pidfs.c b/fs/pidfs.c
> index 114d2713a79e..2566b69facdd 100644
> --- a/fs/pidfs.c
> +++ b/fs/pidfs.c
> @@ -47,21 +47,30 @@ void pidfs_get_root(struct path *path)
> =C2=A0}
> =C2=A0
> =C2=A0enum pidfs_attr_mask_bits {
> -	PIDFS_ATTR_BIT_EXIT	=3D 0,
> -	PIDFS_ATTR_BIT_COREDUMP	=3D 1,
> +	PIDFS_ATTR_EXIT		=3D (1U << 0),
> +	PIDFS_ATTR_COREDUMP	=3D (1U << 1),
> +	PIDFS_ATTR_KTHREAD	=3D (1U << 2),
> =C2=A0};
> =C2=A0
> -struct pidfs_anon_attr {
> -	unsigned long attr_mask;
> -	struct /* exit info */ {
> -		__u64 cgroupid;
> -		__s32 exit_code;
> -	};
> +struct pidfs_exit_attr {
> +	__u64 cgroupid;
> +	__s32 exit_code;
> +	kuid_t exit_uid;
> +	kgid_t exit_gid;
> +};
> +
> +struct pidfs_coredump_attr {
> =C2=A0	__u32 coredump_mask;
> =C2=A0	__u32 coredump_signal;
> =C2=A0	__u32 coredump_code;
> =C2=A0};
> =C2=A0
> +struct pidfs_anon_attr {
> +	struct pidfs_exit_attr;
> +	atomic_t attr_mask;
> +	struct pidfs_coredump_attr;
> +};
> +
> =C2=A0static struct rhashtable pidfs_ino_ht;
> =C2=A0
> =C2=A0static const struct rhashtable_params pidfs_ino_ht_params =3D {
> @@ -106,6 +115,9 @@ struct pidfs_attr {
> =C2=A0	};
> =C2=A0};
> =C2=A0
> +/* pidfs_attr_cachep is SLAB_HWCACHE_ALIGN so stay within 64 bytes.
> */
> +static_assert(sizeof(struct pidfs_attr) <=3D 64);
> +
> =C2=A0#if BITS_PER_LONG =3D=3D 32
> =C2=A0
> =C2=A0static DEFINE_SPINLOCK(pidfs_ino_lock);
> @@ -409,7 +421,7 @@ static long pidfd_info(struct file *file,
> unsigned int cmd, unsigned long arg)
> =C2=A0		smp_rmb(); /* pairs with smp_mb__after_atomic() in
> pidfs_exit() */
> =C2=A0
> =C2=A0	if (mask & PIDFD_INFO_EXIT) {
> -		if (test_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask))
> {
> +		if (atomic_read(&attr->attr_mask) & PIDFS_ATTR_EXIT)
> {
> =C2=A0			smp_rmb();
> =C2=A0			kinfo.mask |=3D PIDFD_INFO_EXIT;
> =C2=A0#ifdef CONFIG_CGROUPS
> @@ -421,7 +433,7 @@ static long pidfd_info(struct file *file,
> unsigned int cmd, unsigned long arg)
> =C2=A0	}
> =C2=A0
> =C2=A0	if (mask & PIDFD_INFO_COREDUMP) {
> -		if (test_bit(PIDFS_ATTR_BIT_COREDUMP, &attr-
> >attr_mask)) {
> +		if (atomic_read(&attr->attr_mask) &
> PIDFS_ATTR_COREDUMP) {
> =C2=A0			smp_rmb();
> =C2=A0			kinfo.mask |=3D PIDFD_INFO_COREDUMP |
> PIDFD_INFO_COREDUMP_SIGNAL | PIDFD_INFO_COREDUMP_CODE;
> =C2=A0			kinfo.coredump_mask =3D attr->coredump_mask;
> @@ -784,6 +796,8 @@ void pidfs_exit(struct task_struct *tsk)
> =C2=A0{
> =C2=A0	struct pid *pid =3D task_pid(tsk);
> =C2=A0	struct pidfs_attr *attr;
> +	const struct cred *cred;
> +	unsigned int mask;
> =C2=A0#ifdef CONFIG_CGROUPS
> =C2=A0	struct cgroup *cgrp;
> =C2=A0#endif
> @@ -813,17 +827,23 @@ void pidfs_exit(struct task_struct *tsk)
> =C2=A0	 * is put
> =C2=A0	 */
> =C2=A0
> -#ifdef CONFIG_CGROUPS
> =C2=A0	rcu_read_lock();
> +#ifdef CONFIG_CGROUPS
> =C2=A0	cgrp =3D task_dfl_cgroup(tsk);
> =C2=A0	attr->cgroupid =3D cgroup_id(cgrp);
> -	rcu_read_unlock();
> =C2=A0#endif
> +	cred =3D __task_cred(tsk);
> +	attr->exit_uid =3D cred->uid;
> +	attr->exit_gid =3D cred->gid;
> +	rcu_read_unlock();
> =C2=A0	attr->exit_code =3D tsk->exit_code;
> =C2=A0
> =C2=A0	/* Ensure that PIDFD_GET_INFO sees either all or nothing. */
> =C2=A0	smp_wmb();
> -	set_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask);
> +	mask =3D PIDFS_ATTR_EXIT;
> +	if (unlikely(tsk->flags & PF_KTHREAD))
> +		mask |=3D PIDFS_ATTR_KTHREAD;
> +	atomic_or(mask, &attr->attr_mask);
> =C2=A0	/*
> =C2=A0	 * Whoever sees that the task is unhashed must see the bit,
> see
> =C2=A0	 * pidfd_info(). Taking tasklist_lock does not order the two
> stores.
> @@ -851,7 +871,7 @@ static void pidfs_coredump_pid(struct pid *pid,
> =C2=A0	attr->coredump_signal =3D cprm->siginfo->si_signo;
> =C2=A0	attr->coredump_code =3D cprm->siginfo->si_code;
> =C2=A0	smp_wmb();
> -	set_bit(PIDFS_ATTR_BIT_COREDUMP, &attr->attr_mask);
> +	atomic_or(PIDFS_ATTR_COREDUMP, &attr->attr_mask);
> =C2=A0}
> =C2=A0
> =C2=A0void pidfs_coredump(const struct coredump_params *cprm)
> @@ -864,6 +884,50 @@ void pidfs_coredump(const struct coredump_params
> *cprm)
> =C2=A0
> =C2=A0static struct vfsmount *pidfs_mnt __ro_after_init;
> =C2=A0
> +static int pidfs_update_owner(struct inode *inode)
> +{
> +	struct pid *pid =3D inode->i_private;
> +	struct task_struct *task;
> +	struct pidfs_attr *attr;
> +	const struct cred *cred;
> +	unsigned int mask;
> +
> +	VFS_WARN_ON_ONCE(!pid);
> +
> +	attr =3D READ_ONCE(pid->attr);
> +	VFS_WARN_ON_ONCE(!attr);
> +
> +	guard(rcu)();
> +	task =3D pid_task(pid, PIDTYPE_PID);
> +	if (task) {
> +		/* Kernel threads don't have an owner. */
> +		if (unlikely(task->flags & PF_KTHREAD))
> +			return -EPERM;
> +		cred =3D __task_cred(task);
> +		WRITE_ONCE(inode->i_uid, cred->uid);
> +		WRITE_ONCE(inode->i_gid, cred->gid);
> +		return 0;
> +	}
> +
> +	/*
> +	 * During copy_process() with CLONE_PIDFD the task hasn't
> been
> +	 * attached to the pid yet so pid_task() returns NULL and
> there's
> +	 * no exit information as the task obviously hasn't exited.
> If
> +	 * copy_process() fails it never will be. Nobody owns the
> inode
> +	 * then.
> +	 */
> +	smp_rmb(); /* pairs with smp_mb__after_atomic() in
> pidfs_exit() */
> +	mask =3D atomic_read(&attr->attr_mask);
> +	if (!(mask & PIDFS_ATTR_EXIT))
> +		return -ESRCH;
> +	if (unlikely(mask & PIDFS_ATTR_KTHREAD))
> +		return -EPERM;
> +	smp_rmb(); /* pairs with smp_wmb() in pidfs_exit() */
> +	WRITE_ONCE(inode->i_uid, attr->exit_uid);
> +	WRITE_ONCE(inode->i_gid, attr->exit_gid);
> +	return 0;
> +}
> +
> =C2=A0/*
> =C2=A0 * The vfs falls back to simple_setattr() if i_op->setattr() isn't
> =C2=A0 * implemented. Let's reject it completely until we have a clean
> @@ -879,6 +943,9 @@ static int pidfs_getattr(const struct mnt_idmap
> *idmap, const struct path *path,
> =C2=A0			 struct kstat *stat, u32 request_mask,
> =C2=A0			 unsigned int query_flags)
> =C2=A0{
> +	struct inode *inode =3D d_inode(path->dentry);
> +
> +	pidfs_update_owner(inode);
> =C2=A0	return anon_inode_getattr(idmap, path, stat, request_mask,
> query_flags);
> =C2=A0}
> =C2=A0
> @@ -890,10 +957,22 @@ static ssize_t pidfs_listxattr(struct dentry
> *dentry, char *buf, size_t size)
> =C2=A0	return simple_xattr_list(inode, &pid->attr->xattrs, buf,
> size);
> =C2=A0}
>=20

Hi Christian,

> =C2=A0
> +static int pidfs_permission(const struct mnt_idmap *idmap, struct
> inode *inode,
> +			=C2=A0=C2=A0=C2=A0 int mask)
> +{
> +	int ret;
> +
> +	ret =3D pidfs_update_owner(inode);
> +	if (ret)
> +		return ret;
> +	return generic_permission(&nop_mnt_idmap, inode, mask);

I really like the idea of this series, but what worries me is that
we start using CAP_DAC_{OVERRIDE, READ_SEARCH} caps basically, against
process object.

For IPC namespace, for example, we have CAP_IPC_OWNER (allows to bypass
uid/gid-based checks).

On procfs, we sometimes rely on ptrace_may_access() checks and it in
turns depends on CAP_SYS_PTRACE (also, allows to bypass uid/gid-based
checks).

I'm not against this, but just want to make sure that we thought about
this. ;-)

Kind regards,
Alex

> +}
> +
> =C2=A0static const struct inode_operations pidfs_inode_operations =3D {
> =C2=A0	.getattr	=3D pidfs_getattr,
> =C2=A0	.setattr	=3D pidfs_setattr,
> =C2=A0	.listxattr	=3D pidfs_listxattr,
> +	.permission	=3D pidfs_permission,
> =C2=A0};
> =C2=A0
> =C2=A0static void pidfs_evict_inode(struct inode *inode)
> @@ -952,7 +1031,10 @@ static struct pid *pidfs_ino_get_pid(u64 ino)
> =C2=A0	attr =3D READ_ONCE(pid->attr);
> =C2=A0	if (IS_ERR_OR_NULL(attr))
> =C2=A0		return NULL;
> -	if (test_bit(PIDFS_ATTR_BIT_EXIT, &attr->attr_mask))
> +	if (atomic_read(&attr->attr_mask) & PIDFS_ATTR_EXIT)
> +		return NULL;
> +	/* Not attached yet, e.g., during copy_process() with
> CLONE_PIDFD. */
> +	if (!pid_has_task(pid, PIDTYPE_PID))
> =C2=A0		return NULL;
> =C2=A0	/* Within our pid namespace hierarchy? */
> =C2=A0	if (pid_vnr(pid) =3D=3D 0)
> @@ -1136,7 +1218,8 @@ static struct dentry *pidfs_stash_dentry(struct
> dentry **stashed,
> =C2=A0					 struct dentry *dentry)
> =C2=A0{
> =C2=A0	int ret;
> -	struct pid *pid =3D d_inode(dentry)->i_private;
> +	struct inode *inode =3D d_inode(dentry);
> +	struct pid *pid =3D inode->i_private;
> =C2=A0
> =C2=A0	VFS_WARN_ON_ONCE(stashed !=3D &pid->stashed);
> =C2=A0
> @@ -1144,6 +1227,7 @@ static struct dentry *pidfs_stash_dentry(struct
> dentry **stashed,
> =C2=A0	if (ret)
> =C2=A0		return ERR_PTR(ret);
> =C2=A0
> +	pidfs_update_owner(inode);
> =C2=A0	return stash_dentry(stashed, dentry);
> =C2=A0}
> =C2=A0
