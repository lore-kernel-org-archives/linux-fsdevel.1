Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897570;
	b=I7VleEqZUW0wAw4LLSjkNoGEip9t8a6jvZugyCtDW/iGBlVNdGYzvLQmJSAlWxQF08gA
	 ZCDnAlLKDWO5tuZUK67qQ1tpEzXfoLDAx8TFECLUspMYXXD/QdLxRPfR3X+cnxdxWenu2
	 DGt1bhlqflYRwsUYoF5Ik73EZgSDWBWTI76oOeTNEDQzRnSjObEi0jUvv4oEvPEIHoXix
	 mHn2N+5KWWdX+kDmJqmdjnE/TlNdWAacuiq1lvl6QIVtcUuzwgZgxKJbIuZj65lZ11ZtV
	 uzhk6raWnGPKdTMTjqtB1dJeJ1m9ebg8Z6Eimr2UoSSQ8HDCQtybmG9Xov7ySC38nWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897570;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nrhm+H+n5Yfop+HiKcOo9t35uyIo6m2NSVnXxJzV6ts=;
	b=sb8/jrYgzaIL2uDN4QG0ib1g16WFCs6MCe76r0x4u/Qq8WnEhXP4mylA8YjWHNYI2RiO
	 CAIf/VR5h22xBG1FX+Dcv97fnhBPX3Y+xjSnhlilLzfK/sFPQ2oDFzls5i8jdz6d0Gw4B
	 ngYAUJGx+4FxxJRODU4evYI6UENaPjqr/0f+wMmEq3mqprPhtWIeLenIzn5vhFUL+5cUE
	 YVL8CDidUQ3CD8hp85ZOZFi/BN6CLJVlcCaYqb/fg11xIhLlhPOoRLPla4KFoFP/Bq4/w
	 eZGC4W51NV6Tk2LochB3ehecrGenGLvnLQvOqJRwXhQFsFycunZtlFlf+qJls+sl5Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQrpLcO1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391ED606A333
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 23:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQrpLcO1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C147A1F000DA
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 23:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897569;
	bh=Nrhm+H+n5Yfop+HiKcOo9t35uyIo6m2NSVnXxJzV6ts=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TQrpLcO1gSxXK8abVb3qtoVqhZFipxud9ZDIUVGtJXpfYbAwOgqJObsCB9ZZeDjAZ
	 OIXxH4OQ6C0UVtoDdXIRT9348fsV6Vn91DJ1mHURoBXNNavT8by4TGnNk5UG0Pmf+B
	 llRPepiAQDU+dWCgMTB05khvZKb4JgqolfJbD2wOcrFf00itHYw1/r4TrXyehdY8D/
	 KeuPbCa82ZxLVzwb42KPFbOQK92CSbdRxIf4zud6JtzpUAP3/AtE79/zDjZgbYVjkB
	 rhbwcBtdejvWEbbeOCbmovy/zFP0GV7TTpn725runfmZwIKahX1ZvHgqM+YZNC0XJ9
	 O5QnrQ5cyURWg==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55995a9ca3so34944266b.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 15:59:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFad8nM0ZKMS53pwmcMJMEboiSJBEKSGEQNup/cPvfFjM4SF8MVqpnznbKbd3cR5EF5Vo7C5YpEfmEeaaSo@vger.kernel.org
X-Gm-Message-State: AB4q+uE02NcIDhRgJpcpaskZFr1b66MM1vrNtrqsjlHNdWKaYtaoBjMQ
	7NWb2SMIGTEYTGsNzUc23YZbdm8+qZvvvnrrOk7+Ae7W3hdVQTYuuLgODv0TXBf1TasEwRfmml8
	rXDznu0QjZsMo5s+JaC8Rt99q2uJezy4=
X-Received: by 2002:a17:906:7954:b0:c59:aa6e:e4d1 with SMTP id
 a640c23a62f3a-c59ea81d294mr5678766b.36.1797897568475; Mon, 21 Dec 2026
 15:59:28 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221220001.46608-1-evanfengff@gmail.com>
In-Reply-To: <20261221220001.46608-1-evanfengff@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 22 Dec 2026 08:59:16 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9mZXtTipSTNYmjqh9f8hTqUko0MPdxaGZ8JEHOKZm5gQ@mail.gmail.com>
X-Gm-Features: Aa3M54oM5uYrEXe90wr42KiESe4v2ETqVHc8xlKjf4To7rYdWdCqCKHCQwDwWHc
Message-ID: <CAKYAXd9mZXtTipSTNYmjqh9f8hTqUko0MPdxaGZ8JEHOKZm5gQ@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: check the new name of a hard link against windows_names
To: Yifan Feng <evanfengff@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 7:00=E2=80=AFAM Yifan Feng <evanfengff@gmail.com> w=
rote:
>
> With the mount option windows_names, creating or renaming a file with a
> name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
> call ntfs_check_bad_windows_name(), so a hard link can still get such a
> name.  ntfs_unlink() does call it, so the name cannot be removed again
> on that mount:
>
>   # mount -t ntfs -o windows_names /dev/vda /mnt
>   # touch /mnt/PRN
>   touch: cannot touch '/mnt/PRN': Invalid argument
>   # touch /mnt/good
>   # ln /mnt/good /mnt/PRN
>   # ls /mnt
>   PRN
>   good
>   # rm /mnt/PRN
>   rm: cannot remove '/mnt/PRN': Invalid argument
>
> Check the new name in ntfs_link() as well.
>
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Tested-by: Baolin Liu <liubaolin@kylinos.cn>
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
Applied it to #ntfs-next.
Thanks!
