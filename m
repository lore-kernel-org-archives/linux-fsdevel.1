Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297918;
	b=YXEjWQMjpX1oWeoatD0ugVvt1Q9WVtLs1F8moE23Q0roT6KaStTjoN6LkrqHsqiOJF8K
	 0DwAQpOs7y0uhp9FvyGEDJH/X9RuYrYEkzXKIObV0Evd4ENt4MQM8sRjslTkG4X6jxr6o
	 rOyxAKCbACyVd2qRmjzCtiHWWKzRVHPyuTgeTmdCnYU/NbhVSN1GwDhANNij/8HY0tlWV
	 ojSN4r94UyJ/vYdk8Nq2bn69BDLkZlWzD2OA5VKkN4JfLPi3+oW0W5R8G02S0Ee04S3/m
	 WFZbGDY+72lR12guogEs3BarskWU3pqiTLNF4p/lLHG6VT0A5UZNeVRLSEymzPwAz8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ap+Q3iJBELAp4aQQFi4l+rOfdGEKnr8jKiWyzTz1kaU=;
	b=bOKYLZzlfB34Y8d6JHU6bVl1MrkqtyE7EQCwaX/Rec82yBTB0p8qU9FcskVuVuAkD8fH
	 9tKqZk7CYng3kLaIJ208ilxq8FeMy8mRdZiecke6zZYDqu/0BHCgunyDLDAQ5BEr2rkpZ
	 dG7BlhtP1CPu5nDKVYt2zauCjkdcrAWOkSlldBs82QYD1Kd8PSbwkzPYKe2AKEIhJ8Wqd
	 Rr3MppE2e6FnJ6LBj3LqlWdhwL9MBIgyZK+5mG8q6E/vabSjgiFpqkuWbjm7b4kwGkXZq
	 AucnUAi4elvn1zz4TPCM+4wb199Hk8ek6i2DNV3KRMCk0sHtWDdWnVEPl1PFTVCnSTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DoDfGnCl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5F8606A336
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 11:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5F8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DoDfGnCl
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso17106406a12.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 03:38:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297916; cv=none;
        d=google.com; s=arc-20260327;
        b=UVJG2Uphgb0qakPnuMlZWBCq5yDZ2bTjKB5kCt0ST960/ZcZ2S36LOx5nf7NVpPPwH
         vBlB2uGEVB1HMpTbQ1rQXIL7MLREGvfZDbpeRi9mZxY/MTAo76XDODMAeGcBE+J1h0qH
         W8ZUzNh55RVlX8LVU6LQOzzC4kk4434+LecIWKQxB3FgQrKX3SdAQVaZkhpA3yKKPFS6
         0O3nHoMsn59v0TvfVGjDX6XFYgWvWiMYnGEjkbE4sW6ljzauTHwk+gxAuBVebGfIDxNo
         M3v4smf3eyv7QO0Btd0RSDapas9XtQXH0taw71Dn//FTl7HOtCvRd7k74ZbLluTfXey3
         MBjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ap+Q3iJBELAp4aQQFi4l+rOfdGEKnr8jKiWyzTz1kaU=;
        fh=+9w16KgZH116pgpAOsnfIvu9eYJnmtvOiRT0wgJlqKE=;
        b=W+UopwanV3HU6xG37JmIX+lV+xKEYLI9zUB5HR5dZem8wlwSTnBfewt9WbBSzTMsKS
         i0DvkwprnpXmM//YQdNxc7NGfDEi/UWLCC49Nvm8L/1geTMsuuTOlQbTkscFm45FoT+D
         Tk/GiwWaVffStUgPcMHsIReKud+j2qqpAZjKYvRsOmbFauBcHeutQ0OJNN3DOPobqMRy
         X4HmeHZStJpjX+/2Q5jXcApvA6svMiMTuezpFwj0QENJZx2+NmKiVSAfsy9Jav05de2N
         sPytrh+DpgFCdyD1wLgZZcAD+bBDCNYBQ0KPPVgmA6+IOFG9Gmxh5yp7raGF1aiV0eXR
         +SLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297916; x=1796902716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ap+Q3iJBELAp4aQQFi4l+rOfdGEKnr8jKiWyzTz1kaU=;
        b=DoDfGnClS3CIHmVJoqnLqEf8bFzL4z31EBqetdhiEJit7HdvcYBJ7LjX3ywp0+LXUL
         kEZfwl6ncDGQRrBrEVug3MBeh1ft76YcVUfAx64wE19h7TwUSFO8+hi6T9uywyHsLkMD
         d7sESRj3ZRJmy6vHf64zkI+GrRVBznfk6yVIoe/lE+LP9gmc9vyJAuf1nAmWYdr6lvD4
         e8R/QZ/4n02SDeXnvLIuJEMchVMQHawPaA1cBdI8dS8w6APLwyoD/rTnK1ewwOVuriwC
         qrkGdI+jZ40z+UiJWt9BQU4M2A3eYfNFloNtMxEprd4jl1W4ls1uV+lnyLDFp//7jAUJ
         YlHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297916; x=1796902716;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ap+Q3iJBELAp4aQQFi4l+rOfdGEKnr8jKiWyzTz1kaU=;
        b=T414/NnIR8IM+TLguQqrlOzPy62VxTNW+V2LuO1B0/98W3qY5eX2OENpswwjFdi6pP
         SOayvoCTH4l+qMBbwDmegm3Gwks9b2jiU2t1JU3xwgh188137+E3nKVdl+dIiD3nCiNr
         YLXEZc9u4Vb77MwN4B3OdjQZT3xksFUxaKhsXGBXHphJQk7leyLz+VJ8SxMa7TL75AOe
         K6XoDnCZD2Du4ET0PI3YwmnYf/Q73hVHla81/BLLcw9oYUWDAugIzmPBqhdNchCpZAqa
         QiOXthJazv+QLHPquYy+EdE9XuagOqJPZ2Zc9X3lOvBbxntTRVXM2TI4zyT2TN9ghZ/S
         1G9A==
