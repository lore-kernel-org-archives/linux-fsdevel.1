Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273316;
	b=3np0cusIf6GY4wOz0ZGcec38aeCP+ec+qqroH2FN1Tjjuev+3wAXBikSj0cPKHJBkHIZ
	 buQCUbledJmI/LL2y8TT4UfnZs6QGEZZjeBmgJtIvP0hNe5c4BnWkIV/Ic7i/yq1sYhIj
	 mVtebu9d1SZn0ohuuQAwtDdB0cE7WgQ4qXlTus4mlv1T3+9DD+QSGRIwHLzSjBQajpEE8
	 Qbvy9vEExt73PGhQP5kaSf1XAz7nt5C4kCt0N4AgDgqsokpwOTQde0Z7PzlQbNafbLw5m
	 7ysA+YCnhB4BWgiQv1Uegy2fF2nkvStNrnbivxfUQ/ITAuSiOOe1ZKQty6KC3xBO4Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
	b=WkXJ2CY0+advcvXEwJYGWshJiFEqL6outDSTN1VPrkyU7DzEHakUdtNQ21Hurw9P4PBF
	 dgmipaF4JwBjoRHBEVB8Mt/J5I6iWiV8rkTe/kXhYhwkWSktU180nJpM6jFKpLI4gOvAw
	 WfEzXIbvDx29juNa2adoH/CvL9d5+0++ZoVTH/l0HUs3srnE9qEf8/eQyrn1EkUBNWXrv
	 /giWWKOu0eR6jAM4PP/mIRh6+6kpRqicOV6aClQLRAGBliun/YDn4gT5WaCd0lIJ8+ZcN
	 vBgspaP5ts5T9MBkP7wl6dnLw0YNrgYf+aiQLIu6FvI5GA2bZNLr34Ik8jcbh5WNa+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+0030ti;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08EF606A33C
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08EF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+0030ti
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55df91cf1e0so63531cf.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273315; cv=none;
        d=google.com; s=arc-20260327;
        b=MnP1MviygacrFxKOr1akS0CKD/ghFmlYCiVgg1tvKX4zzK7+LoUdk8stXGFr69+yY+
         9//770ah6ao/rd/U1YFPls1+u5OM99vTCSOeb+E3ZzVB9yi2LF4afCkA2lfDk83/2kZN
         PyqhOCSinTZ7YWWYErysT+3RvfdTCQ76JNHuW6g64DtcXZvLhcOt19YOaQZd5rBGTZCe
         2myVSybRwECI7nogiSzAXFsfjcMP1w2ZxGHzLB02rSQrN269DBkuJ2R2PbgJKKtUXu80
         7DbMpajKMIvcjLuWvzW6txN7b6nKSRlQsFhLetS141hx3kbgvaNlpI1rVSbojD0V0QmS
         hJSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        fh=NJncJfIOwKLoAEGx03aVSiHe5H7O9LKyK0FbVQn6R8E=;
        b=Z+sqreK6V0yKqET7Ey0RJLbwodTyhpfwMeQwLfWV6+yGbA3LF+50TuHHl917yr1mJD
         zaCbyK4GqtlOLKEn7b1iybLz/U6TLc/ulAw+facxzBD2KKqyGbUHA+KcdhXjp9pVTH9Y
         7BhCy1WwSwzwLCqjsBvjPhB7NW6EzWFXEDZ4ABnq2/TOqeG7hEo6h32oBZPoX4uLiplK
         BrFXmz+OHXuGFmoGHvRktWKF8wJMmPL1FtEGKwp11h9YRb+M2/V8+SgZbaQ/BwSCzgcx
         yQzL4N7VWJv5fttOu013TMZiPtCU2ZyKff/MlpX5vfz8al2Pqk88zEcejOu6mEnqaXkP
         xqNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273315; x=1797878115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=i+0030tiiicVcOa2tfwfKqL5crzcWjwAByG4/HjpYeJbijFNy82t40MnNWajGHv5tA
         nvtXJdYg6Gc3ta/q2Ru42OVYmlN9q1MWF7zn3ddK31korR1RTv1GDkxohuNaiFpKJqCd
         6eun9PaZeDz77qAWUgHdfuGpXEoCuCObwiDKRo+oP7RYTpsRKOMp1BbcNAbxyDOG7T06
         55xRJOIDzAKHIyFy1EsG7as2D3dAciq2DL0JJPZvfr77F0yYpWLA3erSigk4fI+lmc6S
         C3Ap3OeFNYFtWi+DS3SQ9i2bpLLfUOTASHGdy4i1fgVzpeSsmVgSK0oL4EEGfUcPP8WI
         GU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273315; x=1797878115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=1Gq1VmF8ZhdMZcLFIiyXsA2eMplf14CpxMLPow3s9yxJ4OT5ULclq3+MSlydms6x0U
         1Gm/DuxW35YxolV6zwnWzuO3D4EtpOF0D5hGax23Z+ZS7lJgJrB4dn2U3vFHnFZstTDj
         tu2VXTdu0BRa2rXbawHFPSgHUPauTxtJRKqXkzg6QICpeMCVYlkgRhIkQQCh6149O2JF
         uCqhVXG0vIyf+PEpuutxAboEnCxoT2oC8bprZwrb8CvsSC4RcT12tTy+SkKLyu5yVNUE
         5TjS9gt/953rxQ3dw9wln92lx2dTNMtb87DBLckHRNAC8qXPA/G8oPu6KsNVbBygm4Me
         M8pA==
