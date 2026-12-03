Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321417;
	b=J5YyH5CsFK8jw1H91MBpfHcKRrAN8isamUI8AfAOmSuEIIwjWVILHHhQdT+3xlJgqBls
	 WHMA6sdXL4XUEp4F/A3fpAHkupKpVF66TJpjLL3OeBTyM94D5WKsx8oMvpKtI8EBwDf6Q
	 cRETdgmC0QS1zDy9YOHI7PZBetyIeRzlQRVeztzSYBMJVUY1qxZ7MLyj2egXVYSqlOGH2
	 UXTmzadYutioqqSxXBTQ4CTVlltovaoGcWqjp+nvGmeaF/MAuertQn2xQ9MCY/ROzjnl8
	 nar7n2rHoiIf8XyPbexf9jtBuNPTfxK/Fb1Q8GpCClyqLwW1hSrUB2P2WD7q8/u9UXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
	b=3wysnTumi9O3i5lMLCiOxoT20GQBeYkAU6wlhQ2p+7G+QPJdFwehezR3+ezhan4bd7l5
	 7gr8fwjDZxT4LTigLdO5uItLIpskKs8WXShcjWLMqlGvM4bYhIxMMaCiY2Ca0AL+ub78t
	 I/Xx6ioOGRhq428NjXyrH6KP+YiHU45hx24PM0Sh5bfeeTvhRi9TIIh+iOo767prUtjnV
	 l0kZqChQbaVNk66fNT93LRM2ZoD3wxa0ojuzGEO5UDEkY9o2p6ejnrYa9f/tDksJHk4na
	 fEqELGd8XxUuNuFI++kKQess7dgClU3oF8CcfKv+ccurC4S26H/HRxQpMQwE2aiVxEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04F2606A334
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D04F2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so50748a12.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321415; cv=none;
        d=google.com; s=arc-20260327;
        b=JE1+aX76W3ukIzzphCpSBtMkYWlz16/VVsDg/3sQ5ci44U56oIJHs0rTjTSuJpEo8+
         bK+nbsCvJXvV7OtCow65DTkhPfBs7/IFeeKdGdEORucCqlv2o6To1RCO1vb3+ioTgL94
         LpxEBt8+Si5Q1swW30E6FkTs14x1y6U1vY5eDm12lP9t5V2k3XvKqGRXP6/DJRkym4n2
         +owy8RKOp+zl4xL6hz5LEI//0XXq1m6ncFppOc22do8Rjuaz1AvK7NY6NFHnjb6FQWMn
         PJGbJqR+LtDzUMSKVp6r8dMnaekAAIj8Dalr3pN/paoznezfVtdVT5wfGso2vvA2Q6Lw
         hzfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        fh=FePrJEWX2H/fEJA/jxKz8s9GlYTCjCyfySlpZhLD+Hg=;
        b=XAOpPyijeaY936rHItI3Mc/miNk7h5bh1wBX6FIiA14P5i0NkHJWWOC6EY6b58P8jo
         wVbx5b+UsAYi0WSsq/zBW4xbHrvRWYdu3npOckXEkTy2EA3eh8npivnuLhyu3qE4PGZV
         r9d+hH/OJCX0CWWe64fRdne6l+WuaYJKltzD8KDAec+5/MYN4EESacyAOXHbF4WeKKzx
         NTDgpshVAcXTXnYM1Wx6qCvf2zs4Rdwlg71kGFqNJi2OWXco4doKhYSQwAMNvngRDT5Z
         +4oJyZaLYgLxv6Et73KY1gTi6F1qCgKbG+flA541O1EgOzBNFk2Ly+6iaYCGwj1ofQwm
         A9Pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321415; x=1796926215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=vOCpkKQkj2e9H65CMmN5shnG6hX9vXLXnkjIZGIK08wtcg64PQVYQJuoTO207tcyu5
         SmMo+F7IC1wWSqqo3UeIqJnelvPFGz/WI3Mex/YQt15THMgvvW+2lUkfKVPfyfWWqEEa
         rL4gKGoYyEdJqtlzSuj3mShPwy0HR8GL7zaW//31Gbrwkg3/ebN0jqFEpUXs0bSr1NTF
         27VAPBXDH/tdu8rxXvowqnx4eIqySUiAT+M1NVP6exIMFkn3NxsryPeyV9TVeC+VRPy6
         l6tkVe7xvdg2rQEmfum6QhdSyt7KNYW7B9nOw1GxxR2b5aWq/9QSmblkZWHe8QfA+fCG
         Fv+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321415; x=1796926215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=eSPnZz6yvE/1PNvS2IB7yzClTe37DxvLe7LiIKjmIUICyV/+Z/xzEaENmuhN90uclI
         4jD463TvB+U1x18CnWXyX4nP8VrkZ1M/ZHAcyeJ1udv0QXF25NWoT/H95PdJR45a89M3
         ersh1PGGKAtcTYCrPPDuCSM7LUBzxb7E+OU7RNgv2IycLbUKTsbpM9tGlVMW3ylaPudI
         UvZ7+Mb9zznVC8Jc9dqqrwTFZ/2Y89p1L7NGeM/Ho78K7uvU+8nbIYTVeYPCpUHa2pu4
         L6On/omcVFCnVTfEYfa1iE0j+em+wcqFh2P+TMHcSxlw25Cu+JWG8J0kGiaB5P9o+tIx
         vuCg==
