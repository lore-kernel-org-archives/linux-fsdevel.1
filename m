Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275419;
	b=oiEleZ4OBqq1/P58XHKJiTaVkSp60KZzO+Hp6ZWEiGiWHl9uhZefVcjbVlxVZSPVA14n
	 ADdrg5fnIe92NQN0LSZyWYxQl7NstebLqBkr4Mr3uSqGU0CqSf14TD1JyR1O3qW8ihEhp
	 jG4t/UrkgquYdqoplAzm09DMyolZSMg+tbm6iAX7oYH2FpcrSVJci75d3BCvsWDu7Wuc9
	 hE2F7rzMnnI//QO8XXaqRvl2G3/6yRiSepnqsXmj9t4mPBHiATzLmchoXMiBD2vV3X26u
	 iUC3KFXntIldW6sUWU4spCIiqVfTHdp8MpY7pDjIjrq1buG6k5VxmyFzL0IBQGTOQkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275419;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
	b=OTRGXY5wuSVDrMh/v4Ol5ypNH/a9Z5JIfp/pvvkukVMYZEpgAGIQDTdk6SGQbnTr0C1A
	 4w5+QeTj2rFZkUCvTD24gTz9Zh7jVh7eajnwKBTKx93lHRK4jgiHTEeM8FPDL3mu5lsKu
	 yxrydem1HHf6XFgXBJjpUQwgegCDM3EdIrJeZd1WyKpwBO84u7D1Y4KG0Nrk3ij+ck0hE
	 S7HXb5KRdPTLaL13uwIK8tLIvq51f+oALQwXI90jnOUy/eNf0RW3Mq61WqqYW632yEx/i
	 tTS67hC46A7h2YUK0/MZ/6r+RTKk7BPVP4PtS9dZ9iJ2TzfcJhw9DljqJ7GCa3a3PdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R9rxTkwS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mmt6un5b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8206606A33E
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 19:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8206606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R9rxTkwS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mmt6un5b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275417;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
	b=R9rxTkwSERwNsdZLOoGFEZHjTm1+UoCX88BXuC31cGBDlOLWBdMXUmB1RTAt2GHu/cLQ/N
	eW3Q3TcNdF9ed0LBRrIzDTzoUECfFnKIlFosfsj+H/8jBp5rswq+2SY5sdtHTPH9mFjhCW
	KxyaM++Esd+mx+n+WOA2EklkRQKF6lo=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-124-ZSGQExtEMp6qJl4GkObanA-1; Mon, 14 Dec 2026 19:10:15 +0000
X-MC-Unique: ZSGQExtEMp6qJl4GkObanA-1
X-Mimecast-MFC-AGG-ID: ZSGQExtEMp6qJl4GkObanA_1797275415
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-836c416b236so51564517b3.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 11:10:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275415; cv=none;
        d=google.com; s=arc-20260327;
        b=kHlZxU5stxNhkNlok9YkFSbBlviLMHmj/KV0CaRJmSsdrMIdQM7qVXcpu8mkGJ8K8L
         O7SptXlBMH1tAUK1Hx9En3nCDw8ik3O3MC1zWmxbKyyveFNuRpSgaIEIe/SGvTv2mdJR
         S9dMy0GduHUjcEPwJdj7SOJaKh4XCRBz4+xisM9KnicO1wcSQjvywwG6fPXRl8PKvQff
         onMjJNX0ZB1l6m9sxQxT8U0uOTC0jKFsQP25sDa5bSIuXcsFxCrYrADNleWQle9dwhWK
         1w8DfFusqj8FbzUR0YWD3wDeY5H0nAznr7XfuaXf2o0Iv9dCYHL9NaY84dhCJLeaeOTa
         kZ3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
        fh=OwX6M1j+V5bVxIkYiAoGdE26C0UlhulDzSrHgLFbXAY=;
        b=cKZ1V/Tg2laM4X59UcbD27BsQAs/vG3/PN3yqPPVvuKUn8H77zQzNRhJQSf49lacPI
         v4J34Ml100BtFKwEF+FtUUYj26mRq3zB1aBNNnLCea7ufW8fXFtBbJG9LmC9qV5LP7ss
         xKf6WYDYZ1FzL4tZcjcqjnh2RzUP+BS3H6XZKaJBValumVtTO9Pp2PSy++GlUiwSlExl
         eIWHWnmwlXLbEv6dbMfXSQkaH8v5bajgK7MDM02JbKmA3zJqE4pemy/Yf+Gj61YqHrW/
         eghnryK9+eH7jCMZO2JpK3cZzQ3rDQg2HMAys9H9KMxvFq3NKyr1IWOqbhZLKGN2tk+E
         9ZAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797275415; x=1797880215; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
        b=Mmt6un5bCmG+yfdUML0DvZuvGVsIXFm3diG3yhro/9i2dadGMB9gY7rTIJsf8qslct
         FZUcmu0aKh6KdITLHm5H3lD1rLP2QoPiyngALa5kPpjt6HqtO0Y0B7GIgPNawK3K2aW8
         8SquG5+W4CWNkDZjc//KpQOGpyQ24BU9iYXT6wX6u3nchybioVzJ7o9rKKQviXZA22Ur
         g/QeB66hautuz2uoN+nQvHV2SpKKTpRc3PsRHIDLtwr/J+Xwq6dBTscUlCRupje4oqK2
         ULw2hQ3DtAe2j37WJgXz/07VoSaWaR3KaDbNoG69IOzj9VJ+SBBOnQZ7zbALGBH1jO6N
         qyeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275415; x=1797880215;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
        b=xermxMNbLXGb0/W7zatxPSWIQ8o7NWjCl3uRYtSx9e8ozLpu11YumTaSOdFszjvnuQ
         aFU/PUUYlr0mNR9cTVN2axho9mgpN/O4bRBXqXEsWAsfvzt73cPVMHigfeHFcoPZHmd5
         VmeZAi1Tt2Xwu4uplcRQCPVHDhCGGERQJ/ZiNv+jWuZuQCSJDDDgcGJXRpWxo1MW+oEz
         sQwoGXtwqOpURgO0sT6FcIZWGKpSeYPl76ie/alAcLpA0iqSN0nuxVi7OMv8KNAmTh8l
         FkxZLPsy+LtO6rT88jWXkdGCqy/4F1SuNa3gaPA1QpWpnQTtLi2yvAcur14GRgqt/gJS
         5iOQ==
X-Forwarded-Encrypted: i=1; AL+hErFJsEHv7k1VXfy6GsQFHrJkYk+GJMrt2fAVKWankDlq4HTlq4A6JtBgaCaa62ZOCqaBLBdRfK6709R2wPn8@vger.kernel.org
X-Gm-Message-State: AB4q+uGNf8WVnt2DfODm6Ocu4StKRFB3ACV25wqusP+cGSK6rmhJ66lx
	fwdY8db+gl9p6PN0BHIGHFNGDFTmulduGlBVLHMObQfW4Gto3h3ks8/sNodrf6naoIHNz/eVEfp
	1iQrLJRRuQrovv8bjYpY3eZT62XqUgzPU3OkC/VZ47XxYBaVdAq4i+TsJGYaoi88zgxxDUfJaCN
	qXMDNTzB3o5Fpc2H0lKJVOn9hpOseoQb34DqsthmxXDQ==
X-Gm-Gg: AZFdTZfvFhnf4pV1x2fEGcWz5TbDpzuan/rz5nqRr8D3dscHFHbM/JglRYnC01HPmzU
	f9IoXtw+RTivIXg3UTMvon318Banut3Sj/M7WtOkaAqTp2IWErjbJmp0hJHLVQ+hYNDeZB/nQNJ
	LeyprgX70H5p2wJmrJQ4tnvqW6sY16fmqZwBGXvWLOm4n4KoeRrdUJoIhow0x8/3KXCg84DIDwN
	0GO+eSTLlxu1ipgg/gGTM/uNDsYqUuTlu9ePaFC7/JvWQ==
X-Received: by 2002:a05:690e:11c1:b0:67d:b995:a5af with SMTP id 956f58d0204a3-68067e16295mr2466110d50.116.1797275415149;
        Mon, 14 Dec 2026 11:10:15 -0800 (PST)
X-Received: by 2002:a05:690e:11c1:b0:67d:b995:a5af with SMTP id
 956f58d0204a3-68067e16295mr2466098d50.116.1797275414715; Mon, 14 Dec 2026
 11:10:14 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-6-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-6-f7b64765130b@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 14 Dec 2026 20:10:02 +0100
X-Gm-Features: Aa3M54q81AxzK5q0CBe70u0xA38VaSitncQ2tERB40OCIFM9ArxO8ZAEkeKLYJU
Message-ID: <CAHc6FU7xaLucNpiwT_MXLVU98uozRnKOCHcH4-YcroRN8rQ8Tw@mail.gmail.com>
Subject: Re: [PATCH 6/9] gfs2: don't handle page faults in gfs2_fiemap()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 17:43, Christian Brauner <brauner@kernel.org> wrote:
> Commit e411d74cc5ba ("gfs2: fiemap page fault fix") disabled page faults
> around iomap_fiemap() and faulted in the extent array by hand because a
> page fault on the extent array could take the inode glock recursively.
>
> The extents are copied to userspace after ->fiemap() returned now so
> there can't be a page fault under the glock anymore. Remove it again.
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  fs/gfs2/inode.c | 16 ----------------
>  1 file changed, 16 deletions(-)
>
> diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> index 2c2dc459c037..fccfa8d42873 100644
> --- a/fs/gfs2/inode.c
> +++ b/fs/gfs2/inode.c
> @@ -2206,14 +2206,6 @@ static int gfs2_getattr(const struct mnt_idmap *idmap,
>         return 0;
>  }
>
> -static bool fault_in_fiemap(struct fiemap_extent_info *fi)
> -{
> -       struct fiemap_extent __user *dest = fi->fi_extents_start;
> -       size_t size = sizeof(*dest) * fi->fi_extents_max;
> -
> -       return fault_in_safe_writeable((char __user *)dest, size) == 0;
> -}
> -
>  static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>                        u64 start, u64 len)
>  {
> @@ -2223,22 +2215,14 @@ static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>
>         inode_lock_shared(inode);
>
> -retry:
>         ret = gfs2_glock_nq_init(gl, LM_ST_SHARED, 0, &gh);
>         if (ret)
>                 goto out;
>
> -       pagefault_disable();
>         ret = iomap_fiemap(inode, fieinfo, start, len, &gfs2_iomap_ops);
> -       pagefault_enable();
>
>         gfs2_glock_dq_uninit(&gh);
>
> -       if (ret == -EFAULT && fault_in_fiemap(fieinfo)) {
> -               fieinfo->fi_extents_mapped = 0;
> -               goto retry;
> -       }
> -
>  out:
>         inode_unlock_shared(inode);
>         return ret;
>
> --
> 2.53.0

Reviewed-by: Andreas Gruenbacher <agruenba@redhat.com>

Thanks,
Andreas