X-Forwarded-Encrypted: i=1; AL+hErEzqRITFj3UkptNxYaUWwge9NXBUTtawPYm2ScV47l41kaCgq3rZc4hc+pWJpwnaNvza8kbI3LJpw9f7W6L@vger.kernel.org
X-Gm-Message-State: APuU4Z/pZJy8AU85gVul6nbuNDbgcE5aYChX9vWwCSQ+Sx/j9lWVQsqZ
	aiLRj0n1tzLP57EX5iDW5Xr7xT9NpQAek6sN8qQjKkfIpkUMiC8apk9wlh8Au9ttu7mmzWsl18Y
	1C6j+FhfFeRiO38YLsmGXrMxa9/C9NXakuX9Hjcuv
X-Gm-Gg: AZFdTZf3jzyicbKTQIII/wn8eXu/h2k2ZlIc7hc5IIaZQXbIwi4hxTzO+onnYwJQbOz
	W60QSQ7YiFRzqwwj3foWBEmR4JJ4ZV65x9D8TrKq8msFI8f/eqADrj2njvnypovzbVGos9bzVRV
	4sBCH5LCghVO2nmilcOePEp9lGQas/Gz3o25oXGSMM+khQt3BvTU6h7Tys/SibIvMdybY8zTOWw
	IlCLzXe2tMni5s+agLyi4E7e5b0S1eAewkIk1+ZC0MGS75htRPw+8M0naTx02RKhirjeBiQMWxB
	vIkWgvMRfSmHwq+3mPNNXxwm/wpZhTT+QQvfWDGkJ5u1Cfh1djGnx9qjrTrDsyXBBUPU9mxb6Xm
	hJwRvbNkcXI9BAp3Qka0EPDIwmk6CWpikUK7z3BeNvJoFdqllHdPpIABs1f5sA8ukQ+Icsfcvaf
	zyHy4G3Qa1q5r3yvtOaxVJLgMmiJPFHDs7N7xzIr8ZG7CXPpw=
X-Received: by 2002:ac8:5c94:0:b0:55e:36fd:9305 with SMTP id
 d75a77b69052e-5602f3d369emr252671cf.26.1797273314162; Mon, 14 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <20261214030448.2826328-6-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-6-souravpanda@google.com>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:35:02 -0800
X-Gm-Features: Aa3M54qyHQvuSjQBMeDvZzZDLuzjd6ZJ38l7hSxTrekGQe9c91rvkW2wCGRWEh8
Message-ID: <CANruzcS6y71eY6T9KMXNCe0yEdMzprt+bEb5PxEjoPrD6q43Rg@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:04=E2=80=AFPM Sourav Panda <souravpanda@google.co=
m> wrote:
>
> vfs_fallocate() returns -ENODEV for anything that is not a regular file
> or a block device, before it looks at f_op->fallocate.  Let character
> devices through as well, so that a driver can implement ->fallocate().
>
> No character device in the tree implements ->fallocate() today.  For
> those the only change is the error.  Instead of -ENODEV they now get
> what the checks further down return, which for an otherwise valid
> request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
> file on a filesystem without ->fallocate().
>
> The first user is device-dax, in a later patch, where punching a hole
> releases device memory.  An ioctl could do that too, but
> madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> through ->fallocate() lets an allocator release part of a device-dax
> mapping with the madvise() call it already uses for shmem.
>
> The permission and sanity checks in vfs_fallocate() are unchanged and
> still run before the driver is called.
>
> Signed-off-by: Sourav Panda <souravpanda@google.com>
> ---
>  fs/open.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..95ae2d2c1f075 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t=
 offset, loff_t len)
>         if (S_ISDIR(inode->i_mode))
>                 return -EISDIR;
>
> -       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +           !S_ISCHR(inode->i_mode))
>                 return -ENODEV;
>
>         /* Check for wraparound */
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

Got feedback from Christian Brauner <brauner@kernel.org> to revert to
the RFC implementation wherein we do

+ if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/
