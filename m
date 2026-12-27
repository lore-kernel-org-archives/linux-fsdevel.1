Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.200
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798392169;
	b=hFx150IrAzesJ3FzsvgmdnKV4AbXuYFx5FfiQOBLdE9YI7E+zFvKpvScAo2q+UoJTRUS
	 oXjtgvwSaPMUsf0rAsQuOk1TX7XFlrgegRY0pZueLGSzfqBH7uXscgFltuFh8RS8FZcbL
	 TJnBSQNT1JoSH0yZFS/xUh0zFtG1w8EhGEi6vF/YnhaNvn3DujwfXQwjxu9oi3p97GmF9
	 LihARC8zYHo2aqjy9l0RqLqPYJC2TUUcVE1LdNk2s6RndozdVJ82nZyKs+Nnvhrjj8Kds
	 wgID0Ka/iX137U4nTjTyOt6Na4z63NNCfErkZFaHnnlHPlZ/ept+Pafp2XDPMqN0VtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=i1j4Ac5IQ+6+9D1k6SckIUtWosXQv0uOSFAR7sYgbko=;
	b=ba339M6APL1Vy6sL0jGE66Um317NRuX+osbyTkf40FDGLo8iaasNFwv+qI7d05T5urmt
	 lXTFu/yyVBTNrYcJqII2jKc8vGKU8VTRkZI36TPTp1/RwRgT/LsGfPiq76Y5MNeJTTnEP
	 s24+0wfhoM+DNPyubbkDUX6o9aWTQXlJcbKYqcaUsHHQEEiD52t+E/PiaYrT9UdpUuBxe
	 wcBRF3L/X5Ss/dxdNPoZYd0+nczbjbufOmiXLhardEf7JyNVJ4D+temODOvB/OzjpnYFl
	 DUMCCzg6Xi7mR4i3e4YYllNw6r1nIyQbqrlTQCQJx6Emc9bhdqwuz+xWxxipeAC7Elg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJcBCByX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.200
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1DD606A31F
	for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 17:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJcBCByX
