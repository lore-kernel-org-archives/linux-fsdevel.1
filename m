Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798223980;
	b=ZBHa3tXPs7poTy3JV/FgrcVZ0F8eRZz8S67GgEXEYCZhUG308aaQNu59rQ/7ocmojuU5
	 CWkyb1HSziKgwjbMrciUVuI3jVYktRUPZiQvinvru8kNw0KUBpPethx9UHUFm9wNfkHl4
	 zQ5sEF5UwJjCkNJkeCe5GAyVpU71ZGfiFdn2DAbQdCSwbGJyUNPoQHq384+KmBkLmctdu
	 X4x6zopAtjUYWmyZr9UBo9YhOJJDKKUVOEfkEOlxRoge6+Yr+ksnOaao5C/JG/YmNgFji
	 97WKSyzJIhEIQ5eqrVNeEFS5vwmUOK4tHuNNd97+gEpOthxONH48F4QhnjTv4QSRyyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798223980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Du7oTnKTuFOb/Dppp2uVF8K+mcodZZyuPhtj6gjwAJM=;
	b=S/74Jb52quFsvpnWby4aVouK8Fjh1qwwR4fRAE1vLqAOqvkpXXxMR/AQD6PJytCXEqD3
	 VIBfO06bVFid5TdZawQQEURD8lgd+opODK+w2I4+Qat+Xm1q1TP9R8dQE9OxiJb9ben7Q
	 HDkOYCfV5at3qi2cr6KT0qZ6Zpev7G5fT1Lor8JXUcnclEIYrlcmCsdDpvopxXYj87IVg
	 By2/VuELmk48IkK5M31E4x/XYWnq3CaL7u3V6q3dx7BXZbsKM6g3/2bTqdflnRA2qFiiv
	 T20wtFrfbyh9CU0TIIC5JBI0t9iDpskqXa2ioXVKBnGj4u47a2Wym5WOxqmtkY1pNnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FZqi7rh0;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F69606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 18:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FZqi7rh0
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b9149a795dso31969217b3.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 10:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798223979; x=1798828779; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Du7oTnKTuFOb/Dppp2uVF8K+mcodZZyuPhtj6gjwAJM=;
        b=FZqi7rh0idsbKDOkBcM3JoivdWBzUZQ/zbusLAIN8URw2BvPiWoImwqrZtq07h5IBy
         ydpyxL68myKKvJ8cdof5+IWysVP7XD+rUVxYQrBP6uaC6Jm7mSGxL2TyWqgoblL/UaHB
         /nGZZmeCuy5ae2SdD3UnmOAmAOBIh5++tBY15oB3BAo5IojlTVOR1/VAQlIALIY1sYJZ
         OipYul4x89vFccFGO+YnE6py/+epDwKLFISR3pQQ3cI4L/WlQmoEHf7rU+ghiFSWpXx2
         EksNbXIs09ruuvlRoDsrMReIzJOX+7Y+SXIbtSQdaEzBBPY/m9T7XYa8xodX0ZGJK/Im
         tMnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798223979; x=1798828779;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Du7oTnKTuFOb/Dppp2uVF8K+mcodZZyuPhtj6gjwAJM=;
        b=mjoMVJ1Sla4+YWXbmz4t/Jxu+98M54W5dEDXVjLZqJSOVb0zsDLUWr4eTGB9a7E36+
         nNOgIqj4PqfiliQtin0vvnHfoAzHjI3q+Vo47SxJ3r9i87yhbXyyJwpc8N7qcT/NxLxQ
         C6/hZmvER8uwG9K7KRSJ0NbXQUJImSxdJondjSkYTbr5Pri4ikjmf9+xVbWBVU9iHVOd
         0Q/q2kqDDrl1iGaGgPdB4D5OwoK1uW9aov7XPGs4UIYxz4Yczf26dhTY4pWuygxMy5qB
         KIJ5FuJkutC+DerxcVl8lQlEo+7qLsYFZxaCTVrQSlu+9HDL9chokNtJ+iD5uyTcKvTa
         TUfQ==
X-Forwarded-Encrypted: i=1; AL+hErEo7Qq3bCyNz10WgKqJAFA67yayZqAWi7UyZNv8EoDrVu/pRCi9T9A4obu3kDV4x7sz/kWQVki05gXsXxgg@vger.kernel.org
X-Gm-Message-State: AB4q+uFUsVUTluvXy0h4Jhpyj7oq9kL1Geafs1Cj2P1dVONszskiJ9RO
	rR9PnsRZsreEdLZPIjWwg8HM7NYuHOtS+wifrTyZyts3BFoQQEKRrdaU5RpFZac0DSU=
