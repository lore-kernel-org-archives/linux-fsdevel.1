Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796474439;
	b=w71fMEnnSIvVbS8VXCnECi2STz1ywJNcrhCT4V/2tNhqBJPZndpROj/nz6veeecEzv/6
	 3mjqlW0u/WEMADK4b2qqNxUCbRAaQZGYFiH7Vc0PW1jnxVfEH6ASBjVaXBAVUuFUs8/ii
	 CaXVBpmeCByzdfcnbKltJ3nOZuMDTS64HJqI4sXfkTUYqKq73DflUEsBW4dyJ5e+HGnc+
	 6lReW39Ojs2iiGLab07f50leROStwYWSkM7qpohzqCO+be4isHWV6iisiyThyF02p8SUW
	 XMI4MBK5QKs/BNJc0fvHx2foaVqOWtgVTCVwGpdN1NIWPs++wACbE1cIYIRMvJAZeCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
	b=sI2EwrQ0RUiQ5b0dyiwfXFlZBXyIX2TpvVSCAoXvxq7aI8MH0p0CmxneqLiYd7AdzBx7
	 C5tV40kAgY0hwpy/GPXC+7NF6xXRdxAQxPZ9Mqz1qeJ4vbNjawGdAtesMbzUP+uMlAqLM
	 Hb5I4GhnERNKBXTV1TtT/rYRInj4TLj5DY7QDOpfi/SGczpbVwhd3d7bJa5mv7YlRJ3AS
	 1WvBb2rlY2XU59KS6deqItTNTv8x4wxkgM7w/z9YcsIe+37//eU9U7R5qvGG2gSg2T+wE
	 4xoYAWpxGYnowoFf3j5pbfQnLBzGfEpUR7JSslh/7m1aXIPkVFH+//rlS8fHb0xffVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxeW52Qb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B52606A322
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 12:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B52606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxeW52Qb
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso1983033a12.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 04:40:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796474437; cv=none;
        d=google.com; s=arc-20260327;
        b=ghJe/3iFV+MYdmGIbixYpUjAajWbg3YUXf6rabp9kfZh11FOUEt3FkKwF9ZupJORT+
         jJG0d3zGoFU2OjVqdO9W22UgYmdnD09IaHFNaXW0CC3sD7fzX4Nbbnaxv3EMIiR1rwaA
         b9R0aK65UNgNcyfw6qm5cDTCtLMV7CKXSjnTLdaHK+MN2/hRfjTmET/PF5+D/frxjX0E
         +D9R4XS1BT0bGtBAbTatlbsXRF2J6O0A9/8M4D0gtlEIBmsILzYpxvYktcBrREJqjHkJ
         XsUG78r6OskA/VsXZDIjViQmx1ol89XvKAklS+gfg7RbME8m5S+aKKRdTngBa1+jWVZE
         GnNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        fh=gVvW1xBK7Mr9rs6AMn1vYdSn6pCh5adL3drboXBUWeg=;
        b=otyzO9Rprmyfcyw+QEzJjJKXwsWE6XOt7QQ4qCUDD2HxYThzbeEp4hh3NgBU083TzQ
         xEsXBTpbMu/m2Uc81nOLDKLlN2iuH/SWgrOiILaInW3E6NHMjSgUbtSQ2aRSlJtOLOVt
         F/yUVfc0O1E0zwVGluBD5oJ9U76PT5mCkb/aXsPjQKgwX0qaly5rrP1jWeuwAUbGB95w
         huhe4rxrCZmOdSKqOYCLNJ1JIjJixDFp2snTN8SQ0KexvIeASMHjzyLdnYcAr6QC46RC
         sL/vw2mCLmx6Z7qT1wIiU0I00j8sBBk/kw1Z4YSfZ7HkpKEuu1F5UC4fwgBVa925FwG6
         dhgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796474437; x=1797079237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        b=lxeW52QbudEBZCxWn20AWR5vdPqOOqrniL0Sk2AVBp5haBexToWblpQrl5cVL617Fo
         GjpxeV5LHKCijkSnGMTCnYa2GwEPqdBsdp4zSM8Dir41myKlVwkJzWtWDU+fTWtl9X5s
         cnGPJZ79R1JV9dv94DFh2gO9cSkLCeYGjWO31L9I5RfI/yE9N0TYgBbmihQYkJOA4Avi
         CD/u8Y6gzIuRPopKJr5KzhxBFeeTZY3H0AkSafUbN8tcnYAKu1SnXz71pjesiTzpFebp
         FLvu4ezcrroSGy+5rE8+m3U6R1F9J+0iSV4WGXgshl+0bU7ek0hvFSvjqXMQvSHwVHWY
         1EDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474437; x=1797079237;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        b=Ew9Wluk/UbiYPDZIFwcFspoOWsiEs+XkhyPvNJgnSwjv6R/FwoEtU+vyW4y2mzuMKr
         qFSii5o2N/MBf6ybzy/Se9WUrFP1NwH7cohjonBjrFeoGeKYq15k1Bg54YwZyx/yDoFX
         BVq/xIOoU0YFkBdQGA6z7Iv85s9Useb/A8wO5T18VxinpsZrAB+8G/BcrIoAz1m3/zvP
         wJHsAXzcWzLiUbqdCnQq6noiI+oPOL4CqLhLSlX4SY5vr36hezNRWNF6e6e/fJI7HDGP
         kiifUylVDydWF4ZEbl+RzUTieAMhBdBHD+eHwkWIecQ8FdLds8nwnQraC1yzIhEkBTtI
         Q/wQ==
