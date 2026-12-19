Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797721211;
	b=JhJg/8il/oIhygrGrIBgKxVuM5+Kj4+8v4yzsNUjpVi153SIkg8p4/lxDtrFOdWfQmtq
	 +4E7WnnjEVBXricIg3bBOjECA80SsjJLjC6c89zKUB0opprS6JH9SRbIWEod4Y/vsU+n9
	 v5nNgTar4v2tudYDCPbP0Mu7fX1KQ4Xt044b8QXL+sZlN5CwwYSS9BjaMd1IpH0Ye/MkE
	 KNqOkuoFo1zL6vl+x+kajV/rRYwz9uG+nGlDtvaYWXDe9X7HPbnzBvIes0JMv1WhIoela
	 cXoiuSMsBI6H/bF1pj288JSYWIjQLuMDvqLZ+HVmwu94K1251TbokSNCdnaUfvbqY8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=97halJw3PG6froCD+xxtuCNX7OYXYmqnUNxfMTzWBPg=;
	b=N6KShgHX+ixNMXotDjFhSchoUe/JQPXaFdGxUwxN3vVNa9qODPrP7lLtAGbv4w4uvKKD
	 uvuDFhnmaF13nC9zWKAq554muv2MNW2QB9+vSpMpVgk78R6ExWPufiwsxOB6+2N7jp0q9
	 W9nT0NWOyj9pXT5M0p4W5UvR4t7Gyu3Q9dpendVod2FNTUS/euiuBL6SPv9Vwdxc0xLQ9
	 RFHaRT+cdiXZvk4hwqb69hhLUZuejK9awVqpWwDBWbfR8FcG28Ld8Iyt6OdfgzoAha9U8
	 t/CvOQDDe+Vc4Y8QuJD93rAB7m4rS9fNLrT6CSwK7VP35+LETHmrFC36RgybSMx0ErA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L4/RN3fD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69533606A336
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 23:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69533606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4/RN3fD
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so3426270a12.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 15:00:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797721209; cv=none;
        d=google.com; s=arc-20260327;
        b=WJV6iOM480jf+lYANmV77a2NtVa2e57+XIBrGp8gF516X+4aZX1HCsTb/YxU0iMaRP
         vBiQg9UvM4UrBssZ+QY2FJ2A1Nm39axzHCrOKQEPWYH0iFHZAT9ajOTPY7q6TfrLkC6g
         JPPzfwjZOb/Kz/RhwlyI1DsGikDDSTnuOUqs7PxC1Pdum+/GYPhXmMfhck12fBi3/49P
         tPmb9FD2Ll0ATQ/Ee+0jp9Y/KiszvMORA5NDYgDM4z1YVvrSbKzCcka/1TqBnjy7Flqs
         l7U5cmteMkXg1wNWNDmES3y3E+evb2Ns3zjIKgM6ATLCwBKCT7bSRNGYNFM17M+PxEqM
         ULWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=97halJw3PG6froCD+xxtuCNX7OYXYmqnUNxfMTzWBPg=;
        fh=UZeHHRU7qb0DTrmAsjCHdCdtm8cakRoU3MDYZ2bDZ7g=;
        b=gR/EVd4Qj7AhH/TOQRctj2HptyN3swULcD0EuH9uaHnmgZzBcaL+qvPoDXeVdnFmDu
         py9vvVqjpn4nWUkQhg52g4c4gfzRAHQT3w4Rj9bx11Rxr644s+KyHxg193EdifJxXyj1
         /Ze9lX7s/swbe63MD8GyVrB7TxSoz8jwXzbI+Km4O/Sk34bAKPp00M4TuOKeZpK6b3HD
         ptsAPLZ/yLhQafn9tghvekrLJTmXy+MEhQc9E8jekPPPzakk3inw9KAAr8Rq6fNX5Ut6
         zr1ODIfsirb0yh9dx99FEcTiv4Z9cXY0WQN3hC1v1aAXR2sPKL8A3Pur6ZcyfcyhTNVm
         /dCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721209; x=1798326009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=97halJw3PG6froCD+xxtuCNX7OYXYmqnUNxfMTzWBPg=;
        b=L4/RN3fD45TIGhp4C1pJefRj4yHV+QZyggh6I70PFPd7vHTNIkHDmmEhUdOytPcE3g
         7Qexxa8L4TRH5n/6yGFmguJHPw9XXpskHNxL45hmDu2NsplHlVxRvy1UgoE8hkvyBHgf
         DSGqrghk313ysZ3YrZQ/TfOwPL+ulnLByPMlwyXLzvO4SYZbetgqtPxn4uazGSf4OoqQ
         SLcfYIWsDBegEGS3JcM3ocOamvlXExzOL52G9EAkFk30C3fx6GJnuuu4xFsuiTqPl281
         F77Lba5QK/CEoel7hnXOnIEzPVZSZhL3ypO3WP/6wvYis+fuRIt6zwZvsOP1UOLB6lV7
         LQaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721209; x=1798326009;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=97halJw3PG6froCD+xxtuCNX7OYXYmqnUNxfMTzWBPg=;
        b=xSYMfvlBCjk+uXVYdaBRoFz/L9LP0TtU5+r3XZvd1k49MFe6OGgjwSoyJkdU7I3Gno
         tDo7KbK7xFJ0S5bm6LWQZz4wEKA/ba3rhwHbkcutK52ZCsj1gbznMZXiq09m5Wi6480C
         onMiB4tm6P56rdQoQOD6yKksqO3N3AS/HvV9rdoajbUuBhkCaFNecmq+2ImQwS1NDhJP
         La4CJdyIZlGuS/Sg5pSttly75g4fNutby+viwuxIKLOs5+hc2BFQnqXYLCBJh8PfJzi0
         ob5SRozb2HUmQs5IY0g2dlwCM4sO8n1JyO2X7e9iNWc4XTXyVWNOlI4wxipfhyznZZSn
         v2WQ==
