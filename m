Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061795;
	b=H26TtHqPrhtn8SY44c3lsdntqBDHEB0gsO2g7ayvZpYhF2q5Q32miYEEfKRI7trDBJfM
	 ZyN1Xc05FKpNhgr5xMlGjTGdxTlOOj2OasO7NsZj7bmLNXttuyOmzdlSFunjSZCVzc64i
	 MrJual7oq6vlGwq2rWx7Y/1Ho6cGy6FWCA870WFRa3hZLJwfwvj82AfCWqzFoybkHlurY
	 vrrjHTaeCKVdNAxoS5hJdV1ns7/EtD6D98Vv5aknnuSDDJ0F9+mMWiuo8TCU6yw/ipHLJ
	 CufAuh7yVhA9T+lTqAmutSX4eOfFV4A1/SgruYy9DYaPPEe1lzEEnO4Fd8BbYRCUqqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061795;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
	b=I931kdBpr92yOz9bzX2XdJKa2O/KjvnfkaR0xv8hg8OvkWuYHEjeTBnPTbFEGdvxyko0
	 d3YZ/gBVPpXEFpArFcHRmZ4ujLwn4Is50qkKcDe11WzzTCkIq6lXdt7FZzSSgNDm0i0cl
	 bUvZ0LTABlsrxVldW722fUzTJjLGBLKDIuM1MU2gjkCFh8R5OdKuhCoUwimTki//sEw0P
	 wdl5a7laq2gAm1VpxMUSHITdy3uPyV/gKyIvnn0MYFsfL3kShOcxOhhqZrmmp9IoVW+Yj
	 GnuZx3qLMf8qChMN/8ziYOiNeW0T0sdzGU5vytRtoAhZKFAtbx770wEkoKgHpGi0UiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A13oGdN5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fgI5+biF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C112F606A327
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 18:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C112F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A13oGdN5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fgI5+biF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061794;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
	b=A13oGdN5ttuG+eVmIi5Stb7WlSprxNe44G6D8/M7iimjD606ybLf/keTLn9amFu0SvjDrj
	+7dQcBCZUd88YrOGL9QXY7mLS//Tr7cILIqEGXOljXsip3qRYquzsEa8ZkJS6AeH8aEs2P
	v7gWYR2Nd51Ge7qW8KW/+B+pXxXrY0w=
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-657-RZkuw4-fM0GzBsbE4enH8g-1; Mon, 30 Nov 2026 18:03:11 +0000
X-MC-Unique: RZkuw4-fM0GzBsbE4enH8g-1
X-Mimecast-MFC-AGG-ID: RZkuw4-fM0GzBsbE4enH8g_1796061791
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b502255651so155947267b3.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 10:03:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061791; cv=none;
        d=google.com; s=arc-20260327;
        b=aZ49p2iZcXOI21VN/Jtrjxz+Z1Hv6A2mIUQC6trLHg0gAfBTBPyyQEyHJURTi0jrRG
         7mc8H5YqubyySzJ1r+MMX0TJTwsgWlwy0/fKVaqCoxezfJM019lKkFeEVjJraXD/YQ+A
         9LTz37nVP7Z44ZADMHhtzecusr9F6ziZTrMUlxBYBRnpHC5bnkdn26bJG23vLpLQ5+Ez
         5d10z4hqEW8WP/5FGvKzI+qgSEQkM+aWc2c6uOJX+UKyM/dOUqX7rvNRpQGZGF5pjGp/
         2uUBE64T29FhVXYvUOXQmyugVVaX8fEPI7c/D1UqXNIOdeYuWWV2ll+hstaz/3FE5ob2
         Xm3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
        fh=LlhVtSzuLdjxpYVIkHdoeTmwF7G4AV1koWsPU0s76t4=;
        b=lB4xW30s4FxBbMNgBVL3eqM8CYSpvTFPYBjdl861QvNGrb/j8jMLVXoO/YdhgKCvam
         1hLEaUIp2hv2Xd4IJVxpMyJJ+SpgN25m4CE43UddY8t3noPMpi9TTEk1BE/Pm39E0XRE
         ONTNFDAy2TRbbw6LDik+K9hlgPcq2FJzHmilKdcUgL8RJT8BIJuSFGZIjWabzgcK/OIZ
         Yotry/s0JjQDOPxwO+PPsRU9KjdbsxjOlnF1xmCGYZP9hpb+HVI26z08fiXxQgQlzqgN
         IB/xgpMXV/bxj9IDhDyvun9m58CmrwyfWpQdS42aD6nzu5DSzCmoGEGX8mLCzOh7aEAu
         QLdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061791; x=1796666591; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
        b=fgI5+biFMbO6uV4QNr2harr/9CvHn/opp+gT7GF+Uf1OT3u8eL6ojJKMSf0KFuPCWt
         ppLBoCFwvspSZgyz1URKGIZPKVo3d2/PJWjgYlN+SSBH01UaBv6jXrwRnkVCLoWarTup
         LqWn929NryPIhrxZMG0Q95zsxumT7oSWtQPuNT8V2rYCwIiuOO5UOiibA81aDZeroqVO
         1Ikc5lYuxHEPIwA/UsOPc1InUUG26hwrc3L3VFU/k++XwmJ4ersk6/xEVpnBwS8YirII
         0DpcN0i2F9IY5EYI1PuAOvzo5/mPk/KQO0vXn8b35WdgFqwfZxPNtg2RgGakWS3+YRWX
         0Ppg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061791; x=1796666591;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
        b=uEf+8JFtHRgNV4uP8TGy0Y1/Gql7VKTeJQBjNhZV3+eYnrGOqnLoJ/uWtjysTW4EQK
         A5nBQdUxF5BLdLNsnHRjvTwo6cn9/k5/4xypT891yKDl9qAPrxlA03clcXxty/e52Wm+
         GSyZxfGesyLKHKyWWx1GL5CRaj5EUYvz2Jq/w1Xn3j7JOSVUMPtBCIJOUBjaRVVDhFyY
         xWOFcz/3M1+dpPr0ZF5zM+vX0nu+HlmoWcFGCIpQrukN3i2kG0h5KC03/fGeI1+TVPWj
         OtS2+RvDFsA3K//X8WXrmGKzaDpC1hVqGz60K7poYXZ+Aw2MOTVbj56mqq/3W91/eqdY
         lYWA==