Received: by mail-qk2-f8.google.com with SMTP id d75a77b69052e-56079bd5606so28667351cf.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 09:22:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798392168; cv=none;
        d=google.com; s=arc-20260327;
        b=Halo/Xgpk+DnFBVmnK8Iyd1NC8vUb+sLubMmcaAjj2qgZoc+W5Yq8rNr5lL1x/jO8O
         vwTULkA0Hh9iGrOQeVqsPfkMmaB8ijbuqGtRSh0IXmIAgJK1eIDhMTYA8lqY9NYdxfeh
         QX6MsQ+oPlgrH7kby4xESq1q2hF/MF/T5ai7/Zpl1NDE/spfQRrxexomeXWuQs8UeAhJ
         TGV90u7Ya36uiBv7NG7+EypPG8JDhO072ttY30F6OvyHaLlNhGsWF5zCsOtevvw5QQbF
         FghsReWGkldoJ9RGghRXIxyZeDJoPEQqF3O2aePP+BUA8Ib8hw1O0cA+FtLhB8hIzn6t
         WG0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i1j4Ac5IQ+6+9D1k6SckIUtWosXQv0uOSFAR7sYgbko=;
        fh=AAOAQjDanKOR5DI6xChItT2Cj/Z7aS9tUtEu/AXwvB8=;
        b=hu0ykI1CFY9psCZ6AUYEPHlgNCX+XIc39h90ZkL/qR5ih3IkoQ1uBAN0Z/U9oJtDpQ
         etO+M7QTXF7QAKaZCBum9pM8O9CeIPAQcEzFxU6v7WdiE1k7MTUlNSgEFRFAk6Zm8APN
         2J/aC7t9C3hu0x2nJkiB/1QeCUwFGqYXhstOSP9z9B3hxjow3qo1zIbii47oeDme+EP+
         TCOjpZdTsVnSriqzpZg+XdcRqmRkWW4xcQzymB0ganGwJpF4sIOdm+ZkP8Ix8ePfQrR7
         9Fv9cp79y5u4WXO6fR9jkDhPLGgCuEby/kHXQzW0SYTpbLeH5yZ1SBHZYYeEttNa8o/D
         HVqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798392168; x=1798996968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i1j4Ac5IQ+6+9D1k6SckIUtWosXQv0uOSFAR7sYgbko=;
        b=JJcBCByXySnDtW8fdGc6d7xqr90WuZZf1DLX9ZUKYAvxlt3n3u6vyrfvg1rmGZPhxe
         elUp8umsGvHk0utFTC4H+tvYIT4lLJcnTdBFbxbsqtbDmTw9+umXEQMpXoK40ahla0Tg
         HqTL61TtYP893A0DYOndnqn/AmjrDB+FTfupVIhG2gX6JiWrT8kBOPQbj28hLTYU/i7e
         dEU/73NYIZ9kqKcXgBv3XYxO5z1nd1xTMO7bxWIdZNxSa/ib/IKD7RdqJ4+2JZOXkWLL
         8HV2eWQJDJ8K4cmcJeJv+St7SzlqcvHsvoQJ7eR8Wkk+G/zqq6wHcdPc5rfh3TJFdHz7
         cOPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798392168; x=1798996968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1j4Ac5IQ+6+9D1k6SckIUtWosXQv0uOSFAR7sYgbko=;
        b=prPKdp+KGHHn9B6dlNTf1iRzk79XWQRkjkVVW6aoDoni68YvZ3IpHj395CosUqLjAH
         GygKTwwWwtQ9d0heB0rLClcRFwSWEwehmvPSMg3Jp6CcF7SA8GdVDye/4ugFWv5GrrP7
         qWPSnOXw1XDB6eEzZcTXVNklGAU7T7vZvMa+8edgGdfyMo3uov/2CY/BpGbzxu4WEmTk
         d70ZR1rhzfEHMGu0hq+JOhUrIoWmlAOSdOun3bRLdYooVdW9s1OWee5xDx+2wVYUF56B
         JYz2HKujnF3kwt42LnTpF813gl4N8Yn9wKNxGAR3e/ZA0Wtkmfdpg37HBuEerQ9NZ+T7
         Ddhw==
X-Gm-Message-State: AB4q+uHdusmaWcaR9ObXEQQpdYTtc5J2gS2x0khmpjG/s2rbyQV2Y1ar
	9CvXatMHGZ0hkUEL5JVHg69jIl64iLgBqw8V+rh+ZokER595KrcRoc+F7PtGkFrswleSPYvcRiB
	U9C5omwT6ut0WvY6v3GPRddpRAoAs3wlyem0rpSGj9RI=
X-Gm-Gg: AZFdTZfc0zmHQ/KMcF5oVUUS51M9zOFWDxi2eiH3ys6Hu654wIBISlgwNMPA/DJ2cUN
	e3vLBezoNuip7dOCi2AYRaeBTxdnx5cxXwP4f0pgFmJYD2YK/YsJnEt9sxf0QdEWe3Gfk0ZAGHC
	wyxGpIT+0H8EvmYfs3soVtgWsqjfv/5n+NB4pE4qRU9u07qzRTjoEgNfr0aYYw86UheA6WDTCkr
	C5MqPcSh99IJOLp7VifIsThzvLmsYz1tX5PeP2xkS2TCL9HU0oxCnCC5RIZKbTO6LtWsikNq4fd
	AY7dbZJMjlJli8T9Oq3e5rmLWif+Nn47pKa3fxmADt1KZ0OdSr+fy53B8RTKeoJWv9rWa+vX+Na
	VzEhq/ZlW3AyCLGs8Q7/f3gSxvVPuMhHJoLcOA/YNtY4KysxoAww/xYpKI++AgbJFcJt92GMYfS
	jjHXrFoitlf0HDetg=
X-Received: by 2002:a05:622a:454:b0:55f:b356:3c6e with SMTP id
 d75a77b69052e-5608f4c3f75mr280999201cf.36.1798392168320; Sun, 27 Dec 2026
 09:22:48 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOwZfAaHNrcQMY-0H3JA_+=bv7tPVewxX6vuemdqZN9s1ydadg@mail.gmail.com>
 <87bj676koo.fsf@mail.parknet.co.jp>
