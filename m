Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385209;
	b=qLcKk2qYvOzVrkJ8oI4IzSA1MOjkUzwVGCUqWSqExJaQVsuoyprhDO1fdnXXneKu8S44
	 jkzrhskuFVR2W4guUrS6TwTzJE5QYWQOym1ksriJZ+wsLaNPInNGobpZfM2EtMA44S4ca
	 K+0WNjwvENr6AMXYDQcE5MKkXw3U2wbvh4zgmEPwsQrUHdTZvuGMXk3iosGkRzPnIPh4a
	 h9N1X+3wTq/ihY7zrOFmJCHc0TsjoFk/9QOLkAexGfbX4f2a7VrV6relyXuo4Be1oD1b/
	 393omxLUmI2rCVJqUGZq6L9ws0Bhq/JuxUVGGnoKehtXqRsMTmfYrztD6NpXdfc0obw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
	b=BYDfXp42gezpfsccTF+p1Kwl89qh9j1286EBEtzuGP+8mk6R1p/H2jSk+4R7NR3NprVF
	 /s+wR1n0BnyxMOj9MOyezl/FYYyLBhia05qnnaBsC7rRevqy3KY8Dvr2itNk4/iCz27J4
	 msaN79fLMF3btJIs8PML4pw+Wod0Q5t07ihXejnvmixLF2vQIOqaFeehqzoPFWT9v+xXj
	 hY9YtQ+gUf3RbR6nM7nK00/7m2nbMwDacDl34YhGutq0r8N2Q3PWxkWvmRlJmtbJsZBtt
	 5jvl72adwbgXLIB4iHvX85DgJ5BW+FE6K/Okj5zQL63CjEv52A3CT81sXCoa/Nx+VtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4otmE6V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0FA606A338
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 11:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C0FA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4otmE6V
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1191200a12.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 03:53:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796385207; cv=none;
        d=google.com; s=arc-20260327;
        b=dl468rKF7M3m4M+mmqkHykBXqTsgXDXNmczdyTrtpoIOCw4cfdy2yGphCJXTWOWZKu
         kpnrkj9R7VPRFhEooOHHqUBrH70Ww4AZ9WIWo0TjE5H0p+DZn7pz3ZvwJuC+omYxvAb8
         IeupnNxujVwYKaHbhYXhG5fvrBCE8+bn9nYaSy86lTNmSUPinyOJXUu80KvgjNshtm/3
         y9fZbaKLcG2ZgEb17NUsC3KmE+Oqlv01TErlSFgj+Hx+Mq5mCpok2VDKC4nSHdYSUQzP
         OARWLqA0ZYeB234Ixi1FRQvQbFs5TSwYXApsuSRAoiNeQBFaW9F1a0/mPERB3wQ5zsr1
         GpcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        fh=lLjrskUEOzqHomGJNC3TrvOmYIBQze8oXfjtk3tMPic=;
        b=cpIqZE+Dyj7uv3WockSPe1CzlIKc6nzeXhSHQP9GR1QyGglCHoqP3B6yhAQoHMJKUR
         qRozbde8VBX3BaDXJAAtxdlE4eVtwjLoXxvizTImf0cecvORJvjMBnICT3IP0sr4cfXZ
         V3piFUrXwqimZV3b3CTai0uUODTLfZJMNFk9WmPlO+eIumqkieFqOLqXer3d29qrvwoz
         A/4wP6l0sNDvM7++KOQBPo3qWh4WGn7Q0U/K+T3oaPBkoS+y7b0KMJU4mXEUUEs2MRaP
         SCUHd7s18j4mZjvtAehDOg2RRcVaKZLHElPgxzWMi6r/G1P+vrPrlixSazQvsnJHfUN+
         CWjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385207; x=1796990007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        b=Q4otmE6VpaqXYH78uiRHs1me7gZQsFudRbog4Cw17plnD8VeWzhotkTAaTEwjQ4e34
         Bx0nGqYCNST/i3KzCiyXReO97A+CzjX0H6Sg0Mr9PWlnHq6vtuDcQL2/2nr2tc242SzT
         48n51ydR6Wc7oBKWQx+FLBV69rBWMg7OE71tWSoX9mmVwoT/dors/1wwqG6TsUn+YT69
         hkUZa7DSlU19v2KJl0GdOoY9GG2dfZXhm4b6NGDxcv8HybNXACdXM4HK5E1NMH/wJlcC
         9AQQ6yirQbTu1ixmit5C6da1GMu+AF8CSXxz5mbH4A4OzfSddj56Kr5kwHAu1ykFfwOD
         f30Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385207; x=1796990007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        b=i261qxXqZQccGRR+w3N35mGt+quKViQb8VuaveL4E1HddwlH0vksF+GkDyKMTAHAWR
         WaeL55CE/AnahCS+Smlj/XoQD8jZ0+GQWTw/unE4kXcrAJgwLxz+QlUx1p0auE7QpnTF
         8AToB85mtnaGdv0iyaxyCj6AbyO2gXMng9Vmyi/9NOhQceRPkcaxfu11W/B9j8NdGEVE
         /Cb+oQ63tztGmIpZG8SFoc+/z+VLcqyge9P+hMRfHgxMJSh3VObjzgsFTdwc8UNqLHSS
         uxjI4VuUT+N9/V5GpL59gMtYi1ztFCG+EhR4Srvn9wIPmTvi0TPRdYRixiUgx3pilr5w
         rGBg==
