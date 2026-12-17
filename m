Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541904;
	b=2P5eBL9Gf2FiBcqqWKNBG1bfLAdxlw8sSG9vKJmNRxEw919yzlh1lF/l6TNAn1ZI0Syp
	 pQu4nwhLD09gCSANS/KE+D/s3xiv6/rGmovLiSZZu9xGDyycTv3cnWC0Zm68eDl+gWl4O
	 RymgbS0JhZwNIvH5MGg4k6mi1+P55kYdz89PHkDB0dQoo7Erg0WLdvZTHgcimJR1J9ESM
	 sbigqD+a5iGhv7FfvC/XugHTneMFayqb2pE+cP5LMSiDAsIz6k1te6da8kyBsKRNDfhn5
	 mPOqzp1iu+vjGShP9Dj5apXIL8lyO6LCORmEPYLZhr41GyxyJbL9qQdZthYeM2EGTJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
	b=bYVWw7iYOJl/M1KRf5II+LoDjN52xk/9G0Pyerfn8ZhI+JIqAXfGu33ikyesz9HJKU9y
	 m6PqGe25ArBoASTX5/70qItMxRFbaHlm2beUcWfZa+ciFb2BLi6+9pFniYTw2kc1qAG7L
	 IHg169dO7dmP9+zkYIsHpjRjyiBgd+s9vNYnTquczN4SDWDPUkDZJ4DR3ivvOYeTLy6sb
	 Md/meURecyMLJMNFxpFQgino/RZYWi3d9OFS75sndLHBmh+ufkov/9yhfs0zhsSaWo8A3
	 iu8rctcZI6tpn8KB5D7xocjHMNZrz1PlJ38o7wdd00eMJs1L+1xWp/dA8bz2urlFIWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn97U5di;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CDC606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 21:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn97U5di
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso1590779a12.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 13:11:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541902; cv=none;
        d=google.com; s=arc-20260327;
        b=HVUYnzvtMTXPfu8ZV4pEpUCAWmvpA+Iz5EyDxUrWUuVoVouOtT6LU1ooo/XDQ9Uk2W
         /vOXx7Lm6PXt6nHtw97327pSRfvQq/kmw8Kf6MdBHphSvUtvPGfIfRQf2UhA08Y4gfKr
         5cjwqxRiYcKWgBlF09MfAbcjiRgbIsEKSwiNlFCWeim6fpYO7Wdk3KyKgutn9huJGvOH
         GP94VHNkfDyWN/CupAPL++gubPrDb52dO+O1s1z0bN6yRqyH434zrYg34/vdFd8YBKFz
         WUquYgxOVVwLiKoIE9/MBdXCwOKQjyS7+ajmcHZPYYp/Fx7x4UhLMJC60GDzi3oGfLsZ
         QGCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
        fh=QL4Gug+/ajDn6HPgTus2HlIBSkOsFLjHvS4LyCCHdjc=;
        b=NJcx82+a8nIJBQkMhBRy0X7rUm2SX8ebUf1eGwdX0rWsgQkAMk3TNckpLJ2wXUk9IJ
         9OYdfTEWQOMchkN1/VD6FYXUVryO2VHQW5A2UZBi+IfO6llWtPtvzysZB7zUwnUIjWcS
         UCsMOsI96Quj4UOJtVWtVOpHEqMxYc//hqqjVtL3YAycJzJsNLYIJVt9DsOURzObL07m
         VXQ0dnZ/YRLSd/Ev8WROXl+R3YUb5wd85GIpwqX8XugLQbpYEJqpmku7iQwNW9hWDhRe
         Hk+kVvsb2yl8/5IRLQCqc/76Ju6yjU7RuVZ4UlKMKXagdL/p/r/SXb7J6L2W7UJRQYMR
         D5cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541902; x=1798146702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
        b=pn97U5dieSP6SyvgpIiPsRYBHbvW16oLo4IPhnIVic19aWh9JpZ9HO2z2wpHpI4T5g
         TnpD/gaI1+QUiLXAG1hOI8u1mZpnEFwA0ZKITnsiaK8ECp3I+oqDNrlkogCrsmxCO8gw
         O/d394rVdw3obpwCH3V7TfvObNYQ2xutchm5BQSegHuavFq3IL6IvlROarzVuK7SGQLF
         c6BIwEGp9CbuMKJE6sdPrhmcPTlOlJLyaDvsoJ6Ft3RUws4EwpjIA63Oi4SpEfW9NM/7
         sm+DzsptDJmK2HnHGhUxWiaKcWrN8DgQi4jLXg3BKpCDhsQiVy8SeXcSdUbl0odhGhMR
         B5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541902; x=1798146702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
        b=HVteHmLk0NOW+1t7YbrBrYrHpf9uqvPIEizXW3L10NMBHKiEG+c3hfpBBf9DybRZJv
         LwJ+bDyGM5aV+r+TJy30tv1CbXR8kTPdyPJlMAaGqb+14tk02jqLVrrQ8blVeb4U2nOy
         RBYqqs6AOCxugzvUT/XXgZtGgExej3KEwVF1PkgezqGVnhdDc1AlOSJG5urQzHgiNgtp
         GgIVxTx5nmFClkOtbHGWSHMlwy0cSdeS8CgMrhj41Wi+oz0Hda66B5X9yDN/ucDJ3QB0
         hvKCAI9+35BsL8H9Znk8mIpxgW9/ytczP8cBrZKqspaTJgh67K3rNeciSVSoAmpy3MGA
         wKzg==