X-Forwarded-Encrypted: i=1; AL+hErHX94aBD7xm/Y1QNHQMCstvAP3NqJH0wDcwdl/uBn0saexYUjNNdB8kY578birjCaNTMkmo/7dQm11UNopQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGQfrhSODmjMkRuTmNZFgL9WSETg+hjdgIm5sFGLVOc8tmBso5w
	PbSasL4wId1mRjG1gu4Q3el3bhRaVSNn4vvX6vj+CBHu3bkQtMIdAl33AFlLr00LOjh++XB2sKs
	Zyyn0sISyjEx3bW0jRG6rt+E+MLkhTOI=
X-Gm-Gg: AZFdTZcmOqN/7nDO9mOUbzwoDOjjGh0NfIcGb5SZPsRLtzeZTy+Ym+qOBo3BDzMyGwB
	Li2+ZB/y8sSBJPIcGhizo2pytMoe34rhI0An/pe2AjYnhc2Nk82EbIgajO7iahH//4tL+SIJS83
	7GunDaNSCbN7I0H+c9VDU6vjGlmfGLR0d2N7FrCKtHZwNS6vWSCJANxiFyN5j+hTt4L0piId3hD
	e/fqxzsv461DZH/sTlWxveBGX7BEEpBiddW1xU1ZQeDcOYDf3+p9pFy+YCFRhVMXXBgPqSgVNlb
	JnYrRbEII4tlC68pwUhKYgWXqojqjVsDsMnUEw2j4MIStbMotvemY+o3jwIpOrSL+JvU8iDj2/O
	rzkQ9tJ9tdP4HlIYauPPsF1ZSxNtz2GtUZx7FxPhAAtbpsej1AyH9cNc/X6a1Svrg3Sootes9KZ
	Cs2dBomUhnQtNfs7Q=
X-Received: by 2002:a05:6402:c6c5:10b0:6ba:4a8b:96ca with SMTP id
 4fb4d7f45d1cf-6ce64496b44mr774559a12.8.1797721208224; Sat, 19 Dec 2026
 15:00:08 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io> <20261211-b4-ovl-containerized-sync-v8-5-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-5-38df60ef4bec@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 23:59:53 +0100