In-Reply-To: <87bj676koo.fsf@mail.parknet.co.jp>
From: Lintao Zhang <zaptlang@gmail.com>
Date: Mon, 28 Dec 2026 01:22:36 +0800
X-Gm-Features: Aa3M54p5ynS57V4R_enOa_napxps1jzsCdlTmsUdi_Vjrbv4ctwzvTvRWW8MAHw
Message-ID: <CAOwZfAZkhj+4kFHxOaEmU6suwBNVchGGv-L+5XqGwCxLY5_Zhw@mail.gmail.com>
Subject: Re: [FAT] fat_get_cluster returns an unvalidated final cluster link;
 file I/O hits metadata
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

Thank you for the quick patch. I tested it, and it fixes the problem.

I applied it to 7.4 and compared the patched and the unpatched kernel in QE=
MU
on FAT12, FAT16 and FAT32 images, with files whose last link is 1, max_clus=
ter,
or max_cluster + 7:

  - Unpatched: writing to the cluster behind a last link of 1 succeeds, wit=
h no
    message, and changes a sector in front of the data area (the root direc=
tory
    on FAT12/16, the last sector of the second FAT on FAT32).
  - Patched: read and write return -EIO, "fat_get_cluster: invalid cluster
    entry" is logged, and that sector is not changed.
  - Healthy files behave the same on both kernels: reading, writing and
    appending to a fragmented file, copying and removing a larger one, and
    reading a file in the last valid cluster.

Thanks.

Reported-by: Zapt Lang <zaptlang@gmail.com>
Tested-by: Zapt Lang <zaptlang@gmail.com>


On Sun, Dec 27, 2026 at 7:13=E2=80=AFPM OGAWA Hirofumi
<hirofumi@mail.parknet.co.jp> wrote:
>
> Zapt Admin <zaptlang@gmail.com> writes:
>
> > Apologize for sending several emails. This one is the correct one: prop=
er cc and html tag removed.
> >
> > Hello,
> > While auditing the code, I found taht on the FAT filesystem, fat_get_cl=
uster() validates the
> > start cluster and each *intermediate* FAT value (FREE/EOF), but returns=
 the value of the *final* hop
> > without a range check. A file whose cluster chain ends in an out-of-ran=
ge value
> > (e.g. 1, a reserved cluster) therefore maps to a block inside the volum=
e metadata,
> > and ordinary read/write of the file reads or overwrites metadata sector=
s, silently.
> >
> > fat_clus_to_blknr(sbi, 1) =3D data_start - sec_per_clus, which lands in=
 the
> > root-directory region. fat_get_mapped_cluster() turns the unchecked fin=
al link into
> > that block at fs/fat/cache.c:319 (*bmap =3D fat_clus_to_blknr(sbi, clus=
ter) + offset).
> > The same value in a non-final link is refused as an invalid FAT access,=
 so the