X-Forwarded-Encrypted: i=1; AL+hErF1M9J6eNsqc3ep2DXUdl2LhZBUmaf7hi8p7KCC5fb4cOhOngDWB4ggm3ZeitwvKkzWy5XbLPRiMpy2om3B@vger.kernel.org
X-Gm-Message-State: AB4q+uGayjP28+k9x4gdPp4rT6G+lcy0xsxgIiC4S2JhnojaSqrk9KTr
	ZmSKLxx5IAmOdQsCtIq22pFruRmQqaxtGgHhnOl7C9V05gKF49f+xIdm91+6eLyayGt8NlcjPEl
	8Q+EJllGt2Bmjbh2VIT1DnSJwfNOcKnQ=
X-Gm-Gg: AZFdTZdQH1cp2jQDB9EZkF0fjFMyXiOOy8ejvcRkAqd4QIYPmIt++4wALiBqnIpRWZh
	hRleQvnOIF9i1bxQOgvEVYldFwlzwwtPvaJA1f1j65RbNsbOv+kS7RfJlM19FK/b4I36F2Cwsax
	XgEQ4+BbgGawN1iSN6ARFneLfxYYnKAzlSHPIkXLRpQa70KrIiGOJs3I3lgJb+xBedtzHJWeSeE
	N2yf4rXN8mfD2D4+DVoEej6NPf7pdnVMWRt+VYkF7yuct2MmilLt67Q49aERGm0EkTdkscV8osT
	UlYT4qsiPe3f/86d+XGuCOZSGYL4xvv0vCMMd93MxwRSgYnii5gQ9K1VUAptJzs2YqtT8HzMuXk
	TszSkAMrzn8JvKIkJsjTxMtNUIcni/EyqtJalWkNy2BoeAM9J7jSnOrvHeSfkB1K7WI9y8osElb
	tAu3NXn732vMmlkGw=
X-Received: by 2002:a05:6402:c51f:20b0:6c7:721b:9d72 with SMTP id
 4fb4d7f45d1cf-6cb349b838amr1477549a12.19.1797541901485; Thu, 17 Dec 2026
 13:11:41 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io> <20261211-b4-ovl-containerized-sync-v8-6-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-6-38df60ef4bec@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 17 Dec 2026 22:11:28 +0100
