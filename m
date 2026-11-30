Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061899;
	b=PpZ+kQ4YiCjaLPz+62mh4ja9N4wJWRgYUqBr/ZHigBa+bB8Pkcxc0EZf6oeHHX36wqHR
	 8g+fqxPFqfHRUqx0NbsNbkJ4tn2dQGPhmyuaquy1rfkTXFjkc7mBcZwVsiemFqzBWOnry
	 OaZyUek7bdufZ6ZHxb0VWM/ErxKjFREnSDxFbP+w4ZgoC01HYHiP1Dx5/sRzfkAVj3IRU
	 vaiNBBN943akJzIUdGysnfjVTb029vqoo0XkvLW8WFj+n0UmwoTkblwo7WTgDMZiJjS3E
	 9Vxvi7ij0ReKMaA59WBe0/3Ka9ox1LmXHP6eEiTMV218l292ryIMJ8ST+L+SP6nF0Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061899;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=3B33G83Amu4yXCWatD+CoNpP6ba5nOki8xrBHoYLl6M=;
	b=vI0oTeStlO7cpjyH6EDDgd9XTlM9IBNCXWBg7MbKPXYhi8FfMhFV2WguQww7L1rqbrKF
	 YmtDjXWU6ohVTmJxukE9k0mAVxHjIXTPPKytR8nOD7VA4f1SJXOvh6umnCXYxA5Jw1MTm
	 L58t39iH4Gnk2FUTRH9VjWsc4uJCdCL+aMPTawUc5wPZ2Pc3MhgUe7jPeq5PzqBm2o/PT
	 tUhc9Jumev7GrXPfHBA1KWZCVEjdB8khGIOXSbj5SsEnz6CFZ5hnv8/amOKRxhu/pRKNV
	 jkfhQrBegqgIdYl8+XPlet9+wrZJSsfzwg2Qe39hrfo1HaeXC8/9Nt95TCj36qfS+2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qx6sCPvZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rfdOg1Ji;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D967E606A331
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 18:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D967E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qx6sCPvZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rfdOg1Ji
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3B33G83Amu4yXCWatD+CoNpP6ba5nOki8xrBHoYLl6M=;
	b=Qx6sCPvZWVQwndDHqjke4V3RqEPRFXJq1WDc57VLjmS/qNMglbLxxvety7MbchwFuv82ld
	DHBiIbK9RPSJSydN12TThxDGYXHbEgBOBkuzhHBi5r5ZsNuB3oWi70yDB09A5CX5L8MV6B
	Xhmy/d6Yt2599s6Btg9hucwiY0fNa9k=
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-688-1DY4AvzaNRej8C51OD-TrA-1; Mon, 30 Nov 2026 18:04:54 +0000
X-MC-Unique: 1DY4AvzaNRej8C51OD-TrA-1
X-Mimecast-MFC-AGG-ID: 1DY4AvzaNRej8C51OD-TrA_1796061894
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4f7d6b98eso160540037b3.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 10:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061894; cv=none;
        d=google.com; s=arc-20260327;
        b=ggblaBvbgbYD1kflfDr3AxaOxMTP9/cJ7UgW1cxOKnsxTIAhbkThs8APYRJS4SBWAR
         P3ZjSG6J9xx+19xpJTFU/jfc9GNHGq0pdJYx4Y6hJ0XKYC6+1hTPgbAX/0jNeB40kyBN
         cfXqpvg9FPdn2bla2GIKGqdHwqHgwM7s4FyoUZi91zNz37j2VpLRylDZerKs+rdmR/eS
         LNnhFNlDzGojFVZcWupA/r3LW8tce+Vf68aPHM9b8zuGwHtlQQ6fTuBiIwHZQuNQXXaG
         tw0TmjbNLSeWnAzV4dMjzn+rHMnAytfyLYf5Or6NL5rS3mCTn9OyeiAp5eC5fez2vuoa
         tYRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3B33G83Amu4yXCWatD+CoNpP6ba5nOki8xrBHoYLl6M=;
        fh=cppxGx6xMkI0NeaGpP4r4hPoX72oe7/EkwM7iD+sNIM=;
        b=jn/8G9koljEpMHee6Okheh9yj/3wCAK6EjJVlC2T2jGFWFA+9diVP1K9yAUCqBxfTG
         lIM8RvQOIWr76KDBZYdySTxZZbmvucszkNcuP26hezie05bB4XQrK1OczOGHjr2lNTkL
         jhlpwm9g/8RRA4lljUA5FL1ZHcU2m/j5S1/WosaUkOFQE8bu8l47bJAbyMwOUyWdMZjR
         A1iHNTO5AYDSfGQPw0V2KBg7+VYCzoZYVYdIFkJ+M6DOGeZuzJVqF7Hll+bBTBx3VUpE
         G1h9FNc8Qb364jjLorXoivuKVWCPl1bIyNyBLWFuXURH+tUchx9bcZgxXq+l950+Mg2U
         v6cw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061894; x=1796666694; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3B33G83Amu4yXCWatD+CoNpP6ba5nOki8xrBHoYLl6M=;
        b=rfdOg1JiwJ+dXBp6akko/Tm+4dHWzdRsZMJkco+0GEK86oKfRE6xDX1Thr1LyC/Fra
         cl6oiEkc3dWHWj28fUjdGWC+yD1K9baZVhH23GQrM3WcBoDDPXgI0PxzvyQMFwcuEX2D
         4KSIlqkxdpdezYdG7MhGeBzMtJaMgkcMjtl871EsxeXPRkB2Ni5xCOiAZqsJj3rdg6mk
         FKBCZw5gWqI3Ir20Mjj24/HNZzkpRu+DT/0dKbqCPezprVAkwBt378BRzkW9TA5YDcFv
         iC/N8rKZ7+i1fui68L/ZGSUQqRkiMqRZbUFq7XeBi9ZfOWz1IBfJS0qi1cOaTTbg+zpF
         WcFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061894; x=1796666694;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3B33G83Amu4yXCWatD+CoNpP6ba5nOki8xrBHoYLl6M=;
        b=iv4ycn/EMary/8ct5iqYcBfaqNPZi9/GjogidHp+IfeyyYOQUEVAfEH9/6bBeLZW/c
         7r9cMDoYBi7EIDMZWrUWmSj61+rL3K8NyN+r518exrg4DtTq4nF4HASz6mCapuS63tAA
         rHtXtQmNkb/hdTRYJ+bsWICCU50nnP090WmSwgkPowuZ+NDBjyhSTyYp4lj0NFAz+lu+
         nDbFyFQSKukvYgjHo20fA1UQYAWunD4F8C0ytDAtFeFH7UWl50CdN6LhYmmJfCNSfzXb
         JymlJx1jJXo6pyl7gdDM/+2F+Gzx18WRpfKbFMUv+RiW8s0vg0T0lqNNa7hntx0cZYG1
         aE8A==
