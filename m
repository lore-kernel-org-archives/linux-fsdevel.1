Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062122;
	b=ezKJSlmXOB3CgJ83PiGIHSQetX1OYXoSSrHD/jkb8lNfgIU5AonFOFG/Y0/kgCSvsHzf
	 WbmJsgLm+1A/Kp/OQDCGoRRQJDrNMWJ1mLpGZwUIkU3qvAZqH/nMCmanr58PcZ2hCwlRJ
	 EuvnDRKciNaeD485MNTlPHVKRB6p5MTM9CAyRkfU2edtPz7XXPifu+K7WN9gw9Pr3J9o4
	 xZwaxTTDNKWETJMLTXYmcxHWtU3R7/tSu/BEDZs4/rE18z7xAJQrSH+tSEz+Et3cH6zt0
	 maSat8+V5CROMPoxDNmP16KIlQ+DWkkWVWm9FfdX8x+lawEXJjZmVK8OnCmhGVX013g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
	b=mwkAQtS3Hn72mdKQIbyleCJHZ3MLWavz8JHRlag1E0xgu6AqNfXOxq0cA5NQT5WRSv2m
	 BucBp6WWqg1TdzTZLd2P+NTjjBQC4bsXjycx/LOEwS+jo7BzfUbRcSMmH/9c29U0v7f4J
	 q1661IvPjmjezVmDHQ6g4/mCbwy3ANcn2c20PJWHRR0Ec5Q+URu3Up+80eMpo4mcW1hTO
	 xpDgAaEAEBrdSxDadObneDWfHFnizgNHsAEnNFtHbrkSY9YlUcQ2Ie3iqvWkciP+lWM1J
	 f8vL7xMklVjimskvwUSu14Lffv9KiLEXsWzoPZMJxfjkjpS/ePrY89D8f1WJv6mlRKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYtm3YH4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF67606A31C
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 18:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFF67606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYtm3YH4
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55be673e029so2431601cf.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 10:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062121; cv=none;
        d=google.com; s=arc-20260327;
        b=Q4I8s0uHAfAsqu0kGdOgwd+VojK/a0tZoaU2C1DM8CPdwiMA9q7QV7r1r6RYd3Emzx
         BpCJDaODODt1f6QriylxhxLfz/hOq+HtU00sP1elY2iRN3JdkpClzaYaXABWCWGY7vwY
         P9gFs6IQ0HHVlaurEdlvze3xRcDoalIZHw5aAqSeOoJDNn2ebQSfcjTcPV2IUI2tKB5R
         4RBaBgPwgBlbVBYGzrPBXmXcObrJi5UXfkGdGnrODlIXVI7vfQoY/kYgeJ1BVHWZviye
         X2nVNsjgrNyC2oYgQJlZ7E6kCDuND/NG2JvK+Jr5xR+QEu8kQhjUg5gqHaJXE9TuVx2u
         si8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        fh=NOENfCL+z8Gr1q6NLCkO3wKZOatUpAOVEL5PJ4xUXzw=;
        b=azJdcjhTr4BWyTcfZMCO7HBzfMjIEOEcjgnDSnfhzuM2t95/ZNZpxgmaV36CZvV57R
         h9YWaikaj3T8wzITvS6ahJ5LiYHhHxQjO1gspUcENY6vYzgVuuRqG6gfOFjt4qGmWbDT
         FJvREXoe6P+b4cbHfE/mum1kabWQAghr7b6gLdFRC0dx4sd9fBNWYb4vC3H/0q2wets7
         RlLE4BydVzKTsK+zvqaw1hHBJmDLuu/JIPU39GyeZ/VEJPsqQsP57qPDIusl+5rrXncG
         dF6h4gcB/E+bWH0H+Pwqmm2OmuYkKsYF0PJWJi4amxkhbIvVS6otK6H+vcJFFJJwKLi2
         Npsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796062121; x=1796666921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=HYtm3YH4HyAYK9qFUZJ+C6+JlCEFYoSVZPnRNp4vQzvGIumXiGZEGkKZx5lwKbcCgl
         5YLktcWmzAEibDSGReCi9MUyQ5coNMgRWGYPRMWhQ3UievCFu6a7/arc3qpYe5bgrWZb
         ZUC1of6DOTALX3ivVmxxxEOPhgaO7JmwCFrX0Dz0rJiUFuhUcyySz1W7Mxxb+FzhEhH/
         a5poJh1tfGXdetlpl8VcD5PXOe/cypnoXi8u/SZ92+/KD50pv8+Nc/GHNj0x1lgiDpVK
         FN/KSUFabxLM+nVE/OwrFjzMH8dinam0MH1tZnL3t1QtnbyDsvpn5fpBCN5bmZXkNY3Y
         ELiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062121; x=1796666921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=rFHlGgso3GyaIdc6DPWBFLI4NTjs39ia3DnTXmASnQ5tblVdgVYA0itnk3Jm+DflV+
         TYi58IcfArUHw+cz+ciUKMwxFKC/71w4VZqnU/XWpjz8mVs80c2Eg/jcgGSLq92J5gzo
         u871ufI7w1wpS0Ywu8aohX2bkfqYiZm6pK62v6dBEBO2wH1pg2mrCQtageOgrCYvv8W1
         6rDIOYCBlELrBXfVhEaJKo8RAWDKyauoSm47q+zcr62rDIDNX69DOi7riypV8rxMhLRR
         KmS8FrcAtHkYHw2mQ7klEzPyDVyrDDr54WJlRkNbRjXpDxewRSY8b8iOvfqm+doF1IZ7
         E7BQ==