X-Gm-Features: Aa3M54owFACQq7OEZMQnXVzNWhTcKqoE5oh5t1H0WOc2vZ53Y74-a-dTqx-uT08
Message-ID: <CAOQ4uxjOsu1PbvQO=Xn9fLNa8P0cJWjckxg6mV1i_DHio0hR7Q@mail.gmail.com>
Subject: Re: [PATCH v8 6/9] ovl: keep i_nlink above zero while the file has a name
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
> An overlay inode can have a link count of zero while its upper inode stil=
l
> has a name.  Two ways were reproduced:

How was #1 reproduced? changes to upper fs while overlayfs is mounted?
In that case please see my suggestion about ovl_warn_tampered()

>
>  1. i_nlink is lower than that of the upper inode, and an unlink finds no
>     other hashed alias, so ovl_drop_nlink() lets it reach zero.
>  2. A fuse lower reports a link count of zero, and copy up keeps that.
>
> So far such an inode is evicted with its last dentry, but a modified inod=
e
> is about to stay in memory until a sync.  Until then a read-only remount
> would fail with EBUSY, and link() with ENOENT.
>
> In the first case a watch gets IN_DELETE_SELF too early.  With the count
> kept at one, it may not get that event at all.
>
> Fix by keeping the last link while a non-indexed upper inode has one, and
> by setting a link count of zero to one at copy up.
>
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  fs/overlayfs/dir.c  | 9 +++++++--
>  fs/overlayfs/util.c | 4 ++++
>  2 files changed, 11 insertions(+), 2 deletions(-)
>
> diff --git a/fs/overlayfs/dir.c b/fs/overlayfs/dir.c
> index 8fec18dc5fc75..f1c23dda2f06d 100644
> --- a/fs/overlayfs/dir.c
> +++ b/fs/overlayfs/dir.c
> @@ -926,7 +926,9 @@ static bool ovl_pure_upper(struct dentry *dentry)
>  static void ovl_drop_nlink(struct dentry *dentry)
>  {
>         struct inode *inode =3D d_inode(dentry);
> +       struct inode *upper =3D ovl_inode_upper(inode);
>         struct dentry *alias;
> +       bool linked;
>
>         /* Try to find another, hashed alias */
>         spin_lock(&inode->i_lock);
> @@ -939,9 +941,12 @@ static void ovl_drop_nlink(struct dentry *dentry)
>         /*
>          * Changes to underlying layers may cause i_nlink to lose sync wi=
th
>          * reality.  In this case prevent the link count from going to ze=
ro
> -        * prematurely.
> +        * prematurely.  The remaining name may not be cached, so ask the=
 upper
> +        * inode as well, unless one of its links is the index.
>          */
> -       if (inode->i_nlink > !!alias)
> +       linked =3D alias ||
> +                (upper && upper->i_nlink && !ovl_test_flag(OVL_INDEX, in=
ode));
> +       if (inode->i_nlink > linked)
>                 drop_nlink(inode);
>  }
>
> diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
> index da704878293c6..735707768a65a 100644
> --- a/fs/overlayfs/util.c
> +++ b/fs/overlayfs/util.c
> @@ -595,6 +595,10 @@ void ovl_inode_update(struct inode *inode, struct de=
ntry *upperdentry)
>
>         WARN_ON(OVL_I(inode)->__upperdentry);
>
> +       /* A fuse lower can report no links, but the upper inode has one =
*/
> +       if (!inode->i_nlink)
> +               set_nlink(inode, 1);
> +

Not very happy about dealing gracefully with bas fs which
vfs treats with WARN_ON(inode->i_nlink =3D=3D 0).

I would feel much better if we could say this is out of scope, but in any
case, fixing this in ovl_inode_update() covers only an inode that is
already cached when it is copied up.  A fresh lookup still gets the zero fr=
om
the lower in ovl_get_inode(), and ovl_get_nlink() does not treat 0 like 1,
so it looks for an nlink xattr that a non-indexed file does not have and
warns on every lookup.

so if you feel that this must be fixed, how about:
use max(realinode->i_nlink, 1) for a non-dir in ovl_get_inode(),
and goto fail in ovl_get_nlink() for nlink <=3D 1?

Thanks,
Amir.
