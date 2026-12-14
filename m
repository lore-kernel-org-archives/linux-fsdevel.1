Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291379;
	b=Qln09PG4ST+Mei1lDKKq+glpNKyJIvFxZYJmeXjPzLArl1MLr1fEmV1T0Nbk546EwpuM
	 sUb1Z3tMdxgdshnPj/6UF49hnMSJbWhvYooxYosy6Fbc+CkegkCFJoW+NPpElxW2jDZoH
	 SgKAphbWobLL8ZHH59hHl1ITcIgsErpmcJxDiomELNbFCzKI9BUL59q7pdsRukVNd3Abs
	 hblF6s8a4mhRdzt3x1q+tJHiEJv+h1kxsiSjtr0/DHalV3UF7+gm21w0MRmEPtS8ER0oA
	 JGaST75s+yluXvMT9omaI89zttshoLOf0JHCbZ3ouLYms5FUZOQC4T9Xw6Jti93z/cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
	b=rcBHj8IUuPlOLLPR5u6vZQUxh6JJu6KrjQ9vzLSe4Gv8lqY6ecfZwiAON9Px2d4o1J4W
	 YkeA14OoS/fm+oFQUKqfprsftq/c74XSfjJ9GjPZUhHAfzMMc5ZpWJC8vsIEA/z+zIilZ
	 UXq0MON8c67X8yS59hhGOlO/zbxroqslVpnzh+a4R2SBKkiyeEoXi6N0F2nWa4JscqHn9
	 7I3i5TZCR7TsFSM4ssVnLjLHU7rottrLIbf5RZTJsRdBJN60d0vhDxsEHFLfQzXsJQura
	 qkzgThrCD3w6602mvXLtChxzEHZPTS+P1Eyzg1doe7dh7w2pYb/w6WvR8IaC2LXIZQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=cWohGFhS;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EA8606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 23:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43EA8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=cWohGFhS
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c530a7692bcso24824466b.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 15:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797291377; x=1797896177; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=cWohGFhSyHPxM+13lr0ppMA522H3w0vhb/sap819K/eMrU/wiwUSaxQ9g+eIInLwzw
         C3b5jZlUmw73+k83JhMCdFj1wsHroh7TGu0zUkh2s583DibDxw/RSUneLP0QdsxL6fkF
         kBns4/x9rlGSbNo1mzhw5TIB6x9OuLrP+qP0s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291377; x=1797896177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qq26lLNci+pKOALdj0/Q6cJ/U8AsBOFOH9tbK+lN/Uc=;
        b=jx4vIwiLR2vYoznXQ7DbVqqIu2h0bavwn1+HK2eDhumn8dJP3fNZYZ3AeKaaAdBwxY
         /CjGl2CkUCiRZMG6CXr+Ab9gDElDYKTyqDA/SIVxiJd9jA3UurA0IKPk/uTuoj4my3jW
         tVsPlZ+1R8T1fh0UJFPE5yNplI0BDoUPv05axw+I53X5zLH0YnRGNt24iVrGekx5+0NP
         KtJBHtDVSbkzPqoMntSNmpt1LVdbCl/l8lgGZMi1fuMMSfGQfpIEB4hPn/B+LBR8IASx
         GiyCvV4/Nz+6kdOjAG6wmSVXBg5kqusbvIku+NvWffsUbt2/4ZKLbQkIJhAiyOUw6uVK
         nJog==
X-Forwarded-Encrypted: i=1; AL+hErGqPzOFGz9LseGhl9sSeau5mvQWG4NjOtCPhAolDdemdp5NV8NDCHQLVk25jPs52Q65I02DF/BfYk+6fZPc@vger.kernel.org
X-Gm-Message-State: APuU4Z9+sC/JEqcuuHw6Vs8B5k+SV1zRX+TiTg20VDQPferHihEVYQY/
	Zl6tr9NG0Rf3pLKIyDKK0djTlTa6yvG5sRDG1nPgLp9xcrI/+ZExk30Li7G8FtjaNbPZoscgjB0
	NSXkZXZo=
X-Gm-Gg: AZFdTZfUvG+MVQnQRivTum0TNGmFybaUNHW2YeZ3OgpzM+1Q8jsxOlzXUSCxxZw4g6W
	h+PAJYPNL3jRIZrxX5xMdMHLv6De4pGesWDu7yqlbnNRBq8wq9zlIJn+Qiru/oFLPgIx5486HJK
	XhF0GRRBIVCM8f1JdzR4P1e1m8qU20qS3OJ2dhJiF20+XO/S5wOhgLSKOFF1e0GdJJU5WyoZsLm
	r0cnk2JjrIj38NUflid4s3Z15xD8B1X2QTjUizprOZ7a9x0Vcs5+2NvOYVnl5Tp+gRzq3FE6qD9
	KXNuF4klksDsq+yjFA+G+OCyoi2fF0DXsp5L6bWTw+xOmReER5GkmyTt+uciz3ZQ29ctu3mQ6/q
	ygoigGYzMHVlTaKc9eaUNwcLrJxmUtKa1jHqml9/7+Xef2b4CXGPuOaXWkN7iVZw/TOinHKJ1c6
	kbJ7Cht8dbX/CnynzY2wUEDYGFGWb+Bt6rJi/IrvRWocEdfRRAXPo8YfFWHnB73UAZgCdX37qfp
	augfEBe3S6PhMfxbEGJTp9RELWIzLkz8j+yirzoQu3/j1co6Hcfim7VvcnRmQpQiSjIFMmCxHac
	LIWVLdt+6K5czGDJgbB+/vQPtnispPNVPFZsIvlPbN8ush4VWExPRGZbT7VnkjMZ0xki7HdXBZM
	aaLw=
X-Received: by 2002:a17:907:9447:b0:c52:5f1c:b3d5 with SMTP id a640c23a62f3a-c55f3b4e768mr533029466b.30.1797291376671;
        Mon, 14 Dec 2026 15:36:16 -0800 (PST)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com. [209.85.218.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c564f3032e4sm8729166b.4.2026.12.14.15.36.16
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 15:36:16 -0800 (PST)
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55b2b09e44so28355766b.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 15:36:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH+fwBgOr/Mn613/r35G6N9PddBrK8arAguS/MaN+XFMikVWPCPHofn3//V9yOQ+ZgM++BMzHM7PyangCsc@vger.kernel.org
X-Received: by 2002:a17:907:c392:b0:c52:4d8d:cdd1 with SMTP id
 a640c23a62f3a-c55f3bf0a9fmr496807466b.41.1797291376379; Mon, 14 Dec 2026
 15:36:16 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner> <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner> <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
In-Reply-To: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 15:36:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
X-Gm-Features: Aa3M54qpbs1webEZzH5IISlVBtbSDN59LiXXrckdiqlWO_BGwyIhZG14B2qVPrk
Message-ID: <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 15:13, Christian Brauner <brauner@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> > Look what it also points out based on reading your notes:
> >
> >  - exec_update_lock: proc_ns_readlink() copies the name out with
> > readlink_copy() while holding the target's exec_update_lock. name[] is
> > already a stack buffer, so the fix is to move one line after
> > up_read(). Christian's planned lockdep marking of this lock would
>
> I already fixed that.

Yeah, the point was not that it was a bug - the point was that the
tool ended up able to flag it.

All without running any kernel, and without any lockdep hackery.

              Linus