X-Forwarded-Encrypted: i=1; AL+hErFGsx8vGb2TeX9xG7MufEv5DkulNzH8rzSi3dZYawTziYNTwHFpX8HAvsZBkfD3QuLFnalSO/NEzum4RvaX@vger.kernel.org
X-Gm-Message-State: APuU4Z8XPSrsfCE0NyJU+OJ2ZwdvS9kFnEQUp2/i5QSEpdXFjUEpmVpE
	dDNMVJUbRsktPJ8ZI7dykz+wh5l3NC0fz0YVcB53pZqrFdpLHo3eAzqfJzh8aZHrsPbVORQ1O73
	2ZtkwCP5gvHHeHIZniWQ8RvbPHoE3cLE=
X-Gm-Gg: AZFdTZdkxpX8yJvT7Dk8P6iXlSEY5qV4sdx2Cie0ceuLWOOOZOJzhVkYZuQtDeIn9nI
	3VMywTi1gP4cH+XHfVMgbFkw6KZaLELoh+5PlBmqXCQuiJuAC1x4tFkLz+rNixcFhNMPeeRPuKu
	C71IjCjGz9ru9HGYgn9rpfdKpLb/aNou0NTVAM2mpl57az6qPKFuoZubw8bYZP7kGRWkeGMVcyA
	JqSkmWd7iBKcwr/c4AKuPCeCeI4erYWC52mCkAom4a052+IeuQXrXaQKphFuMDy6tprIFN/qY27
	MQdR57sDGhbXH1D7+/nrZwOVUc5BEPWbXXZNcQwX6WptQVZqezsd27t7dacDZhHVJiH0DVFqbbu
	6xrFthqNLvIed5b7uB+NYxWsU9Rg+D5erY7cxvWt8x1x1MT3xaYAMdB3t55aU9gOOCdlUKw==
X-Received: by 2002:aa7:cacc:0:b0:6bc:550e:f9ae with SMTP id
 4fb4d7f45d1cf-6bc552d84e1mr3747580a12.19.1796297916101; Thu, 03 Dec 2026
 03:38:36 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203052506.53945-1-dingf3ng@gmail.com>
In-Reply-To: <20261203052506.53945-1-dingf3ng@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 12:38:24 +0100
X-Gm-Features: Aa3M54pXF0U5P_Xi9CpAg2L4n79temUspMCcGcoVGB_PESzavfrdIH6BnTgc7vk
Message-ID: <CAOQ4uxgOVVMsdvL0JxwAXL9gsXrYxX8iegUBBDu8WkMh_nGXaA@mail.gmail.com>
Subject: Re: ovl: a write refused with EFBIG still clears the set-ID bits
To: Ding Feng <dingf3ng@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:25=E2=80=AFAM Ding Feng <dingf3ng@gmail.com> wrote=
:
>
> Hi,
>
> On overlayfs, a write that the upper filesystem refuses still clears
> S_ISUID and S_ISGID. backing_file_write_iter() calls file_remove_privs()
> (fs/backing-file.c:305) before the backing file's write runs
> generic_write_checks(). ext4 and tmpfs check first, then strip, so a
> refused write leaves the mode alone.
>
> A 06777 root-owned file of 2048 bytes; uid 65534 with RLIMIT_FSIZE 1024
> writes 10 bytes at offset 4096, which fails with EFBIG. On v7.4-rc5
> (x86_64, QEMU):
>
>   ext4                 mode 6777 -> 6777
>   tmpfs                mode 6777 -> 6777
>   overlayfs over ext4  mode 6777 -> 0777
>
> It drops privilege, so it is no security problem, but overlayfs differs
> from the filesystems below it, and FUSE passthrough shares
> backing_file_write_iter(). Stripping after the write would open a window
> where a set-ID file has new content, so the fix I have in mind is the
> ext4 order: run generic_write_checks() on the overlay file before
> file_remove_privs(). Would you take a patch along those lines?
>

Hi Ding,

Sorry, but Linux does not make any guarantee about whether the
set-ID bits are cleared when a write fails.

EFBIG happens to fail before the strip on ext4, but that is an
implementation detail, not something overlayfs needs to copy.

> ovl_fallocate() and ovl_copyfile() also strip before the lower call, but
> native ext4 fallocate does the same on a refused call, so I left them
> out here.

I think this proves the point above.

Thanks,
Amir.