X-Gm-Features: Aa3M54pjzYj4jv03AaC015osVeTX6MLOzuEhORe_jCvpuEGcU6a0RAesNf2Cbd8
Message-ID: <CAOQ4uxgH+2Bsm5jSNSXAaf7=aZNKQAmrF_Uwifb8585cR3zXsA@mail.gmail.com>
Subject: Re: [PATCH v8 5/9] ovl: add a list of the inodes that a sync has to write
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Christoph Hellwig <hch@infradead.org>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:31=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> syncfs() and unmount of an overlay write all of the upper filesystem,
> because overlayfs does not know which upper inodes it has modified.
>
> Add a list of the modified overlay inodes, so that a sync can ask the upp=
er
> inode of each what there is to write.  The list holds a reference, so
> repeated lookups of a file do not keep adding entries.
>
> Nothing tells overlayfs when an upper inode becomes clean, so drop the
> clean inodes from the list when memory is needed.  Use the hooks of the
> superblock's own shrinker, since reclaim in a memory cgroup would not run=
 a
> separate one that has no list_lru.
>
> The hook only queues a work item, because dropping an inode can delete an
> unlinked upper inode or write the timestamps that lazytime has deferred.
> Both need locks under which filesystems allocate memory.  While the upper
> filesystem is frozen, the work item only drops inodes that need neither,
> though it can sleep until the thaw if it races with the deletion of a fil=
e.
>
> When an inode is tracked, sample the wb_err of the upper mapping.  If
> writeback fails from there on, the inode is not clean until a sync has
> reported the error.
>
> Nothing is tracked yet, and syncfs() still syncs the upper filesystem.
>
> Suggested-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Josef Bacik <josef@bacik.io>

Nice!

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

> ---
>  fs/overlayfs/Makefile    |   2 +-
>  fs/overlayfs/overlayfs.h |  11 ++
>  fs/overlayfs/ovl_entry.h |  12 ++
>  fs/overlayfs/params.c    |   2 +
>  fs/overlayfs/super.c     |   7 +-
>  fs/overlayfs/sync.c      | 305 +++++++++++++++++++++++++++++++++++++++
>  6 files changed, 337 insertions(+), 2 deletions(-)
>  create mode 100644 fs/overlayfs/sync.c
>
> diff --git a/fs/overlayfs/Makefile b/fs/overlayfs/Makefile
> index 5648954f8588b..080fb902bafd8 100644
> --- a/fs/overlayfs/Makefile
> +++ b/fs/overlayfs/Makefile
> @@ -6,4 +6,4 @@
>  obj-$(CONFIG_OVERLAY_FS) +=3D overlay.o
>
>  overlay-objs :=3D super.o namei.o util.o inode.o file.o dir.o readdir.o =
\
> -               copy_up.o export.o params.o xattrs.o
> +               copy_up.o export.o params.o xattrs.o sync.o
> diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
> index 4749979b4ebea..74e5ed1fe477b 100644
> --- a/fs/overlayfs/overlayfs.h
> +++ b/fs/overlayfs/overlayfs.h
> @@ -65,6 +65,8 @@ enum ovl_inode_flag {
>         OVL_CONST_INO,
>         OVL_HAS_DIGEST,
>         OVL_VERIFIED_DIGEST,
> +       /* On the list of inodes that a sync has to write, under i_lock *=
/
> +       OVL_TRACKED,
>  };
>
>  enum ovl_entry_flag {
> @@ -903,6 +905,15 @@ struct inode *ovl_get_inode(struct super_block *sb,
>                             struct ovl_inode_params *oip);
>  void ovl_copyattr(struct inode *to);
>
> +/* sync.c */
> +void ovl_track_init(struct ovl_fs *ofs);
> +void ovl_track_exit(struct ovl_fs *ofs);
> +void ovl_track_inode(struct inode *inode);
> +void ovl_untrack_unlinked(struct inode *inode);
> +void ovl_drop_tracked(struct ovl_fs *ofs);
> +long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control=
 *sc);