X-Gm-Gg: AZFdTZdezy1T3UTYL+uGpBaSGcpFjUdLVZtjgnj/BLC4VGOy4YRjOFdmxChJW6hzxMX
	7YEypyIA8yh/zCSWEOiYuh+OxbnVN+DPDh0MiA5JoSrN+T/ehiFMFZ4PRBmyk0/ae5wK9nl7xEW
	sEE39DvDtn9TygDjT3WgOCWpcHL+dnWlNhu9ROWdl77/cKzuKzu+BOXa6zR4DkGZY0KJoMrW6Ol
	TxRC50MXrUkHjy8viPB9nOFPUyZxI1bSHAKiOCwfVzKb0qaWbpdxqRcDTsLPqOcfdE6j1gq3Gel
	VzKy2fBaUmDCfOCSb7aE+1p5omJrb5E+jFLzPAnS9T4zhZw5tZDY86RnxT7Fz3LaaBJYE3dC5QE
	OtnTJgfsu0DBApVLmIWdCM51j+NncCgwfWM3m6gK3haAxofPRuxpbtXr9y9SZqwfN5bddM44nTk
	bCPgVf2kPRvd/nslpwnFQ4mRmKobENys8kYwE7iVYdbFizPCU20ud7w+CQDWWegMawEQX7UR6bV
	VUgIZrcNICF8sXRnbPUsjHPlBbCEK4xoGQ63E2e1YPMFOazb4SCjJYXHrVIgSoKIKAUHSTIMDcW
	ymsF3AvuOI7Zr5+t+9n6y0z1P++QPdoOdR3NNZ/aL8ED06ncD85agXTlNl8meeGA1LaDZNv2xgu
	9dnTR9POU27SEfB7IeUCu8tq4k0f2htwXkEyHCyK8T2CJSIyshZ2xn4ji0TkAqg6qvSp6y9Up7m
	gKm7g/8Y8vMnzserf79HhQiYameT8UW7u4Z3wSdVid
X-Received: by 2002:a05:690c:8013:10b0:8b7:d258:b9a1 with SMTP id 00721157ae682-8b91913be50mr24979697b3.7.1798223979006;
        Fri, 25 Dec 2026 10:39:39 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:a981:bfe0:66f6:6ee1? ([2600:1700:6476:1430:a981:bfe0:66f6:6ee1])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b9132287c5sm57885787b3.15.2026.12.25.10.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:39:37 -0800 (PST)
Message-ID: <1bf288dbdc3a178094167e7449b213dd2277be8e.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfsplus: reject reserved CNIDs for the hidden
 directory and in lookup
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Shuai Liu <847807867@qq.com>, linux-fsdevel@vger.kernel.org
Cc: glaubitz@physik.fu-berlin.de, frank.li@vivo.com, 
	syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com, 
	linux-kernel@vger.kernel.org