X-Gm-Message-State: APuU4Z/eVBUEGFfQB/AMaMsJ/v8f9wjcg5wPS2vIfVrmoTXckupR4yjF
	VQCTDR+/cMc2v6/PIOyTBzRmFVoVeuzYTxI6jYWvSQ++1k6nw4uqJmpMQzx9stZxrermqj5ugBm
	aTBAzEMxJsu0BcGAeseNom9Uj1a2mGfTIBiGyzHPJyb49vLtTyr0gGTENeq77YIqePan22scJYx
	GPvwDFVE1Mgh8zVCNkjJSXosGbLZ+BmLAqD2Lh8agCjA==
X-Gm-Gg: AZFdTZcijeF2QkgzlUXgUwNTQj2u91kduXfy2pmNb9L4hiu71+tHeWgi4CoRgL4fH1G
	UH/hQTZ8+xvHKXvGJKejUnh/pJ95YUStlioJFbFgcvtoTv+I35T3RjJMyHpeOL4PipConF5TcQO
	zIPyqhB13kkphXHp6Bvz9ZtzUOMdYJ1aNvg4NmxueKIFktakzkVG/zKlQxU/NQ4Qo9AsttsR4dF
	0M01+vBP7NNMPD3Pg7QaOxhDe884n26ngh/6iREGooszQ==
X-Received: by 2002:a05:690c:6e8e:b0:8b4:e9d0:71ed with SMTP id 00721157ae682-8b520506d2bmr118477357b3.60.1796061790541;
        Mon, 30 Nov 2026 10:03:10 -0800 (PST)
X-Received: by 2002:a05:690c:6e8e:b0:8b4:e9d0:71ed with SMTP id
 00721157ae682-8b520506d2bmr118476717b3.60.1796061789850; Mon, 30 Nov 2026
 10:03:09 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org> <20261130-work-xattr-at_fdcwd-misc-v1-1-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-1-ab8a1727f992@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 30 Nov 2026 19:02:58 +0100