> +long ovl_free_cached_objects(struct super_block *sb, struct shrink_contr=
ol *sc);
> +
>  /* vfs fileattr flags read from overlay.protattr xattr to ovl inode */
>  #define OVL_PROT_I_FLAGS_MASK  (S_APPEND | S_IMMUTABLE)
>  /* vfs fileattr flags copied from real to ovl inode */
> diff --git a/fs/overlayfs/ovl_entry.h b/fs/overlayfs/ovl_entry.h
> index 294f68340f415..0446c1afc4410 100644
> --- a/fs/overlayfs/ovl_entry.h
> +++ b/fs/overlayfs/ovl_entry.h
> @@ -94,6 +94,14 @@ struct ovl_fs {
>         /* r/o snapshot of upperdir sb's only taken on volatile mounts */
>         errseq_t errseq;
>         bool casefold;
> +       /* The inodes that syncfs() and unmount have to write, see sync.c=
 */
> +       spinlock_t track_lock;
> +       struct list_head tracked;
> +       atomic_long_t nr_tracked;
> +       /* Drops clean inodes from the list when memory is needed */
> +       struct work_struct release_work;
> +       /* How many inodes reclaim has asked release_work to look at */
> +       atomic_long_t release_nr;
>         /* ->layers, ->fs and ->creator_cred are read by rcu pathwalks */
>         struct rcu_head rcu;
>  };
> @@ -168,6 +176,10 @@ struct ovl_inode {
>         const char *redirect;
>         u64 version;
>         unsigned long flags;
> +       /* On ofs->tracked */
> +       struct list_head track_list;
> +       /* wb_err of the upper mapping up to where a sync has reported it=
 */
> +       errseq_t wb_err;
>         struct inode vfs_inode;
>         struct dentry *__upperdentry;
>         struct ovl_entry *oe;
> diff --git a/fs/overlayfs/params.c b/fs/overlayfs/params.c
> index 3e503d0f08608..9133a2ea1c53c 100644
> --- a/fs/overlayfs/params.c
> +++ b/fs/overlayfs/params.c
> @@ -863,6 +863,7 @@ int ovl_init_fs_context(struct fs_context *fc)
>         fc->ops                 =3D &ovl_context_ops;
>
>         mutex_init(&ofs->whiteout_lock);
> +       ovl_track_init(ofs);
>         return 0;
>
>  out_err:
> @@ -914,6 +915,7 @@ void ovl_free_fs(struct ovl_fs *ofs)
>         for (i =3D 0; i < ofs->numfs; i++)
>                 free_anon_bdev(ofs->fs[i].pseudo_dev);
>
> +       ovl_track_exit(ofs);
>         call_rcu(&ofs->rcu, ovl_free_fs_rcu);
>  }
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index 56a802cd23aca..2371a4d529d58 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -220,6 +220,7 @@ static struct inode *ovl_alloc_inode(struct super_blo=
ck *sb)
>         oi->__upperdentry =3D NULL;
>         oi->lowerdata_redirect =3D NULL;
>         oi->oe =3D NULL;
> +       INIT_LIST_HEAD(&oi->track_list);
>         mutex_init(&oi->lock);
>
>         return &oi->vfs_inode;
> @@ -251,8 +252,10 @@ static void ovl_put_super(struct super_block *sb)
>  {
>         struct ovl_fs *ofs =3D OVL_FS(sb);
>
> -       if (ofs)
> +       if (ofs) {
> +               ovl_drop_tracked(ofs);
>                 ovl_free_fs(ofs);
> +       }
>  }
>
>  /* Sync real dirty inodes in upper filesystem (if it exists) */
> @@ -330,6 +333,8 @@ static const struct super_operations ovl_super_operat=
ions =3D {
>         .drop_inode     =3D inode_just_drop,
>         .put_super      =3D ovl_put_super,
>         .sync_fs        =3D ovl_sync_fs,
> +       .nr_cached_objects =3D ovl_nr_cached_objects,
> +       .free_cached_objects =3D ovl_free_cached_objects,
>         .statfs         =3D ovl_statfs,
>         .show_options   =3D ovl_show_options,
>  };
> diff --git a/fs/overlayfs/sync.c b/fs/overlayfs/sync.c
> new file mode 100644
> index 0000000000000..8d5c25e4c754f
> --- /dev/null
> +++ b/fs/overlayfs/sync.c
> @@ -0,0 +1,305 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * The inodes that syncfs() and unmount have to write with fsync=3Drelax=
ed.
> + *
> + * An overlay inode has no pages and no metadata of its own.  What is di=
rty,
> + * under writeback or deferred by lazytime is the state of the upper ino=
de, and
> + * nothing tells overlayfs when it changes.  So overlayfs does not mirro=
r that
> + * state.  It only remembers which overlay inodes were modified, and a s=
ync
> + * asks the upper inode of each of them.
> + *
> + * ofs->tracked is the list of those overlay inodes, and it holds a refe=
rence to
> + * each.  An inode leaves it in a sync, when it is unlinked, or when mem=
ory is
> + * needed and its upper inode has become clean.
> + *
> + * OVL_TRACKED says that an inode is on the list.  It changes under i_lo=
ck.
> + * ofs->track_lock protects the list and nests inside i_lock.
> + */
> +
> +#include <linux/fs.h>
> +#include <linux/list.h>
> +#include <linux/mount.h>
> +#include <linux/pagemap.h>
> +#include <linux/workqueue.h>
> +#include <linux/writeback.h>
> +#include <linux/xattr.h>
> +#include "overlayfs.h"
> +
> +/*
> + * Nobody needs an unlinked file to be durable, and the reference of the=
 list
> + * would keep its disk space allocated.  An O_TMPFILE that can still get=
 a name
> + * is not such a file, but it cannot get one without a dentry.  The call=
er holds
> + * i_lock.
> + */
> +static bool ovl_unlinked(struct inode *inode)
> +{
> +       /* The link count of the overlay inode can be out of date */
> +       if (ovl_inode_upper(inode)->i_nlink)
> +               return false;
> +
> +       return !(inode_state_read(inode) & I_LINKABLE) ||
> +              hlist_empty(&inode->i_dentry);
> +}
> +
> +/*
> + * Is there nothing that a sync would have to do for the upper inode?  T=
he
> + * caller holds i_lock.
> + *
> + * Stores through a shared mapping dirty the pages without a call into
> + * overlayfs, so the inode has to stay tracked while there may be one.  =
The
> + * mapping holds the real file open for writing.  Read i_writecount firs=
t: the
> + * page cache tag is set before the last fput().
> + *
> + * That does not cover pages that are pinned through such a mapping.  A =
direct
> + * read into it that completes after the last munmap() and close() dirti=
es them
> + * with nobody looking.
> + *
> + * An error that was not reported yet is something to do as well.
> + */
> +static bool ovl_upper_clean(struct inode *inode)
> +{
> +       struct inode *upper =3D ovl_inode_upper(inode);
> +       struct address_space *mapping =3D upper->i_mapping;
> +
> +       if (atomic_read_acquire(&upper->i_writecount) > 0)
> +               return false;
> +
> +       return !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY) &&
> +              !mapping_tagged(mapping, PAGECACHE_TAG_WRITEBACK) &&
> +              !(inode_state_read_once(upper) & (I_DIRTY_ALL | I_SYNC)) &=
&
> +              !filemap_check_wb_err(mapping, OVL_I(inode)->wb_err);
> +}
> +
> +/* Returns false if @inode is on the list already, or is unlinked */
> +static bool ovl_track_locked(struct inode *inode)
> +{
> +       struct ovl_fs *ofs =3D OVL_FS(inode->i_sb);
> +
> +       lockdep_assert_held(&inode->i_lock);
> +
> +       if (ovl_test_flag(OVL_TRACKED, inode) || ovl_unlinked(inode))
> +               return false;
> +
> +       __iget(inode);
> +       ovl_set_flag(OVL_TRACKED, inode);
> +       spin_lock(&ofs->track_lock);
> +       list_add_tail(&OVL_I(inode)->track_list, &ofs->tracked);
> +       spin_unlock(&ofs->track_lock);
> +       atomic_long_inc(&ofs->nr_tracked);
> +
> +       return true;
> +}
> +
> +/* If this returns true, the caller has to drop the reference of the lis=
t */
> +static bool ovl_untrack_locked(struct inode *inode)
> +{
> +       struct ovl_fs *ofs =3D OVL_FS(inode->i_sb);
> +
> +       lockdep_assert_held(&inode->i_lock);
> +
> +       if (!ovl_test_flag(OVL_TRACKED, inode))
> +               return false;
> +
> +       ovl_clear_flag(OVL_TRACKED, inode);
> +       spin_lock(&ofs->track_lock);
> +       list_del_init(&OVL_I(inode)->track_list);
> +       spin_unlock(&ofs->track_lock);
> +       atomic_long_dec(&ofs->nr_tracked);
> +
> +       return true;
> +}
> +
> +/*
> + * The upper inode was modified through this overlay, remember the overl=
ay
> + * inode for syncfs() and unmount.  The caller holds a reference to @ino=
de.
> + *
> + * Do not ask if the upper inode is dirty here.  Its dirty flags are cle=
ared
> + * when its writeback starts, not when it completes.
> + *
> + * This takes i_lock even if @inode is tracked already.  So whoever take=
s @inode
> + * off the list either sees what the caller has done, or the caller find=
s the
> + * flag clear and puts @inode back.
> + */
> +void ovl_track_inode(struct inode *inode)
> +{
> +       struct inode *upper =3D ovl_inode_upper(inode);
> +
> +       if (!ovl_tracks_dirty(OVL_FS(inode->i_sb)) || !upper)
> +               return;
> +
> +       spin_lock(&inode->i_lock);
> +       /* A sync reports what fails from here on, or what nobody has see=
n */
> +       if (ovl_track_locked(inode))
> +               OVL_I(inode)->wb_err =3D filemap_sample_wb_err(upper->i_m=
apping);
> +       spin_unlock(&inode->i_lock);
> +}
> +
> +/* The caller holds its own reference to @inode */
> +static bool ovl_untrack_if(struct inode *inode, bool (*test)(struct inod=
e *))
> +{
> +       bool done;
> +
> +       spin_lock(&inode->i_lock);
> +       done =3D test(inode) && ovl_untrack_locked(inode);
> +       spin_unlock(&inode->i_lock);
> +
> +       if (done)
> +               iput(inode);
> +       return done;
> +}
> +
> +/*
> + * @inode may have lost its last link, or it is an O_TMPFILE that has lo=
st its
> + * dentry.  The caller holds a reference to @inode.
> + */
> +void ovl_untrack_unlinked(struct inode *inode)
> +{
> +       struct inode *upper =3D ovl_inode_upper(inode);
> +
> +       if (ovl_tracks_dirty(OVL_FS(inode->i_sb)) && upper && !upper->i_n=
link)
> +               ovl_untrack_if(inode, ovl_unlinked);
> +}
> +
> +/*
> + * Get a reference to the first inode on @from, and move it to the end o=
f @to.
> + * It stays tracked.
> + */
> +static struct inode *ovl_next_tracked(struct ovl_fs *ofs,
> +                                     struct list_head *from,
> +                                     struct list_head *to)
> +{
> +       struct ovl_inode *oi;
> +
> +       guard(spinlock)(&ofs->track_lock);
> +
> +       oi =3D list_first_entry_or_null(from, struct ovl_inode, track_lis=
t);
> +       if (!oi)
> +               return NULL;
> +
> +       list_move_tail(&oi->track_list, to);
> +       ihold(&oi->vfs_inode);
> +       return &oi->vfs_inode;
> +}
> +
> +/* Does only lazytime keep @upper from being clean? */
> +static bool ovl_only_lazytime(struct inode *upper)
> +{
> +       return (inode_state_read_once(upper) & I_DIRTY_ALL) =3D=3D I_DIRT=
Y_TIME &&
> +              atomic_read(&upper->i_writecount) <=3D 0;
> +}
> +
> +/*
> + * Drop @inode if its upper inode is clean.
> + *
> + * lazytime holds timestamps back for up to a day.  The last iput() woul=
d write
> + * them, but that cannot come while the overlay inode is tracked.  So ha=
nd them
> + * to the upper filesystem.  Nobody has asked for them to be on disk, so=
 there
> + * is nothing to wait for.
> + */
> +static void ovl_release_inode(struct vfsmount *mnt, struct inode *inode)
> +{
> +       struct inode *upper =3D ovl_inode_upper(inode);
> +       int err;
> +
> +       if (ovl_untrack_if(inode, ovl_upper_clean) ||
> +           !ovl_only_lazytime(upper) || mnt_get_write_access(mnt))
> +               return;
> +
> +       err =3D writeback_inode(upper);
> +       mnt_put_write_access(mnt);
> +       if (err)
> +               errseq_set(&inode->i_sb->s_wb_err, err);
> +
> +       ovl_untrack_if(inode, ovl_upper_clean);
> +}
> +
> +/*
> + * Look at up to @nr inodes on @list.  Dropping a clean one needs no wri=
te
> + * access, so that also works on an upper filesystem that is read-only o=
r
> + * frozen.  Only drop an unlinked upper inode with a freeze kept out, be=
cause on
> + * a frozen filesystem its last iput() sleeps until the thaw.
> + */
> +static void ovl_release_list(struct ovl_fs *ofs, struct list_head *list,
> +                            long nr)
> +{
> +       struct vfsmount *mnt =3D ovl_upper_mnt(ofs);
> +       struct inode *inode;
> +
> +       /* Leave each inode on @list, where a sync has to find it */
> +       while (nr-- > 0 && (inode =3D ovl_next_tracked(ofs, list, list)))=
 {
> +               if (sb_start_write_trylock(mnt->mnt_sb)) {
> +                       ovl_release_inode(mnt, inode);
> +                       iput(inode);
> +                       sb_end_write(mnt->mnt_sb);
> +               } else {
> +                       if (ovl_inode_upper(inode)->i_nlink)
> +                               ovl_untrack_if(inode, ovl_upper_clean);
> +                       iput(inode);
> +               }
> +               cond_resched();
> +       }
> +}
> +
> +static void ovl_release_work(struct work_struct *work)
> +{
> +       struct ovl_fs *ofs =3D container_of(work, struct ovl_fs, release_=
work);
> +       long nr =3D atomic_long_xchg(&ofs->release_nr, 0);
> +
> +       nr =3D min(nr, atomic_long_read(&ofs->nr_tracked));
> +       ovl_release_list(ofs, &ofs->tracked, nr);
> +}
> +
> +long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control=
 *sc)