X-Forwarded-Encrypted: i=1; AL+hErEVLiK0AIg2fkzU3H8psmzYbbzWJGYChmvKxUOy6XFH95/QhPrAF4uEn9vOXMC9srSeoyTH5mHnabtbbonC@vger.kernel.org
X-Gm-Message-State: APuU4Z/vmkQt2jNEEJtJ4ubLAdYt0gb8FzXtm0FnexXgZw7wmlPouzM0
	ZnVmM9/dtZwJTr65XLVAsYoYeyRfqQB19AjMYkTiFSfsl9k3GQX6BneW9zDeJgRYRL+9zqykY2e
	OAky7eOys0wJx1usN5vyewCnBeTnTzSs=
X-Gm-Gg: AZFdTZdH3AiW/T/6/l0VP6J5p2rUCG3dC0aQMRnqgBw2lvBV111F7KsSZVmZUVv3JQE
	0ZHF90BAsbgVf40laeBHBcmEjd8VmxEwjaajxrfwZgwh7DQb3cNYZLk3zei7cXxp7i2JDQrI+2J
	Lo3bJ49zvHczIE9IgD8tpqRoLMPYNDhN2Z8LIugWEzr8NCycHl/YKuU+qmqqeyWSlum40do/BpJ
	YRFCZ2vfuP/ilIOfjLED7aTAbIS9ixnFTeQ6znjw/Fyi4ACD6Ybtm21obiO/pgqWZ62FiBa3v0Y
	O8FSV0RH7P5FTaInqNIw2ZCWENP6FJmBdGX3JXzwhOGU554M3CXFZc+H2dtjxPTQoxcUFGw51H0
	4J2AwX6b6E9m1YTi5s3xde4RUzKmoraddrP8Qe5vbnWz3EBk+bTPIJl/dX7p4K6ba3vQH3A==
X-Received: by 2002:a05:6402:104f:b0:6b8:968e:a07b with SMTP id
 4fb4d7f45d1cf-6bc9c68ba90mr2409457a12.10.1796385206229; Fri, 04 Dec 2026
 03:53:26 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
In-Reply-To: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 12:53:14 +0100
X-Gm-Features: Aa3M54qyWxjuSlKnDpWFMi8aONryy_cyYPQXGNDNGTgqOx5yRnNbhZf2jKTXwp4
Message-ID: <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com>
Subject: Re: [PATCH] ovl: do not revalidate disconnected real dentries
To: imeoer@gmail.com
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:19=E2=80=AFAM Song Yan via B4 Relay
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
> lowerdir this fails persistently with -ESTALE: since 6.16 (commits
> 2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0

So it is since v7.1 (when both commits exist)

> while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
> immediately; on older kernels fuse_get_dentry() invalidates the entry
> timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
> which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
> -ESTALE without dropping the overlay dentry, subsequent accesses keep
> failing until the overlay dentry is evicted.
>
> Reproducer with a FUSE lowerdir:
>
>   mount -t overlay ovl \
>     -o lowerdir=3Dlower,upperdir=3Dupper,workdir=3Dwork,index=3Don merged

index=3Don is not needed for the repro AFAICT
decoding of origin happens regardless
(I don't think we have a way to opt-out of it)

>   echo copied >> merged/f
>   sync && echo 2 > /proc/sys/vm/drop_caches
>   stat merged/f   # ok
>   cat merged/f    # ESTALE
>
> Skip ->d_revalidate() in ovl_revalidate_real() when parent =3D=3D d.  The
> upper dentry is still revalidated as usual, and a disconnected lower
> origin (or mount root) has no parent-child name binding to revalidate.
>

Thanks for reporting this bug!

> Fixes: 5be1fa8abd7b ("Pass parent directory inode and expected name to ->=
d_revalidate()")

I think the bug predates this commit, probably:

   Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle"=
)

> Cc: stable@vger.kernel.org
> Signed-off-by: Song Yan <imeoer@gmail.com>
> ---
>  fs/overlayfs/super.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index e61aab199..51150b4e8 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -104,6 +104,15 @@ static int ovl_revalidate_real(struct dentry *d, uns=
igned int flags, bool weak)
>                         parent =3D dget_parent(d);
>                         dir =3D d_inode(parent);
>                 }
> +               /*
> +                * A disconnected lower origin dentry or mount root has n=
o
> +                * parent directory or real component name to revalidate.
> +                */
> +               if (parent =3D=3D d) {
> +                       if (!(flags & LOOKUP_RCU))
> +                               dput(parent);
> +                       return 1;
> +               }

simpler, before dget_parent()

        /* Like the VFS, do not revalidate a root or disconnected dentry */
        if (IS_ROOT(d))
            return 1;

Thanks,
Amir,
