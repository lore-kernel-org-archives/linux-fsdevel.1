Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840022;
	b=sMNJkPr833VT5J7u2YjgFRdEfZF5WawKi/ila+asdQuP23F7hlaHxTmPIh/6/3lpTwZm
	 idwofh9pQ6LIl04naZ3BTVUZDaZkCO/kObqdN/A0AOC2CgLYTZSiK/BfP9HRYF6d3isnJ
	 dCPw+3g9zs213/nTsIJ8ejJfR9SjPsHTRwHNEaEY5LKQp4clw6Q1HFtbg0+C3XNatnczj
	 3Q5jGds4eVZPWD9ooYpIVrZVXTQcLpG9A3x+epGMZEUxjct2/60M5Ks/iUylixSQWl3f0
	 Fso4P4VJ/BPMlnlAxIPgi451KL3etrU27idcHtkFMpNXsZODJ0zyFXqu1cjQ+DAbJpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840022;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
	b=tuuSI4DpjV1zOCV+cdp3wlL3kvBG9wpPTpK+1Vg8ks025xrIU4ofixvwgJ7BYbmSl/vY
	 xO4T+YohZALNxStin/cPR7p1FY84URqFZyw0Aa7TsYU34vBX4xoteqGwhQfX9ESjauQOn
	 CNnJhYfeXik+saVkZ0M9cKXy8iOPa4xsUAMIhBKtNkNzCvf79QVmEImLJNjtIUbymYOlQ
	 naFtz/Ug29R7muwPlL1ieYXyjgfSClvxwSdzS+I68yV7iLPGlIu9CSr7azGG5TQPBnTD2
	 fCHMGzNbyGMbW3LhO1O/Lnls4hmliuhGSjitzxpsC98fiQ/f6P+CJ0uKk5uZtKaQWWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkMAfS56;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R27YqZ2e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DD6606A335
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 08:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DD6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkMAfS56;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R27YqZ2e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797840021;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
	b=CkMAfS56QBx31jaKkT1Rkv7lkap8DRVzt6lMaWoEuGcKE4Pct7cnlZAwlYEhaQSaY2JFw1
	UiodIDBWldssD+mkQn2t/SKRxYSe3DTyjRcPU2OgKgNQG/Ow6pNm1upu1I8qb/VHx5k8Na
	LS58xd+WFbHSd3D4uI4kIHwUSggzmp0=
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-576-xpBshdx4PsWHTXcgSvIuqw-1; Mon, 21 Dec 2026 08:00:18 +0000
X-MC-Unique: xpBshdx4PsWHTXcgSvIuqw-1
X-Mimecast-MFC-AGG-ID: xpBshdx4PsWHTXcgSvIuqw_1797840018
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-680aae90c55so6425582d50.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 00:00:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797840018; cv=none;
        d=google.com; s=arc-20260327;
        b=pqyeBScgAvnw85k2faGZIKOCXyarZXQEB2HKH9svCbJPaaKX95ud0kdoDcKC8uvMXh
         an0qjPE4ibnJ/LxWOKyqy0RDZOtXT8sEAI8CVXYZVtc2tNKaiFVeT/XjGKdChm/fgqMk
         Ae1YK0SWFwd2wx4aQ6Zx4UGlvNQZk7dReyl3M+h5f3m2Eie0sF4gtGcCeBOSU8aGI3bq
         OZeDkb6ux7kAwuGMEQaWQYNI9zS5lA4dcYEDeUh4JAKKf0qZZ5m80efxrnH6hdd6THTo
         CnjVVasQ1Tfm0LMe2dJIuvkeKPHviIOGRt9YmIe9SejU/RpZOxBZCcfyc8ggH2yKPRCZ
         iKAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        fh=Lazm6EQeT2TilHaUTPK9oSo73UugXNhcdpnEUy7mbsg=;
        b=HaS3O/j57olBpvFxl5p6/isLMUW6FX8uq26dNJ49/Vy3wL9ocEgETIAYxeb7d4nwpu
         aOrgAc0wn/6MPforxAoMXKivjPnKchEu60xJSBVWLeKgmbo3eUTgWscAqGLQTn2H/zVH
         BowxmDv4+obSm7rL/SICxzedeWN6iHX7WW1LZk+CZKabl24q3mARvhA+59nlTpQfZJlK
         ynnS1Yxa5DwJxbbuNTHC/HXKYblEPdK18U7eTZiU1UhZH//Y/KBEfYURc2hWjqew46qb
         O+srzzDbP1nhGlekMh/iyAhcbJ8wjgHWmbKZZWKZ/IX//OVRuoQg0XIcACcXa8iP45wU
         iR7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797840018; x=1798444818; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        b=R27YqZ2eVFm06KWF78aKG7NpSwHjeKQsRdep1coqIw2YzO9JVDpuT/ICaG5Ii7FHV3
         43SX8A4lgULJpAy2bP61hgMttxftfKMAsea09vwclrpQ24uTZcksCBeQdurHDMJsSdM5
         cPVifSi8sl1U5woHZREztLIwqk2sMatcukZCalCFeoZapdYj2LG3Z0Bfr/PCBhMhOi+r
         tEp9fXYZetvq3K9WgBuxbOPbK2S4dmCK6JRnRemUwHp81RwywSzJhXaowy6Fv++kZjR1
         SFb4b4Kpi5gGWmqtR+zG+fY7QoHCXPXbLSGNQdd6ERJr27JDuAHcWYuoGAPSxuqqz9wj
         uyUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840018; x=1798444818;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        b=z0L4IuLcNqP9pu3BE2zzzfplp8xwL3/4RYvR5N/6oxPR3lduwxa3XgTLWlfTYvwY6Y
         ZUzzVmr8n9wrWHvWcG1sRAXesOPNaDIhKYi2hXGV+jMF9ymGVFNLQDZ6NqhqCmbh3hN4
         WtbQrXcpErrd47B9WyOi7bxGIZsSR3FBl9IcKcvAU2SQ3175AjPsp4Qv69aaTA+iXs7l
         //WdIO97fhXb32SodgZyzlojPXU0zjjtbI5qp0OBNc7o7/V1cZdFBjWxc5SkjFrf1MVo
         3QHket0hcbWx8wmsSQXghZhMdQ0pJtGMzgFJvOafKJ3AigSJE2k1Nufi6cV1x/xyfuUx
         6Ovw==
