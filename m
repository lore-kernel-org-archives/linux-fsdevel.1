Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052308;
	b=kSwx9aP/P/asZt0GymjP6Vn0r4S0ThwYXU9FoCbmEXnfmv8EALnrf+PVHE4VdQPBWJxf
	 vQBtSDpOWucQowVTnJ+UnG6WN345Lct1yWmjLa3UdoIxTntckelkE+wpFVMhyP7MIYjko
	 AIVIDr/Zh/EdP6w4ZV1iD8UAG2SZ41XxdK0MK1sdPxF3nE5QOhrLKe71vZny5kCdSEfKp
	 bK39Eovps+IAdib1GkKWrOdCa0grMOElitTQq9mujx1MWDuAhdogDMVw6/9rzqNK0mqCs
	 0oSe5GjZkiJ/8IGJX3hO7CADv1YYWtQmxLKyxlevKRMpOASHP6PZ5q5H7ORtlhuTSIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
	b=SLzrVhWFEHaayKKvhAkZVlJ+uHdyydLAhH8kIp2aKnLVauk4yK0GuRmArz0UV4J6mPLa
	 +mN0DwjA0WpbR05JG/ZH/1wgOpuq/FsKlMsHgltfKDdjWlgTXhwiJXV5MllbJ4HhUVtA6
	 vXAgn0luvnhc2Q6qJQx2B7YyCL6zLVRsCVAOYrewOYU8Vm+NnrPGY2oyfgsF8Du9HdQQi
	 7MzVnhFIKUHuDxDF8i9AvU/pwfCMXtBU4y92toNsbhJnbqPoDceW/+w7v47bY/8xNPYCK
	 xw7XCpQjbwFfvrNdCz5uvQNSKcJMZo0LioTTCvbNkOjIWoUmJgxRlLISdzJ+Mo/pfrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KJ1/MqUh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A25606A325
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A25606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ1/MqUh
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so13383529a12.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 07:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052306; cv=none;
        d=google.com; s=arc-20260327;
        b=N1GuktDUBJuEL72ZV2K9RInP+91pJQrqPu7pzA3tIL2e2t8VLWY7U4YWHEMldiTAMh
         KSYWQsRJcZLeoXqGtEshOgiygVc1UvEWowaysJ4Cw/3LLJUb2GOpXTfTzhV28O7vEwt1
         R9DLd42gthOLqCGaP9u6T3nZ6v1Xdzgxa7XXE/6zYBUcRvmL9sgmAaQfM2x9bzFznzqU
         iLETV62AnJLOVHkzS+VeCaTQXA7YFeIq8F41NF4b036SZ/okVjI73kiFHLuQw9t5qGFX
         UDcLXwi0dSPMi5FeCU6Brtm8dAhaVKnx/imIx7JnXBIFT3Y7R1fFUeUF29pdFEXEYb0w
         fIfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        fh=zmMnvrh5UZiDsZv4q98MjZ+hWOVCMUsdyVwpju3vkyk=;
        b=mz9BEt5lnltShQv8ElWaeOb4r72AO3JPKQb03j/C3jsR8rSZfHubd2Uds2yiQBvxKM
         QAydQItn4LH5p57QgCB7lRN4oGEaSwJwqmdyg3mxLmmxoEn/qJUjaRxGfvC3JgIbAomm
         MUCQuIuz1pIsMhvl3IE1zJf8LwJo68BNWY81MA+FgpqIgImEsMyM7WLpZe+xiNevTxS7
         +YxzXxc6E26TKiI/avE+F7w2I0oVJwxMTCHUZYSjYBuPoxSwAh+D0RA/4GCtpOrf54H/
         ugylpTBZCmqywaIjMNplAUc8qz/n8b64VYODkIvkPs4GOJYoiyWl00XoEUIOpQ17PVic
         +6Ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052306; x=1796657106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=KJ1/MqUhvkaBlzn169apsPP8k+xofonOrMt+oB2QHyjmUbSkGNhpIJNE5EjdmNXsyu
         SxKZ0uTXBG1953YcOq46UY4upAq7R+z/fsXUl/LLavbTh58m+JeTmvrJBx3nUKtYAHVs
         4/ia2XWB1ThjmhgCC+amnmgzwpixssvAt0lnG2prbUuIfBifV+DI0VmvdT8swFEFrUk2
         mW1TvZ7EirYgPQ3bO6XsvM5GtbfcOd+W4Rprh3neXR56jSvfVGfGS/GY3T/LZXxR29+8
         mnXGCPX2zU6nDZZHtwufgu7oGD6QSEKsg9Q5ek0q653IWdfB5RhqBC3E+x9D3h3fRVUS
         zO5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052306; x=1796657106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=yyIcY6jVynDnQCT9bCVqgsHRgDWW8D7hCwtndcZDTiWQEB89x3H8ZNFT7Z/xTumEYK
         NL55lUuIbKpHo8Ci+q0hbxzC5kHGoF2xmCmikYNO6H3gSm3a9hKzSXVRYSfn+z49zQaj
         Popi6o21YEnqKbBG4cZ4Ni8Le38t8s/pueySBp2zQ/80t2Kc/9gR50mSYNpsiiObk5UQ
         xt3+Sji97TeWdvPLxSUBxpH1tAxoo9YIFrWzXM70kUZR3M8q8s6EBzLUuGSAFHajd1S/
         9wlqOt8BS1GDr3uog3i7WDezN9Ek/1eA6NYK3Fp29jxkr9W2GvF6bDEf7C+UCt4vlq1X
         PpZA==