X-Forwarded-Encrypted: i=1; AL+hErEe00jXAgckVXMJ5AuinmU9fstn6P2ILN2fadAUI4mZLJUyQ5sgOxpbaexNvoNILLaq3ruw6JZ9TMNRiZ3Z@vger.kernel.org
X-Gm-Message-State: APuU4Z+3k+pQ4SpCTaSaO89DrhJXAT54DhM++e0eJNruMxNZGGBQErzI
	r4J7Uucd5clCD+ULGsLCcmFKlSDBgsib04U14Fn0p6OdmpTx5SaNzAv+0Yx/5TARnvo7jqJ7/Bx
	Xth7QFwV6klWMAwPxS3UuseQ0ZXZ1xhc=
X-Gm-Gg: AZFdTZfw6WEIkB8OiCfFLM51XlL7FyV7wQINUtgGbfmfkMhgr8eQKrUeCmGyIti3WcQ
	qN14vNDuWxC7ZmIIIU5HF+VomFkypaE8aus2DM5ukDpL8gI89g8c1Xm4myQg2vELSvJ3IQ6Q0ES
	/b7+dfo8GAGRyIaWPm4uZ2YZMmCBnRkcEmKBlBbjK+453N/33GC+APPDSuyzsvSx8H7tetbuE2Y
	0GRFMKUs+04jMMwRaMxdE7GoXDuLJuQ57+dpRaPCl5QEIF9sITHMMmIvADAvklNWfENbOowwN1h
	bm3OLytOGzooOdNHWYlEXaTSdP4X5F1fNrJ8tq9FqS0W3dVw6nQXsV22FNNNG+v+9lpJvvlVMUu
	tqfA+jaZZ8B8Rv5oarp64H+ztC7k7UoQM4BFb0KCFW10Gys+Fw2AID6lu2MhzXFy1/+z+tQ==
X-Received: by 2002:a05:6402:4028:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bb079203damr23500040a12.5.1796321415012; Thu, 03 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 19:10:03 +0100
X-Gm-Features: Aa3M54ozDn8vu2sXnJS7W6n20Qa7H0eQO_K_34X8igxOncSWvpJqSEHvkF-YoRM
Message-ID: <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>
Subject: Re: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.
>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
> A few of them can be fixed with the robot-proposed simple diff at [10],
> but I haven't investigated much why it works (as I also don't really
> understand well how overlayfs works yet).

You can ask me ;)

These bugs are real. ovl_fileattr_get() reports the real layer's masks
as its own, so overlayfs gets masked set requests, but ovl_set_protattr()
treats fa->flags as the full set of flags. For example, chattr +d on an
append-only file would clear the append-only flag.

This robot fix [10] is correct: overlayfs does not support masks on set.
Please post it as an overlayfs patch in this series, before converting
ntfs of course.

Thanks,
Amir.