Date: Fri, 25 Dec 2026 10:39:36 -0800
In-Reply-To: <tencent_C49918D14491BBAAB4040B973C5ED3036E06@qq.com>
References: <tencent_C49918D14491BBAAB4040B973C5ED3036E06@qq.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-25 at 18:15 +0800, Shuai Liu wrote:
> A crafted catalog record for the hidden directory
> ("\0\0\0\0HFS+ Private Data") can carry the CNID 6
> (HFSPLUS_ALLOC_CNID).=C2=A0 hfsplus_fill_super() passes this CNID to
> hfsplus_iget() without any check, gets the already instantiated
> allocation file inode and uses it as sbi->hidden_dir.
>=20
> hfsplus_link() then moves the linked file into this "hidden
> directory"
> by means of hfsplus_rename_cat(), and dst_dir->i_size++ grows i_size
> of the allocation file from 1024 to 1025.=C2=A0 The next writeback of the
> allocation file calls hfsplus_get_block() beyond hip->fs_blocks,
> which
> reaches hfsplus_file_extend() and hfsplus_block_allocate().=C2=A0 The sca=
n
> does read_mapping_page() on the bitmap folio that the writeback
> currently holds locked, and lock_page() deadlocks against the
> writeback thread itself.=C2=A0 The delayed sync work hangs forever and
> blocks all writeback of the device.
>=20
> Reject reserved CNIDs (below HFSPLUS_FIRSTUSER_CNID) at mount time in
> hfsplus_fill_super() and for folder and file records in
> hfsplus_lookup(), which a crafted record can also use to expose a
> special file inode to userspace.
>=20
> With these checks, the mount of the syzbot image fails with
> "hfsplus: invalid hidden directory CNID 6", there is no hang, and the
> image stays unchanged.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D0bd31fddddb14dd36714
> Signed-off-by: Shuai Liu <847807867@qq.com>
> ---
> =C2=A0fs/hfsplus/dir.c=C2=A0=C2=A0 | 8 ++++++++
> =C2=A0fs/hfsplus/super.c | 6 ++++++
> =C2=A02 files changed, 14 insertions(+)
>=20
> diff --git a/fs/hfsplus/dir.c b/fs/hfsplus/dir.c
> index 4244493e02ab..d17cede0da84 100644
> --- a/fs/hfsplus/dir.c
> +++ b/fs/hfsplus/dir.c
> @@ -104,6 +104,8 @@ static struct dentry *hfsplus_lookup(struct inode
> *dir, struct dentry *dentry,
> =C2=A0			goto fail;
> =C2=A0		}
> =C2=A0		cnid =3D be32_to_cpu(entry.folder.id);
> +		if (cnid < HFSPLUS_FIRSTUSER_CNID)
> +			goto bad_cnid;
> =C2=A0		dentry->d_fsdata =3D (void *)(unsigned long)cnid;
> =C2=A0	} else if (type =3D=3D HFSPLUS_FILE) {
> =C2=A0		if (fd.entrylength < sizeof(struct
> hfsplus_cat_file)) {
> @@ -111,6 +113,8 @@ static struct dentry *hfsplus_lookup(struct inode
> *dir, struct dentry *dentry,
> =C2=A0			goto fail;
> =C2=A0		}
> =C2=A0		cnid =3D be32_to_cpu(entry.file.id);
> +		if (cnid < HFSPLUS_FIRSTUSER_CNID)
> +			goto bad_cnid;
> =C2=A0		if (entry.file.user_info.fdType =3D=3D
> =C2=A0				cpu_to_be32(HFSP_HARDLINK_TYPE) &&
> =C2=A0				entry.file.user_info.fdCreator =3D=3D
> @@ -160,6 +164,10 @@ static struct dentry *hfsplus_lookup(struct
> inode *dir, struct dentry *dentry,
> =C2=A0		HFSPLUS_I(inode)->linkid =3D linkid;
> =C2=A0out:
> =C2=A0	return d_splice_alias(inode, dentry);
> +bad_cnid:
> +	/* reserved CNIDs belong to the root and the special files
> */
> +	pr_err("invalid CNID %u in catalog record\n", cnid);
> +	err =3D -EIO;
> =C2=A0fail:
> =C2=A0	hfs_find_exit(&fd);
> =C2=A0	return ERR_PTR(err);
> diff --git a/fs/hfsplus/super.c b/fs/hfsplus/super.c
> index 61d518559e6b..5a4a486c5b34 100644
> --- a/fs/hfsplus/super.c
> +++ b/fs/hfsplus/super.c
> @@ -834,6 +834,12 @@ static int hfsplus_fill_super(struct super_block
> *sb, struct fs_context *fc)
> =C2=A0			err =3D -EIO;
> =C2=A0			goto out_put_root;
> =C2=A0		}
> +		if (be32_to_cpu(entry.folder.id) <
> HFSPLUS_FIRSTUSER_CNID) {
> +			pr_err("invalid hidden directory CNID %u\n",
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 be32_to_cpu(entry.folder.id));
> +			err =3D -EIO;
> +			goto out_put_root;
> +		}
> =C2=A0		inode =3D hfsplus_iget(sb,
> be32_to_cpu(entry.folder.id));
> =C2=A0		if (IS_ERR(inode)) {
> =C2=A0			err =3D PTR_ERR(inode);

Looks good.

I tested v2 in a KASAN/lockdep VM on top of the HFS/HFS+ for-next tree:

- The syzbot reproducer: the mount fails with "hfsplus: invalid hidden
  directory CNID 6", no hang, no D-state tasks. The allocation file in
  the volume header still has the logical size 1024 after the mount
  attempt, and fsck.hfsplus reports the same as before.
- A fresh HFS+ volume with a file, a folder and a hard link, with the
  CNIDs of the file, of the folder and of the iNode record of the hard
  link changed to 6, 3 and 4: stat() of each of them fails with EIO
  and "hfsplus: invalid CNID N in catalog record", and the other files
  work. On the clean volume, the mount, reads, link() and fsck.hfsplus
  are OK.
- xfstests -g quick on HFS+: the same 7 failures as without the patch,
  no KASAN or lockdep reports.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