X-Forwarded-Encrypted: i=1; AL+hErHrtSrjtgvu8Szo5DKXXUgqjdc1wD/C8NJbB7rhx3zqHEs1GNPctzrW85FU+cBWUjksOle6Ovqx3Hfgj8VQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEsAtXKUabn4ikrpxQ/L5q/ejfBYkK/WqdFxSSFaqRAVufy5Z6H
	lrH//6iErz4xLVjSqH7C9yr5b0bGw8dFPypIhhGQygZjPDnqF8Lsq2fKO5c6H5E7NacbzdLKppc
	5IwiWEM8J8ziaeOpSb7YRpUTqIwtTdEc=
X-Gm-Gg: AZFdTZeu+i4yUEI5oRqMEEK0a1qlshBnPkAb5yD3AwOM3IvChYMEOcaz12FQqbEXYjn
	ITay6c99Rs9eN6Se/gIuafC9A3faQ7eRIxwDSukqfZd2CtOWLBwOnUT8Y1F/Qy+otRLkcjxGEGj
	4VineDzm4H0S556YR1ph4fbyvE8jQOytpaC9eXgPGyNi3OOtOCdWV1416aN4ondYkgxuj/6laRf
	7MdblPfe9Egj2PCa+hBEZf3Rb+k/S+NP3j7uySsid4SMYDBRTSa3CKiuGjZuNn6Y9CDWVZ5NAQL
	cYn2VNs8wrnATmNFojPGsuZL3iPzKOMwhLF43sol+qnRqq66XlK354+KDD1gSySfM1fNQMZ5xCA
	X7Ki24GTy+76FM603+Riq6tmZySK1rE/kbCF9xctzMXjcV5R01lbVAi5LJZsrZp1JRMyfAA==
X-Received: by 2002:a05:6402:c746:b0:6bc:2470:e2f3 with SMTP id
 4fb4d7f45d1cf-6bcc1c0cdebmr2992368a12.31.1796474436771; Sat, 05 Dec 2026
 04:40:36 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