> > check is simply missing for the last hop.
>
> Thanks for script to reproduce. This doesn't the cause of crash or
> similar though, check is simple.
>
> Well, anyway, can you try this patch?
>
> Thanks.
>
>
> From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
> Subject: Add a simple checker to fat_get_cluster for the currupted image
> Date: Sun, 27 Dec 2026 19:45:37 +0900
>
> Current code didn't check all clusters in the chain. So this changes a
> simple checker to check.
>
> Signed-off-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
> ---
>  fs/fat/cache.c  |    8 +++++++-
>  fs/fat/fat.h    |    1 +
>  fs/fat/fatent.c |   21 ++++++++++++++-------
>  3 files changed, 22 insertions(+), 8 deletions(-)
>
> diff --git a/fs/fat/cache.c b/fs/fat/cache.c
> index 1b87354..f42e522 100644
> --- a/fs/fat/cache.c    2026-12-27 19:24:42.934384365 +0900
> +++ b/fs/fat/cache.c    2026-12-27 19:25:53.800122234 +0900
> @@ -258,7 +258,7 @@ int fat_get_cluster(struct inode *inode,
>                         goto out;
>                 }
>
> -               nr =3D fat_ent_read(inode, &fatent, *dclus);
> +               nr =3D __fat_ent_read(inode, &fatent, *dclus);
>                 if (nr < 0)
>                         goto out;
>                 else if (nr =3D=3D FAT_ENT_FREE) {
> @@ -270,6 +270,12 @@ int fat_get_cluster(struct inode *inode,
>                 } else if (nr =3D=3D FAT_ENT_EOF) {
>                         fat_cache_add(inode, &cid);
>                         goto out;
> +               } else if (!fat_valid_entry(sbi, nr)) {
> +                       fat_fs_error_ratelimit(sb,
> +                               "%s: invalid cluster entry (i_pos %lld, e=
ntry %08x)",
> +                               __func__, MSDOS_I(inode)->i_pos, nr);
> +                       nr =3D -EIO;
> +                       goto out;
>                 }
>                 (*fclus)++;
>                 *dclus =3D nr;
> diff --git a/fs/fat/fat.h b/fs/fat/fat.h
> index cc706d8..3bebef1 100644
> --- a/fs/fat/fat.h      2026-12-27 19:24:42.934384365 +0900
> +++ b/fs/fat/fat.h      2026-12-27 19:25:53.800195061 +0900
> @@ -390,6 +390,7 @@ static inline bool fat_valid_entry(struc
>  }
>
>  extern void fat_ent_access_init(struct super_block *sb);
> +int __fat_ent_read(struct inode *inode, struct fat_entry *fatent, int en=
try);
>  extern int fat_ent_read(struct inode *inode, struct fat_entry *fatent,
>                         int entry);
>  extern int fat_ent_write(struct inode *inode, struct fat_entry *fatent,
> diff --git a/fs/fat/fatent.c b/fs/fat/fatent.c
> index acb77bc..061f001 100644
> --- a/fs/fat/fatent.c   2026-12-27 19:24:42.934384365 +0900
> +++ b/fs/fat/fatent.c   2026-12-27 19:26:59.715483906 +0900
> @@ -350,7 +350,7 @@ static inline int fat_ent_update_ptr(str
>         return 1;
>  }
>
> -int fat_ent_read(struct inode *inode, struct fat_entry *fatent, int entr=
y)
> +int __fat_ent_read(struct inode *inode, struct fat_entry *fatent, int en=
try)
>  {
>         struct super_block *sb =3D inode->i_sb;
>         struct msdos_sb_info *sbi =3D MSDOS_SB(inode->i_sb);
> @@ -358,12 +358,6 @@ int fat_ent_read(struct inode *inode, st
>         int err, offset;
>         sector_t blocknr;
>
> -       if (!fat_valid_entry(sbi, entry)) {
> -               fatent_brelse(fatent);
> -               fat_fs_error_ratelimit(sb, "invalid access to FAT (entry =
0x%08x)", entry);
> -               return -EIO;
> -       }
> -
>         fatent_set_entry(fatent, entry);
>         ops->ent_blocknr(sb, entry, &offset, &blocknr);
>
> @@ -376,6 +370,19 @@ int fat_ent_read(struct inode *inode, st
>         return ops->ent_get(fatent);
>  }
>
> +int fat_ent_read(struct inode *inode, struct fat_entry *fatent, int entr=
y)
> +{
> +       struct super_block *sb =3D inode->i_sb;
> +
> +       if (!fat_valid_entry(MSDOS_SB(sb), entry)) {
> +               fatent_brelse(fatent);
> +               fat_fs_error_ratelimit(sb, "invalid access to FAT (entry =
0x%08x)", entry);
> +               return -EIO;
> +       }
> +
> +       return __fat_ent_read(inode, fatent, entry);
> +}
> +
>  /* FIXME: We can write the blocks as a bigger chunk. */
>  static int fat_mirror_bhs(struct super_block *sb, struct buffer_head **b=
hs,
>                           int nr_bhs)
> _
> --
> OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
>
