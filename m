Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202846;
	b=S+cQQNk1+O3NaPVwNgSabf1kmjUv6GJPjdLpiX3iwQnC6S2aJ+qADXUmADZUh5DGn04Q
	 3JLpyrDJ4CCNJhOJWpiHqFtoERBk0urX7xjqICVr6l0wCNlw5V3TruJp5IJOR7JvpN6R+
	 G3OH/nBjbN6XKKqSGgcqgRdBQy835kBoUchngeneYbtdtMe/tWluL+mKxv9zI9w328Fu6
	 DaKDGdWLXvyqIbo6l3DWdhK7SQqcYDrWEtAb9TPYkR2DxHxxlytg0X7C4c5cq6wD05dRw
	 MYJytWAYTD5x/o0skjesS+ysbvCE1u9HNJamWjJRqSmtToZGOyI9IJEquHdKRy8ytfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=jijJLW+j3+x/lzyEMsdrDq2RyW059CdRkFzYk6q6Xng=;
	b=nqhoFS/u8YiGDt03cSofY4Opu1t9OjeHxb2KJrnk7yoqp/i5doBrLib9c5+m2HMaJTbV
	 YXgXMzk5kKdLqMoWmTtUmCY5d0FCPTmUmUKTshzZtZzhW2Ak7zW3v+5g4LapND1wUu3zg
	 60LsM88Xy1l7mjW1ZZ/e5UUR6EJ2cfch+XbxE7bbyDNmYDxBpQ6knT7J1qAQ6sku831Ei
	 s7L1JnIkvdEDX7MiG+RMCyfkX9lcQdOG2SPNFcHo8OgFkJodP9rv+hTQsC1b110uGrFGS
	 CxeGHFQBkOhUo3GaTcQHlUoynd/r+Gh01T2zk7U7CZU+w3/tctjYm64BgD+oz8mLmSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="D/OVDzjk";
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4015606A322
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 09:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4015606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D/OVDzjk
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso17326950a12.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 01:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796202844; x=1796807644; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jijJLW+j3+x/lzyEMsdrDq2RyW059CdRkFzYk6q6Xng=;
        b=D/OVDzjkqmxnuSJx7uiePk9cDK0jZ0qRz/5QmPFKcV21hDWHt/2yAseMc1GrY1ip6L
         moECoAYu9fHEl8K37OTP4xoBYV+m7S5gy5ap7wE26Qp5aU4SuPpWAXb4r+5Ewg8cZO6H
         WJDuuaqrJs+ell9srllemd3VPH2kTtva+WL/WSNb4WzKKJ5yydKWxi82StYJVF5l7kdJ
         g2096u8nKaZNhNzPwlCJoX7nUYsdv0XDuIdhaIk4hfjKwMuRNLzWW2tEvjq1yWrDcznw
         EKZ1pwwecDWi8cFKOko/hwBQz0+zeh7bTCrXqZo0TEJ7eKfmbqiE8mtfad47Bjqe3MJq
         Bq2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202844; x=1796807644;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jijJLW+j3+x/lzyEMsdrDq2RyW059CdRkFzYk6q6Xng=;
        b=Asamo3VewWLErWJdMgJaXdscj3mSEx4AhXEw2m7WVbIVuW3TcTDLbuZHO88DGn/FRY
         QJ8QGteAnZ5bxOokS3OnF2M2o6Cp5i3nlB60YZ812CXCOUaepe6J1X7kwkUKVeRcItUf
         AaYOg95YgPWYZsyDpirgxOVTIjboiWYvFrKzydVXrdK7onhxpbVOQkZ7DMumvPe1Fb3N
         DSOGnfPuEXYsVw5Tl560ZtTaqA3n2PK0YQddKNUCtD3O6OPX0vK0NPLi2VQl1+ADRyjM
         f15YewDEu9GOgGCpYQeAQ640Jx7nWx0pUrpX/OoqXOAfQ0wrm46PLJcdMUbls3pHU0CV
         WTNA==