X-Forwarded-Encrypted: i=1; AL+hErGGHI+xwlmWZGP2Ani0J/aM1pSUJirhu1FU5XIcOcYjK1KdQHEwVBPw2/OgwPTCvfWmf49mNAk+kEezxvUo@vger.kernel.org
X-Gm-Message-State: AB4q+uH+jyBpfzaZKzDhCpllCtpXvKl7wEcOhh2PY9NQ9gtqyhe9YOaN
	cGyDu1sYj2pL/kFaBqPzNASxp/dt7tJiEMfBVsfcIsyBM6UOJpqGHpfjlNB8etfqkO7VEL5TOLW
	pL/RGHfAtfOeX/W5yM4Dy2XzIvg3fW2JE/YXs12GyUdTuwyzC4HgKn3JvlfLPSp/06rMQpNkzFP
	OmakOoZDo+pBqIBgDTFigLdtGipBMg7jGhreNSWDQAMw==
X-Gm-Gg: AZFdTZcWUTbug8W0wqXewh8chiCgrIm2rRzTqaWq0JaWTp9rDBzNKnbyPWv5q26PcV4
	Wfj35dKACJ1T3tIUnqIZMcXnC7HosV6NxWMtb35i/AWfkOM8Kb9Ksur8lro6s/601eWgXp9RPXk
	ioDrNzSgNCHUZhFaPXJXXk86NJd0IaiF4QP7heB2nNhKHX7lyo+fWGYw+J+05jM390xZRl60SFY
	1/qOKVxon7CUX3UDBroGlSrYRK2Q5y+r8cJvGuhtOltO4q/91/qbSmmC41SIuk56zQAIl0BbsG3
	Zb+cR1imHPgvIVel
X-Received: by 2002:a05:690e:4882:20b0:67e:599:a710 with SMTP id 956f58d0204a3-681d97263bamr1429841d50.10.1797840017984;
        Mon, 21 Dec 2026 00:00:17 -0800 (PST)
X-Received: by 2002:a05:690e:4882:20b0:67e:599:a710 with SMTP id
 956f58d0204a3-681d97263bamr1429834d50.10.1797840017412; Mon, 21 Dec 2026
 00:00:17 -0800 (PST)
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
 <20261216103911.3301249-3-yi.zhang@huaweicloud.com> <ayjMBh8kQxruweoW@infradead.org>
In-Reply-To: <ayjMBh8kQxruweoW@infradead.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 21 Dec 2026 09:00:06 +0100
X-Gm-Features: Aa3M54p7u-KFEogWSewpdTrV66lFHJKW366YQiikAbOn1U7-hLUh9pyQwO1NtCE
Message-ID: <CAHc6FU5tRze4srinrTqqqQM1426ae7Dk5n91g7G6LB-mdt=5UA@mail.gmail.com>
Subject: Re: [PATCH 2/3] ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
To: Christoph Hellwig <hch@infradead.org>
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, brauner@kernel.org, yi.zhang@huawei.com, 
	yizhang089@gmail.com, chengzhihao1@huawei.com, yangerkun@huawei.com, 
	yukuai@fnnas.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 07:49, Christoph Hellwig <hch@infradead.org> wrote:
> On Wed, Dec 16, 2026 at 06:39:10PM +0800, Zhang Yi wrote:
> > From: Zhang Yi <yi.zhang@huawei.com>
> >
> > iomap can now materialize the ifs when partially invalidating a dirty
> > folio, but a folio without private data is skipped by
> > truncate_inode_partial_folio() before ->invalidate_folio() is called.
> >
> > Set AS_RELEASE_ALWAYS on mappings that use the iomap buffered I/O path
> > so that iomap_invalidate_folio() is invoked and can clear the invalidated
> > range. Clear the flag in ext4_disable_buffered_iomap() when the inode
> > leaves the iomap path.

gfs2 will need pretty much the same change.

> Should we do this for all iomap users and have a clearly documented
> helper for that?

I guess xfs doesn't really need this, so it may not want to pay the
extra overhead.

A helper would be nice; it would allow us to document this corner case
in one place.

> (or even better do it implicitly, but I can't think of a good place for that)

I don't see how, and without implicit clearing, we would be left with
some awkward code.

> > dirty and calls ifs_free() otherwise. One side effect is that a dirty
> > folio without an ifs can therefore no longer be split, though this is
> > also consistent with the traditional buffer_head path, so it should not
> > be much of a problem.
>
> This is a bit annoying.  Where in the MM is this encoded?  Can we come
> up with a way to not prevent this?

Thanks,
Andreas