X-Forwarded-Encrypted: i=1; AL+hErGAqFHhm7tg1+OQHwYKBljEQo9Uv71P6CMMiAqQHUaRyvwuo4II+w6FxEpIhMc3NO+9TSnWuhfR3Gun7l+5@vger.kernel.org
X-Gm-Message-State: APuU4Z97msrZ3KGunAXEL+dC/aKIct9nf/7zjlV9I7KRWYsxrbqzNFWS
	UsR0LrjRrwOLsq2SBnHEkbKA9cvzoMtwuAFeAZFz7y9lMfMRH2P9bMMp1NoPigegI3W43jx1wqB
	aDKt8cA9mWti37waXBFCxJr4urq7ZGUG9rVI4T7gM
X-Gm-Gg: AZFdTZdvqYOwpuiQfSl03vbKug4y8GCZ3upJrIkyO9nUDFriAKPhyG9rFDHGaaJaS5f
	cSo25/wn7yB03OWytQ05o0/OJj0Uj7wsk+2BMr2pbdxVChycUCCO8yKFVpyo8sU33QLwYxrAsD/
	L7Cy2yxrBEZyuIXNtXiiON4XIwhbjCPcNOyLXj9ltw+osHZsKqqNRutMUv9nlRIY7OLWCyKNmAN
	YrwvwKwQZdRrY+PbF5fHpVhpXqenOoRWFqQDrIlrvWiM35fWnnNryKWZNIVxELdVLkxP4XvvDhQ
	Ex+D1jqI1gMZufS5024x5m9FRQRQClVy9gziEJahlgx2r/fiw0lbaCg6JMKL+VNH+PywIiZO9zV
	02tGBU9SnSNEM8dv8SSIlhtFZ3VTG3Z8ncTMBFDattEOKMucxGpJ0Fjj7/1V6IRyJFCKrQE7mr0
	DZ5IbAyFgkAIXXU3aPXAwKVlNe1A==
X-Received: by 2002:a05:622a:1b94:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-55d89075962mr145463541cf.14.1796062119844; Mon, 30 Nov 2026
 10:08:39 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
In-Reply-To: <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 30 Nov 2026 10:08:28 -0800
X-Gm-Features: Aa3M54rOjEDqUXZo4Ytyw0SRN3fTUyxnJOc-6E01gf3JAZXQ7EIf1tg5rnEUnBQ
Message-ID: <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Jan Kara <jack@suse.cz>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:55=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> On Mon 30-11-26 01:23:52, Sourav Panda wrote:
> > vfs_fallocate() returns -ENODEV for anything that is not a regular file
> > or a block device, before it looks at f_op->fallocate.  Let a character
> > device through when its driver implements ->fallocate().  All other
> > character devices keep returning -ENODEV, and since no character device
> > in the tree implements ->fallocate() today, nothing changes for existin=
g
> > drivers.
> >
> > The first user is device-dax, in a later patch, where punching a hole
> > releases device memory.  An ioctl could do that too, but
> > madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> > FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> > through ->fallocate() lets an allocator release part of a device-dax
> > mapping with the madvise() call it already uses for shmem.
> >
> > The permission and sanity checks in vfs_fallocate() are unchanged and
> > still run before the driver is called.
> >
> > Signed-off-by: Sourav Panda <souravpanda@google.com>
> > ---
> >  fs/open.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..0f31caf9e7597 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, lof=
f_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     /*
> > +      * Character devices that implement ->fallocate() (device-dax use=
s it
> > +      * for discard, see drivers/dax/device.c) are allowed through; al=
l other
> > +      * character devices keep -ENODEV.
> > +      */
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))
>
> I think you can just add S_ISCHR() check here. If ->fallocate isn't set,
> we'll return EOPNOTSUPP a few conditions below. Yes, the error would chan=
ge
> from ENODEV to EOPNOTSUPP but I don't think that really matters and if
> we're going to support fallocate() for char devices, then better keep it
> consistent with e.g. block devices.
>
>                                                                 Honza


Agreed, that is simpler!

I was trying to keep the errno unchanged for existing character
devices, but being consistent with block devices makes more sense.

I'll switch to a plain S_ISCHR() check.

Thanks for the review!
Sourav

>
> --
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