> +{
> +       return atomic_long_read(&OVL_FS(sb)->nr_tracked);
> +}
> +
> +/*
> + * A tracked inode, its upper inode and the dentry of that cannot be rec=
laimed.
> + * While the upper inode is dirty that is as with any filesystem.  After=
wards
> + * nothing tells overlayfs, so look when memory is needed.
> + *
> + * Not from reclaim itself.  The reference that is dropped may be the la=
st one
> + * to an upper inode that was unlinked, and handing over timestamps take=
s locks
> + * of an upper inode that is in use.  Filesystems allocate memory under =
the
> + * locks that both need.
> + */
> +long ovl_free_cached_objects(struct super_block *sb, struct shrink_contr=
ol *sc)
> +{
> +       struct ovl_fs *ofs =3D OVL_FS(sb);
> +
> +       atomic_long_add(sc->nr_to_scan, &ofs->release_nr);
> +       queue_work(system_dfl_wq, &ofs->release_work);
> +
> +       return 0;
> +}
> +
> +void ovl_track_init(struct ovl_fs *ofs)
> +{
> +       spin_lock_init(&ofs->track_lock);
> +       INIT_LIST_HEAD(&ofs->tracked);
> +       INIT_WORK(&ofs->release_work, ovl_release_work);
> +}
> +
> +void ovl_track_exit(struct ovl_fs *ofs)
> +{
> +       WARN_ON(!list_empty(&ofs->tracked));
> +}
> +
> +/*
> + * Unmount.  The sync of generic_shutdown_super() has written what it co=
uld, if
> + * the overlay is not read-only.  evict_inodes() has left alone what is =
still
> + * on the list.  Only the work item can still be looking at the list.
> + */
> +void ovl_drop_tracked(struct ovl_fs *ofs)
> +{
> +       struct ovl_inode *oi, *next;
> +
> +       cancel_work_sync(&ofs->release_work);
> +
> +       list_for_each_entry_safe(oi, next, &ofs->tracked, track_list) {
> +               list_del(&oi->track_list);
> +               iput(&oi->vfs_inode);
> +               cond_resched();
> +       }
> +}
>