X-Forwarded-Encrypted: i=1; AL+hErEbhP7aXR9E/dwLB+aftP042XsWxSKsWhkqMr6YDkL1Yj3oZGLyNv0HWjowVP12YXFSDKvRq7ncw7kVKe4W@vger.kernel.org
X-Gm-Message-State: APuU4Z9a0mNYjtXOydFhi2C/45D4m1rf4N/wg2exD8XtLIAx/tzXlzcL
	PkMOkC/oxh/ROE+DNXSQCLG2M4VDQTq2NyyEfPEjg0ywGgSuEx0QvNMRKTQjXBv/b/AB
X-Gm-Gg: AZFdTZeqHsUsqk3q1i0iw1vIWi+tAtZptAPxIQOdQ8J7OzQDTC00PaAHi0IK6IukOGq
	eFFb81GBvRJ9+9Yc2UKjg89MDBFdEc67EZ7TuzizaVZRSwrizTMUpgev0KNE1ZzrJ+nRd6QTEQV
	SHxV27ue+RkZrDd9p7CuMwR74quq3RmAJ1Y+Gdzr+GJhEgyqXgELAtOuXYMssfBTo8OoL//vjr5
	tuLWdqkIUp0ymiuLO28f5A+ITQwNBreTSF+Zmm2a7qdLJXqJ5+6Jydt723R50DpjfRCTGmImt4D
	fKEsgUZyRWA9QZr+sPcXwznU1FEGVOMbrx9fqfN77bakhfeNAk7Gh4AN3tLTSw38jpd4JHc1XJx
	L9I4jSZaqUEZ4AGNebD81wtirnWN71mg7UKu8vj8RZa5+s0yfZ0lDs42QZuoX8XIbHUij1NqX7K
	gsxoEO4wHHOKljE8HNxusPXwl5kLYhYYtiDSOjsOUFwKLIuaJV+rg00Q0gVWFCOmr6r914JMgXO
	83kx5oPBwAniAupVXpeqoryRubQeXSEmxU3Dg5o4roXPD18P3+xNxKnQz+Vz/XetytTs6KzJr1S
	5UU/Oan7vstwQfSlyKpk149Lkj3yov5doHyfIVOLTAI6SYzrdvNI/TyP4F09xXey7A==
X-Received: by 2002:a05:6402:1ecf:b0:6ba:92c4:2314 with SMTP id 4fb4d7f45d1cf-6ba92c42493mr22436825a12.11.1796202844141;
        Wed, 02 Dec 2026 01:14:04 -0800 (PST)
Received: from [10.0.0.233] (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1aca67c8sm9756700a12.0.2026.12.02.01.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:14:03 -0800 (PST)
Message-ID: <18d869004cfc1715943434d8b8257fcd2d7fbbbf.camel@amutable.com>
Subject: Re: [PATCH] proc: fix data-race in proc_invalidate_siblings_dcache()
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-kernel@vger.kernel.org, 
	syzbot+c477bc599c896b5de237@syzkaller.appspotmail.com
Date: Wed, 02 Dec 2026 10:14:01 +0100
In-Reply-To: <20261201-work-procfs-kcsan_siblings-v1-1-5b6de990d05d@kernel.org>
References: 
	<20261201-work-procfs-kcsan_siblings-v1-1-5b6de990d05d@kernel.org>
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

On Tue, 2026-12-01 at 11:46 +0100, Christian Brauner wrote:
> proc_invalidate_siblings_dcache() reads the head of the sibling inode
> list without holding the list's lock while an inode on that list can
> be
> evicted and removed from it at the same time:
>=20
> =C2=A0 BUG: KCSAN: data-race in proc_invalidate_siblings_dcache /
> proc_pid_evict_inode
>=20
> =C2=A0 write (marked) to 0xffff8881048a01d0 of 8 bytes by task 6951 on cp=
u
> 0:
> =C2=A0=C2=A0 __hlist_del include/linux/list.h:1045 [inline]
> =C2=A0=C2=A0 hlist_del_init_rcu include/linux/rculist.h:238 [inline]
> =C2=A0=C2=A0 proc_pid_evict_inode+0x7c/0xd0 fs/proc/base.c:1918
> =C2=A0=C2=A0 proc_evict_inode+0x45/0xa0 fs/proc/inode.c:41
> =C2=A0=C2=A0 evict+0x301/0x570 fs/inode.c:829
> =C2=A0=C2=A0 iput_final fs/inode.c:2036 [inline]
> =C2=A0=C2=A0 iput+0x44f/0x5d0 fs/inode.c:2085
> =C2=A0=C2=A0 dentry_unlink_inode+0x29a/0x2b0 fs/dcache.c:510
> =C2=A0=C2=A0 dentry_kill+0x135/0x4f0 fs/dcache.c:857
> =C2=A0=C2=A0 finish_dput+0x9f/0x1d0 fs/dcache.c:1032
> =C2=A0=C2=A0 dput+0x43/0x50 fs/dcache.c:1073
> =C2=A0=C2=A0 proc_invalidate_siblings_dcache+0x1e6/0x2c0 fs/proc/inode.c:=
143
> =C2=A0=C2=A0 proc_flush_pid+0x1d/0x30 fs/proc/base.c:3457
> =C2=A0=C2=A0 release_task+0xa0c/0xba0 kernel/exit.c:292
> =C2=A0=C2=A0 exit_notify kernel/exit.c:781 [inline]
> =C2=A0=C2=A0 do_exit+0xd64/0x1530 kernel/exit.c:992
>=20
> =C2=A0 read to 0xffff8881048a01d0 of 8 bytes by task 5112 on cpu 1:
> =C2=A0=C2=A0 proc_invalidate_siblings_dcache+0x2a/0x2c0 fs/proc/inode.c:1=
14
> =C2=A0=C2=A0 proc_flush_pid+0x1d/0x30 fs/proc/base.c:3457
> =C2=A0=C2=A0 release_task+0xa0c/0xba0 kernel/exit.c:292
> =C2=A0=C2=A0 wait_task_zombie kernel/exit.c:1285 [inline]
> =C2=A0=C2=A0 wait_consider_task+0x1131/0x1630 kernel/exit.c:1512
>=20
> =C2=A0 value changed: 0xffff8881071611b0 -> 0xffff88810718e530
>=20
> That's benign. Proc inodes are freed after an RCU grace period, the
> list entry is removed under the lock so a second hlist_del_init_rcu()
> is a nop, and igrab() fails for an inode that is being evicted. But
> the
> head is an RCU protected pointer that we read under rcu_read_lock().
> So
> read it with rcu_dereference() like hlist_for_each_entry_rcu() does.
> That also gets rid of the sparse warning about assigning an __rcu
> pointer to a plain one.
>=20
> Reported-by: syzbot+c477bc599c896b5de237@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dc477bc599c896b5de237
> Fixes: 26dbc60f385f ("proc: Generalize proc_sys_prune_dcache into
> proc_prune_siblings_dcache")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Looks good to me. Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

> ---
> =C2=A0fs/proc/inode.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/fs/proc/inode.c b/fs/proc/inode.c
> index 02aa3e5f8c930..7c402acad6692 100644
> --- a/fs/proc/inode.c
> +++ b/fs/proc/inode.c
> @@ -115,7 +115,7 @@ void proc_invalidate_siblings_dcache(struct
> hlist_head *inodes, spinlock_t *lock
> =C2=A0	struct super_block *old_sb =3D NULL;
> =C2=A0
> =C2=A0	rcu_read_lock();
> -	while ((node =3D hlist_first_rcu(inodes))) {
> +	while ((node =3D rcu_dereference(hlist_first_rcu(inodes)))) {
> =C2=A0		struct proc_inode *ei =3D hlist_entry(node, struct
> proc_inode, sibling_inodes);
> =C2=A0		struct super_block *sb;
> =C2=A0		struct inode *inode;
>=20
> ---
> base-commit: 9cf8c00eb41ff7cbedf3a3ee9ba77fd49d7dfb06
> change-id: 20261201-work-procfs-kcsan_siblings-b9dddc86fcac