X-Gm-Message-State: APuU4Z/d7PpXiCzjZ4fAOHM9oQg5x6OXhNbEgv/FGY6Rf4/e6Domw4ux
	Z1wFQHzjCB1xLPP6DaoH54r8GlHB3V7xr/n7d36DANmW3yncsh90dG98ni3IbBaE9Q8XVBs2VXf
	w5QBX9bj6DIJnJNZn6VxGGq23JvU5tg92F+UWbcO7oEUD99cInyA1rOroI8m7yZoUwOaSAgvqNj
	Nr54PNvvNOAVK9Tspha/Qu954iAa7TV4x1RClD3gH4KQ==
X-Gm-Gg: AZFdTZdLNbCHvlBKvLax4gZ9h5EjHdkxqF2mCRU2MWPm1CyDxtCX5Oc5oGYIkHrpqnK
	nEYvo/v4hZRVpcYmXCCi22+fOB4nxXrRnpmav7Y64d2r3GBS4PGqKfFK2EOIGSg0bBhc7//zCQK
	b7ZPMRmxs8ny2LCL6gOxZG7GA2zY91euOOwnS1oNg/gcrdzpFQonlLPkUtlA69YAne89pISGMGx
	E7W+vrINurYAly8PG+c1qMuLYOmdaXIYOIK5fhqETpbig==
X-Received: by 2002:a05:690c:9a0a:b0:8b4:cd96:e2dc with SMTP id 00721157ae682-8b52031d184mr126532267b3.3.1796061893928;
        Mon, 30 Nov 2026 10:04:53 -0800 (PST)
X-Received: by 2002:a05:690c:9a0a:b0:8b4:cd96:e2dc with SMTP id
 00721157ae682-8b52031d184mr126532027b3.3.1796061893330; Mon, 30 Nov 2026
 10:04:53 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org> <20261130-work-xattr-at_fdcwd-misc-v1-2-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-2-ab8a1727f992@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 30 Nov 2026 19:04:42 +0100
X-Gm-Features: Aa3M54r6fhlR3UaVSHzLqhsh-Ffd94pdS2aAvOL48TS2lSfX4XbgW2srk_9rYmo
Message-ID: <CAHc6FU5YdBkgh3P3fEbhB2wU5s28crzCbk7UzeUp99Ep6NGWvw@mail.gmail.com>
Subject: Re: [PATCH 2/4] xattr: let listxattrat() and removexattrat() handle AT_FDCWD
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 16:52, Christian Brauner <brauner@kernel.org> wrote:
> Commit f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD in
> setxattrat(2) and getxattrat(2)") made setxattrat() and getxattrat()
> operate on the current working directory when called with AT_FDCWD, an
> empty path and AT_EMPTY_PATH, the same way fstatat() does. listxattrat()
> and removexattrat() didn't get the same fix and still fail with EBADF.
> Do what setxattrat() and getxattrat() do.
>
> Fixes: 6140be90ec70 ("fs/xattr: add *at family syscalls")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewd-by: Andreas Gruenbacher <agruenba@redhat.com>

> ---
>  fs/xattr.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/fs/xattr.c b/fs/xattr.c
> index 8e7cceeb0d23c..0c59dfcbe6958 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c
> @@ -1026,7 +1026,7 @@ static ssize_t path_listxattrat(int dfd, const char __user *pathname,
>                 return -EINVAL;
>
>         CLASS(filename_maybe_null, filename)(pathname, at_flags);
> -       if (!filename) {
> +       if (!filename && dfd >= 0) {
>                 CLASS(fd, f)(dfd);
>                 if (fd_empty(f))
>                         return -EBADF;
> @@ -1127,7 +1127,7 @@ static int path_removexattrat(int dfd, const char __user *pathname,
>                 return error;
>
>         CLASS(filename_maybe_null, filename)(pathname, at_flags);
> -       if (!filename) {
> +       if (!filename && dfd >= 0) {
>                 CLASS(fd, f)(dfd);
>                 if (fd_empty(f))
>                         return -EBADF;
>
> --
> 2.53.0
>
