Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628343;
	b=Lxi07dYp4qqAgEWW6Vsfwklc8OyOxjav3QN+Tl4TMPVRhE0h4/aLebVeZLK+TsU+7oyX
	 SNHLdfNWDfmzG2qiq+Bg5EVj8ff1DRnPVyeZSmy5+cd9la62rbepqDDMybfRSqQMXsrIM
	 G6CM2d4XdQJQmN6206SMN3Td07x6H7n4FKqqBhgBg2soVvtHuxETpsWhwuWOm/gFhtG1H
	 sxBSMfMGn41212hhWxny+h/tub2cgJt97PfHp3eHW+o78u5X+H3PHYIu3jS2blowhQzmT
	 qtnhUzcE8CCFmaP9aEgDfIVEeCZod/10HB0EQ3mkFRYmuchpVscRN2VFB4jcksIEhoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=qcqOTXzcqZnVam9A0ok1D+Rtrgb2Gq6RY83KeMLSw8EyZnmizh3TjEjncjPEiVq9ay9k
	 zJEz170pQnI0gJu7DLNNebozIkzHHt2lDCVlL9hMslwyY3yZtRjWLsDZitjxtdez88RnU
	 DJ8QFMhPiHx5Wn7Y5T+ejGpX8rsbdJrFwPrsgcEMXIU3rGIwzeDRXb/S7axVm5d5t1ZLE
	 XlMyqkc4TeRxdHKh6zWrwqd3yIdFXRZUeaDGlV3Ge4yM58FzkRjuT+NnQ0YsIuNk9+bhA
	 IOTN8Bdg3eiBG5EJrWlKeZYjwCD2jMFfIAuG6tL4rNRru0VUeE8MgMna/0YgGQ/NH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C65606A338
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 21:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C65606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso422478666b.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 13:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628341; x=1798233141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=LtTmG+gN4qspf3kQmYaMDRL2boWD0DxBF6sIkCx8vukyrDBzk2aRYUePfhddnEJGO3
         w8FYONU1M8MmmDy+k2Ewqh9KtfesKc0D9xUrD0tt4hedr7eZzU0wtd+CBQFrCBW3tGP9
         ng127MP0TUl0fWaH8Hlf4FljX/odGt2gusO6I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628341; x=1798233141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=y3kEkc3njRL8o375+1I6V+I51DYm6b9r9v/014rCjsnGh4WHHFhd/23RzsGLu8DmHZ
         Ylo7zNIIYnN7I40CS1I82PY8PPwePtGtbawHcBb3j3Li/HqcGEw8wHhO2+Pj+5Frj526
         RN281JTZUQy3AHTLZc5uMM2QU7/E0ejgTf+Oqw+U8iSn83WVaDebtVot6tT+gB/yybzb
         mergU3oLFsFAg1SjDVB94YXWRwcX7NULmcgemC3zVg1swM9Gjvvgs+RHVnGsGrEv1Cyw
         UwwwmM/US/xw7zgDn11gc9Uyyio36BN1TMnnTM8Eheyy2i6ggivGEngMZEUPvxTgQXKj
         RwRA==
X-Gm-Message-State: AB4q+uGBhKXSGexAS2GplBSMckr+0WCdr1418J7I4NePP3o1cfg7uohx
	mpXljaNfuHIkz3/0NEKY/3QLbymHnb9d8d2d+nkM802clXpksjwki5wwFBV8VVeyJnsc/QTEFV/
	E9XJs7ho=
X-Gm-Gg: AZFdTZcz+czN8jxI+uMGTikjTU9pAiBmL8VdrBHjRb5iVezv7f1qcl86xA0AkbfEzhR
	4mrgteG+TAG/t5R6P5HDnSGyGOB70/65VNKD/F6LNRsTRV3JuyY+blhItASFCXcQBQZzvT6qvsG
	laatsOjSnDisjXlGrKQiF1Gi1iOGouyOT76r35EEkGlSeqAJr27QScB0zGMxVPoewwDtjK5DFnb
	dSOMjZlrL00to9H/ihvkhQg+I1+WLRxcc1eWmrw2snQ5d8IN8ff5ITuy/xW1vkxonP9Dm2KJR8Y
	kQI5Wwo+BG4/YsCV44KIrN66izAiPvi+GDyl0ltSS0t/vNBkekjYPTFz+mewFuAXm4cxgnpqfZW
	SHDp87Rj1dTBhHCZKf0JROQAneyIEL5HbiVUA2vTQZYrO8q9NwReoeU6CcHTX1HasK+7XZ1ETJj
	vdyEvxVTG7to4rYMU5qKloZ8coLJqtuaoaTsERZsLwskVoBc9Y2Fx4mJrnm8E0MwkClAdamyqDz
	aR2NbUGAe59XxnnlAtiTOJ6YPGDCsFmpmTOhELGkNvD+ksUfql8ElZfe0SyBJOoEZ3OCozS+N5s
	pvLU/sXhD6KyBY0HL7XwDif1MAHG1r+xf/EowV+SptI/b09rIhtJNqi8nnrdQmdodp7o8/d7XRh
	OB8P9Le1/4J72zcqWNOalOqsUuEjyFMdZrMvpVcrU6OgTkA==
X-Received: by 2002:a17:907:72c8:b0:c52:7182:a6ed with SMTP id a640c23a62f3a-c56a36eaab3mr528988566b.30.1797628341529;
        Fri, 18 Dec 2026 13:12:21 -0800 (PST)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com. [209.85.208.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm288053966b.83.2026.12.18.13.12.20
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3053921a12.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 13:12:20 -0800 (PST)
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus
