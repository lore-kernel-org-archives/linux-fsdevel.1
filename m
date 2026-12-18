Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622255;
	b=FO5kUY6OU/LeioyupZ2zGYcTnh+XkaLluzhu0YmXIEFlUUhd9/kZIsDPT/i/gOVSUezT
	 MI10JuESYKj6anAIk2P4GQA6nzzRBzQvPgpr1/B8HZVO/YMnQ849kLLk0W4dhzMEIgqpZ
	 FNhkCfV14aV5ixbcglgScf7BRnnDI+1aFTP5JtUAeLhkppFgay4bI6IxlBJgBDktUsKNF
	 ygE3G1F0PlcqzXSMEWAeNn0qfyaW2YsbEsQrWhNLa+ZeWlOi6+vwqqf9ME8VZKew47ydb
	 SPkC599R8oi+gLtNPNn2upAXuxiT8zBODlpVPvlS5jqQYVZk7pr39Xt8QCnyh4nqJkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622255;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
	b=DoPsHX3CrnlZ2Dc9NagztHkbbYtvqBCYjy9Kff6zh7BsXLQhftjuv1FfOTNck/5aykds
	 7PmTIxlpw4OavOFbZ61b3B9u8W7eGtqvhzypLe6Bx7s5fgmmw8nu+cmY6lOd203td1BMg
	 H3SojZ56+P0wAXBg+hmOr1KKC3YANJefk2w1/AIjddFkl3RgWwAzSQ6tX58ixPbBlBjR7
	 Wzn04wPT7bm6SaWAyZVXi4Ay6VdMnUHF0rV5pempSPmK3I654aHAbQLve1AvceP4dYwvj
	 gfJxxI8NZzGmsiqAZRMcEFbM6XuAO5ZGfWKn1S50TIrfMCSXOC0m3A/9jGX1xLBIeQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZlVpnoCm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ReHuBGq3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06C0606A33F
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 19:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06C0606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZlVpnoCm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ReHuBGq3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797622253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
	b=ZlVpnoCmG0XHTCRdlqHohSjJnLUSTEuSMP0iIs3Yasm0XSSOssESJ9emYfIqSGLSAnm1S0
	mm3myfrECWjnCWeOUsSCjrB4VXzCEox6omUarJb32scsZ6j7Zv0l41xoUJ5pLAi6QEkdEs
	bXkxTE5FDHHdfkXSputN1vL49SNuouw=
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-642-S8UAkGCkNFyrxzOdO-FGfQ-1; Fri, 18 Dec 2026 19:30:52 +0000
X-MC-Unique: S8UAkGCkNFyrxzOdO-FGfQ-1
X-Mimecast-MFC-AGG-ID: S8UAkGCkNFyrxzOdO-FGfQ_1797622251
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-681d486e061so215568d50.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 11:30:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622251; cv=none;
        d=google.com; s=arc-20260327;
        b=V0tQHeC/79WBSuNyvzk0itFdpdv+Sp+ImQp3aIHfJUQwlw3SF+8Qd7MRN5g6YQEyB6
         XbJ4q2FoGlPMwSUHkPsXy94TWUnOXwRStI0vetUDqmJw3fmLJQu2viWR/cJ6LuYZm1UH
         GcRFZZIre6bUI1WXXDZB/xfJUPQxp9SzqOpmfyZOsaZcYdm39wMZ6imNMYFULloi/jYe
         v+2uaXFNzPgGeHUhez6jZiBsZ+2QFQdLxhMLuWw/6zFCCSyk/4T4EENq0qcK5BxvYUL6
         n3DsLcad/7DqBB9UUK1cmoNXU4/qJThT/3FWfQfZ9Il1KTvRtd3QUrp+wtjSPVaboz2d
         pt3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        fh=MKSfyfJcDOLljjIeVnMgNzFsC1s2Y8z/kNUjrZVpRjY=;
        b=c7haqPPghbeoqwZTYJAYHk9TrCzQ+do3z+JvRXWy6PUI1EJBpPmfEFYdhOMwKDTUjR
         EB0S+TXo3qGccC29bA3PfMkZrgr3IYXgml8EMoKtH5xnv072O6ndit8Rz/d39araNjFZ
         l079jqNhwWv60g/bcMjixvZVuwaRwfqciMepqADopKmRQmjRUmJ1nxZJUF+KolAVzeB0
         yIidhWk4ivD2G7T4DhcKDjFTO0xsJ6m/wGO/13dMVz21cDi44QxbgfpJ8odF78WzdebO
         RTOyEtHpWToKR0RSNyuBLZnaz1BZfG8Qg4XZIcYcqZqxTohIdz8m8YCsTRUQDhOI5d1x
         aHTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797622251; x=1798227051; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        b=ReHuBGq3nrK8PxdUEXHY3TXCPMaDSA4HkysVigiHOfp02LnveD/JRq5Z0wYydvLP3Z
         BXlmJUQi/sclCEMZlfLPfI/BqV2QojKFLCxIi8QW/hSI2EXbOPZj7cVf342NvvN5D18g
         c71NP4kkoGjRE6TaKKIPepvvigze5V6cXnA5pQ9BLF+bjZ2cudNep+drfe2Lx784W30x
         xf88oHRGfJwFFF7t5IpXBLuqIAWtBdffHANZjY/iHFXtmQtFLUNzrWAtWUMWkZDysQDj
         9ofD8HwzeJ5wU6LNE8zvbWEjJ5xZ4Yoe53dcLGc9yWauOjBT0rvMtCM6vNtEa1TTfISa
         68uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622251; x=1798227051;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        b=adjvY1F7/9uDxCtsRh1yh7pCq0FqanPAConRyOsd2M7eUTELYpGeQdNdNjkIayES2u
         RC1n0N1/7TE9ohrtvEikXaySj0BvbL+UDSHPJveNsodEBg/o39AvPK2US6MVkVX5VMNT
         PVGXwT5ZmOEsDG5Zi59ye+fmLQnZDS+uk9hNDp1idBfJaG+C2NtvxRhL1RhkJtyf+SfZ
         qIN9PhHn+9zptZyw36Bimun5qPFD+u2rswNTPd0fqY0d1S7kXryLEXo0HgnqNZt9+UF1
         WGAhBmdULuTlUKYR8Z0i/gUyaNQCPP8mZAKXQzT6T1LwDm7LiHqn+cVpathNxgcqf+xX
         IIdA==
X-Forwarded-Encrypted: i=1; AL+hErHSl0fllMeBbc7o7P4WZcslRORKX8+D5ptWV0YJ2saL4nXnkk+s1zynJjd3tzx2B/d/AQkYMilefBJ9k/Ml@vger.kernel.org
X-Gm-Message-State: AB4q+uFMKz5ksJraKFUJgSm0spEG3ZupQ/Q+rkLAy17RcnPT7HKR2DH5
	CdiNp3Pd65QiOUTSlngeu6AkIchop438mIAzBgYkKgl8JUofxqa1GQCzX5kes1ozOyhZ342Chv8
	aEnimaef6k0xBrO1BLHBjoHJ/hyhLBf0UF8dusgVsE5fqv7m4Nw4ce6oS2aUoUgRFigKRkbHYdL
	DxZQmwG2TiQsKvtDMCn6uwncvGtp+razRzHqf4VcqYjQ==
X-Gm-Gg: AZFdTZdXzxB/5PwOdFZGYnnaHwMhc5JTgwavFNZ8D8XGtmTE/JPf8Lp2fP5WU/xTqrv
	SvpxuENfqCYtHt8QkMmmnKlfgIFLp2MIcKABRS7YUf8Ac5+W8nB/PJvHCL/RrJ8LShtV/ITohMI
	KhcuwF3x9AQBo0H3ry2tLuDoy+LKK0VJhtO4sW2XLaOrAtZnG1eJ2wVjtDHXpt+FxPkmkWHbQ+V
	s2v0MzhjIc34hZqk0bHnj5soCB/W5EwnOcomD9IkhBCnn9tWqNXydDqc0KpHzl1ScyNlR1F0T8V
	vT279frgjBeZ51DY
X-Received: by 2002:a05:690e:12c8:b0:67d:b729:eee6 with SMTP id 956f58d0204a3-680cfa114bfmr1598183d50.85.1797622251318;
        Fri, 18 Dec 2026 11:30:51 -0800 (PST)
X-Received: by 2002:a05:690e:12c8:b0:67d:b729:eee6 with SMTP id
 956f58d0204a3-680cfa114bfmr1598150d50.85.1797622250835; Fri, 18 Dec 2026
 11:30:50 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
In-Reply-To: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Fri, 18 Dec 2026 20:30:39 +0100
X-Gm-Features: Aa3M54rJYhleo8EWxRed_i2czOv8tH63anBCx6wiSivXpcEvH6vsGhu47Vo4jPk
Message-ID: <CAHc6FU6VwsWZdLQ5rUqD7Y3hs9wLMTkYu4wLywTDcAHDcT7zqQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] iomap, ext4: avoid unnecessary writeback on punch hole
To: Christian Brauner <brauner@kernel.org>
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, hch@infradead.org, yizhang089@gmail.com, 
	chengzhihao1@huawei.com, yangerkun@huawei.com, yukuai@fnnas.com
Content-Type: text/plain; charset="UTF-8"

Christian,

On Wed, 16 Dec 2026 at 11:50, Zhang Yi <yi.zhang@huaweicloud.com> wrote:
> From: Zhang Yi <yi.zhang@huawei.com>
>
> Andreas Gruenbacher reported a concern that ext4's iomap writeback path
> can race with a partial folio punch hole and corrupt data.
>
> When the block size is smaller than the folio size, punching a hole
> that partially covers an already dirty folio first invalidates the
> partial folio and then removes the file system mapping and frees the
> blocks. However, the folio may not have an iomap_folio_state (ifs)
> attached, for example when it was dirtied by a buffered write that
> covered the whole folio. In that case iomap_invalidate_folio() cannot
> clear the dirty state of the sub-blocks in the partial folio, so
> writeback can submit I/O for the blocks that are about to be freed. If
> those blocks are freed and reallocated to another inode before the I/O
> completes, the writeback silently corrupts the data of the other file.
>
> This issue does not actually happen at the moment because of the
> workaround I posted in '3c612a5720942 ("ext4: drain writeback before
> removing extents on the iomap path")', which drains writeback before
> punch hole frees the blocks.
>
> However, after discussion, we think it is better to create the ifs on
> demand in iomap_invalidate_folio() so that the ifs is guaranteed
> to exist when a partial folio is invalidated. Then
> truncate_pagecache_range() clears the ifs dirty bits under the folio
> lock, which is mutually exclusive with writeback, so ext4 can then keep
> its previous behavior (before the iomap conversion) and stop doing
> unnecessary writeback of the data that is about to be punched during
> punch hole.
>
> One thing to note is that for a dirty folio without private data,
> folio_needs_release() is false, so truncate_inode_partial_folio() does
> not call ->invalidate_folio() at all. The ext4 mapping that uses the
> iomap buffered path therefore needs AS_RELEASE_ALWAYS so that
> iomap_invalidate_folio() is reached for such folios.
>
> - Patch 1 makes iomap_invalidate_folio() materialize the ifs for a dirty
>   folio before clearing the invalidated range.
> - Patch 2 sets AS_RELEASE_ALWAYS on ext4 mappings that use the iomap
>   buffered I/O path, and clears the flag again when the inode leaves
>   that path.
> - Patch 3 drops the punch hole writeback drain workaround from ext4.
>
> Thanks,
> Yi.
>
> Zhang Yi (3):
>   iomap: materialize ifs when partially invalidating a dirty folio
>   ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
>   ext4: drop the punch hole writeback drain on the iomap path
>
>  fs/ext4/inode.c        | 22 ++++++++++++++--------
>  fs/iomap/buffered-io.c |  7 +++++--
>  2 files changed, 19 insertions(+), 10 deletions(-)

can this patch set go on a branch of yours for 7.6?

Thanks,
Andreas