In-Reply-To: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 13:40:24 +0100
X-Gm-Features: Aa3M54pVNq_02UNnD7x1kXoytcRVPb7eD7gpRdoDvdsWwnKpYt_gXjG0L4xVTAA
Message-ID: <CAOQ4uxgKFzFpNTCJFCfXmCa+TEw6_HNkDtM05LeX06HzSfG9kQ@mail.gmail.com>
Subject: Re: [PATCH v2] ovl: do not revalidate disconnected real dentries
To: imeoer@gmail.com, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:14=E2=80=AFAM Song Yan via B4 Relay
<devnull+imeoer.gmail.com@kernel.org> wrote:
>
> From: Song Yan <imeoer@gmail.com>
>
> When looking up a copied-up non-directory file with a lower origin
> after dcache eviction (e.g. drop_caches=3D2), ovl_lookup() decodes
> trusted.overlay.origin via exportfs_decode_fh() -> d_obtain_alias() and
> stores the resulting disconnected dentry (d_parent =3D=3D d, d_name =3D=
=3D "/")
> in oe->lowerstack[0].dentry.
>
> On the next cached lookup, ovl_revalidate_real() invokes
> d->d_op->d_revalidate(dir, &n.name, d, flags) on that disconnected
> dentry, passing d's own non-directory inode as dir and "/" as name.
> VFS never calls ->d_revalidate() on IS_ROOT() dentries, and on a FUSE
> lowerdir this fails persistently with -ESTALE: since v7.1 (commits
> 2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0
> while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
> immediately; on older kernels fuse_get_dentry() invalidates the entry
> timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
> which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
> -ESTALE without dropping the overlay dentry, subsequent accesses keep
> failing until the overlay dentry is evicted.
>
> Reproducer with a FUSE lowerdir (index=3Don ensures origin decoding is
> enabled for FUSE's null s_uuid even when redirect_dir/xino are off):
>
>   mount -t overlay ovl \
>     -o lowerdir=3Dlower,upperdir=3Dupper,workdir=3Dwork,index=3Don merged
>   echo copied >> merged/f
>   sync && echo 2 > /proc/sys/vm/drop_caches
>   stat merged/f   # ok
>   cat merged/f    # ESTALE
>
> Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
> and return 1, matching VFS behavior.  The upper dentry is still
> revalidated as usual, and a root or disconnected lower origin dentry
> has no parent-child name binding to revalidate.
>
> Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
> Cc: stable@vger.kernel.org
> Signed-off-by: Song Yan <imeoer@gmail.com>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Christian,

Would you mind picking this one through vfs.fixes?

Thanks,
Amir.

> ---
> Changes in v2:
> - Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
>   as suggested by Amir Goldstein.
> - Update Fixes tag to a9d019573e88 ("ovl: lookup non-dir copy-up-origin
>   by file handle").
> - Update the FUSE epoch regression version from 6.16 to v7.1.
> - Keep index=3Don in the reproducer (FUSE leaves sb->s_uuid null, so
>   ovl_lower_uuid_ok() disables origin decoding when
>   ovl_allow_offline_changes() is true).
> - Link to v1: https://patch.msgid.link/20261204-b4-ovl-disconnected-reval=
idate-v1-1-f9bf277d1a43@gmail.com
> ---
>  fs/overlayfs/super.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index e61aab199..94e1d00ce 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -95,6 +95,10 @@ static int ovl_revalidate_real(struct dentry *d, unsig=
ned int flags, bool weak)
>                 struct inode *dir;
>                 struct name_snapshot n;
>
> +               /* Like the VFS, do not revalidate a root or disconnected=
 dentry */
> +               if (IS_ROOT(d))
> +                       return 1;
> +
>                 if (flags & LOOKUP_RCU) {
>                         parent =3D READ_ONCE(d->d_parent);
>                         dir =3D d_inode_rcu(parent);
>
> ---
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> change-id: 20261204-b4-ovl-disconnected-revalidate-58343ebb61ce
>
> Best regards,
> --
> Song Yan <imeoer@gmail.com>
>
>