X-Forwarded-Encrypted: i=1; AL+hErEJ1CT+VpPjPKJI5fWdjVZX1SbikKc0zn4luCYay7SZMh/TKzzl2LjXj6+7LV4nyEe+cgF6grr2FqxtH/w5@vger.kernel.org
X-Gm-Message-State: APuU4Z94ziJ9MWsHc1uXgq0jd651peuZ2H/6o72qNZrsZUIIcKvnKwvT
	5LRA6jG9k6C/GhaM2W40gYhB6rbiKf9N/SultpXSysUPLXvRIubzGSiXUxPPGyGeaHf8SgIaUfM
	RAiFg3Zbb1PjFx6ixYh3CJCXJHaKV7ag=
X-Gm-Gg: AZFdTZeIGnn5d5ygRZ3qyOHkq+aWkW10cAXGLTL8MlJTM1NMlyVT81+jWBImdsHwgIg
	dz3GCg7Cs1DFeveZwVsC7FrcoVecUTNiFmckVRtgX3BOmWYkD5slZh7TBx/ZVoMhyY/DYYPtwzs
	Xx8BS6wi/ppfxKKM66+GFXPGACHvPpDUF4Sfp96TEoQtt9vIjrr6/xDmlIT30uwu/CXKi+KQD5n
	Ko4kfupRvb9IKgC8QuXrZjG9tqOv4ruV4nZqKpB7CFX2yjOCNEDb1MPYWJv9DmqOEkCjrV8UZ61
	KN7qmyqythryMx1sst3VOej+ybt66mYdjJPEK25GqAEVtiOyRLLiYj9PqMECKuKe+M+XvBG9W/d
	fVZSzrx8rP32hwEEwru35xjvLIyAy6DdTUEXtVnS8yB+WY5dAJ46bwa1gr5Yfe/oOCTbtpQDJy+
	7d
X-Received: by 2002:a05:6402:51cd:b0:6bb:db98:d956 with SMTP id
 4fb4d7f45d1cf-6bbdb98db2amr3291586a12.37.1796052305986; Mon, 30 Nov 2026
 07:25:05 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-6-koray.fra@gmail.com>
 <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb> <DN8LTF94TLFK.1NGER7L964334@gmail.com>
In-Reply-To: <DN8LTF94TLFK.1NGER7L964334@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 16:24:54 +0100
X-Gm-Features: Aa3M54pgzv4GzH0FXNAsv9j3r6DHDWg4UG9COmhzHJtvEppiwG9oVaHLAWVsEIA
Message-ID: <CAOQ4uxj4=Wocz0Kv0tYhj3f9FdPqyt5ET0aXTqkebe-eWt9DJQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Andrey Albershteyn <aalbersh@redhat.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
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

On Mon, Nov 30, 2026 at 3:10=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Mon Nov 30, 2026 at 2:33 PM CET, Andrey Albershteyn wrote:
> > On 2026-11-29 03:42:33, koraynilay wrote:
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 530 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  include/uapi/linux/fs.h                |  28 +-
> >>  4 files changed, 568 insertions(+), 10 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..9e3515dc4517
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,530 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way (instead of the older
> >> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query =
and modify inode
> >> +flags (like immutable and append-only).
> >
> > Note, there're man-pages for file_getattr()/file_setattr() merged
> > for a next release [1] and [2]. The `struct file_attr` man page is
> > already merged in 6.20 [3].
>
> Ah yes thanks, I was indeed modifying those files to add the masks.
> (But I'll probably finish those after having the actual code and doc
> finished)
>
> > I think it worth referencing these and maybe focus this doc more on
> > internals?
>
> Yes, I'll update the doc to reference these.
> Should I keep the doc with only stuff that isn't/won't be in the
> manpages or have *some* things duplicated?
>

You don't need to worry about duplication, only need to consider
who this doc you are writing is for and then use common sense to know
if this information is relevant (hint: all possible error codes are not).

It is NOT for userspace programmers, it is for the kernel and filesystem
developers. For fs developers wanting to convert an fs and for developers
wanting to add some new flag/value etc.

Thanks,
Amir.