X-Gm-Features: Aa3M54qBwD0VA7x001OjXWR0jL0cU4fAoyeknvXfuc2NQy1_UF8zKSbhJfPAXT4
Message-ID: <CAHc6FU6xwRYUgzojM+t0CENkwSU7n1MgVnutxuQnHLzj_Jn4iw@mail.gmail.com>
Subject: Re: [PATCH 1/4] xattr: don't route f*xattr() through the *xattrat() helpers
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 16:52, Christian Brauner <brauner@kernel.org> wrote:
> Commit 6140be90ec70 ("fs/xattr: add *at family syscalls") turned the
> f*xattr() system calls into *xattrat() calls with a NULL path and
> AT_EMPTY_PATH. Commit f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD
> in setxattrat(2) and getxattrat(2)") then made the helpers resolve
> AT_FDCWD with an empty path to the current working directory. So
> fsetxattr(AT_FDCWD, ...) and fgetxattr(AT_FDCWD, ...) now operate on
> the current working directory instead of failing with EBADF.
>
> Do what fchmod() and fchown() do and let the f*xattr() system calls
> resolve the file descriptor themselves. They never need a path lookup
> and the *xattrat() helpers are left to the path based system calls.
>
> Fixes: f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD in setxattrat(2) and getxattrat(2)")
> Cc: stable@vger.kernel.org # v6.15+
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewd-by: Andreas Gruenbacher <agruenba@redhat.com>

> ---
>  fs/xattr.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 56 insertions(+), 5 deletions(-)
>
> diff --git a/fs/xattr.c b/fs/xattr.c
> index 0705801a62cc5..8e7cceeb0d23c 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c
> @@ -779,8 +779,27 @@ SYSCALL_DEFINE5(lsetxattr, const char __user *, pathname,
>  SYSCALL_DEFINE5(fsetxattr, int, fd, const char __user *, name,
>                 const void __user *,value, size_t, size, int, flags)
>  {
> -       return path_setxattrat(fd, NULL, AT_EMPTY_PATH, name,
> -                              value, size, flags);
> +       struct xattr_name kname;
> +       struct kernel_xattr_ctx ctx = {
> +               .cvalue = value,
> +               .kvalue = NULL,
> +               .size   = size,
> +               .kname  = &kname,
> +               .flags  = flags,
> +       };
> +       int error;
> +
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       error = setxattr_copy(name, &ctx);
> +       if (error)
> +               return error;
> +
> +       error = file_setxattr(fd_file(f), &ctx);
> +       kvfree(ctx.kvalue);
> +       return error;
>  }
>
>  /*
> @@ -918,7 +937,24 @@ SYSCALL_DEFINE4(lgetxattr, const char __user *, pathname,
>  SYSCALL_DEFINE4(fgetxattr, int, fd, const char __user *, name,
>                 void __user *, value, size_t, size)
>  {
> -       return path_getxattrat(fd, NULL, AT_EMPTY_PATH, name, value, size);
> +       struct xattr_name kname;
> +       struct kernel_xattr_ctx ctx = {
> +               .value    = value,
> +               .size     = size,
> +               .kname    = &kname,
> +               .flags    = 0,
> +       };
> +       ssize_t error;
> +
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       error = import_xattr_name(&kname, name);
> +       if (error)
> +               return error;
> +
> +       return file_getxattr(fd_file(f), &ctx);
>  }
>
>  /*
> @@ -1022,7 +1058,11 @@ SYSCALL_DEFINE3(llistxattr, const char __user *, pathname, char __user *, list,
>
>  SYSCALL_DEFINE3(flistxattr, int, fd, char __user *, list, size_t, size)
>  {
> -       return path_listxattrat(fd, NULL, AT_EMPTY_PATH, list, size);
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       return file_listxattr(fd_file(f), list, size);
>  }
>
>  /*
> @@ -1117,7 +1157,18 @@ SYSCALL_DEFINE2(lremovexattr, const char __user *, pathname,
>
>  SYSCALL_DEFINE2(fremovexattr, int, fd, const char __user *, name)
>  {
> -       return path_removexattrat(fd, NULL, AT_EMPTY_PATH, name);
> +       struct xattr_name kname;
> +       int error;
> +
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       error = import_xattr_name(&kname, name);
> +       if (error)
> +               return error;
> +
> +       return file_removexattr(fd_file(f), &kname);
>  }
>
>  int xattr_list_one(char **buffer, ssize_t *remaining_size, const char *name)
>
> --
> 2.53.0
>
