Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937592;
	b=oKlFHkITlAAQWUL7nNiVXE0AtQW7e2JaBnBjjkoFf88kpzY+RgdffHI/JSe2/Hoh/DBA
	 ziXKjeZefP8pdwa8UbWs5oaGACOkiYzPj9PzfHXYXsFItDSLYYmskTZ1f0uTauYz5K/z1
	 RmnehhPptRY8+CrBfspjfNsoN3cgdVxuuse9zzvLMofOg+O8KAAYHZ1M/i+T9SIkGAflN
	 oslQoTjv3zapRH4qdGZfcCiNPJgK4slc8br8BCsPY+Tq7lV58u5viLl4tVhe9SDxl17c/
	 w5aEVza1cel3dQaFHZBHN7IBwOD4XgJjCQ1RZL7x2naPVyLBi780acSY5hDdT4fzRDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
	b=J2tE2i0Zoq4AlK5UlvgLy0AQaZqoVcgrNvU9CFMd98fkTg746gR5GatDkDfhKsTuiyQp
	 zrRneqT2HvFmMdKxOAIAoLH/KeJbFPt37QfI6efDVsOjrpPCQbUO4bm2qEQZfnGpl/X05
	 MA3VGWK1cCemdK/j+pKKX3/10MeeSUDDcJr80ZDuo2P8ZDNyV91j+adpE8KB6A+Z4ju2j
	 ZvUPx4tMxC03X0E1PgKc3oq4J1qV/7YBNXp4iUgK/KNCs3gJyEE9H9gC2bNMSDaZfhTmi
	 av+heJZ1bLu8Hh1s+jeYUd1D0SX71FLOkS+0XKm6HdyFRLQHfUik7JQ1DXPWT9xkatQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9162E606A32D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 21:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9162E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XQZL3EOw
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so450835e9.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 13:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937591; cv=none;
        d=google.com; s=arc-20260327;
        b=dMH/+Nn1/vV1zpgrnkGSY09MVpTYFdk2Gp8Ey7EUU30HBqS7/HUxZRCjnVWe0uCU5P
         u1YMo8lX9kSgH6gUt7MDcZoYQDF7e8n34gpIwI3605zfiQol3WhxPEi+VvZ04PVtxVBS
         uNg3ukreNNGcgupvFhEGuQ4jltgXbnLqsjbrYj6bslqyuydytLcPi/gXVvbcENQ52hk0
         vRZDURQq/AOY+4FsFRhuW+lwmn37QPgfRdEHkK+EXFuMQtRuXHZ1mote7EMHYxjKjZkz
         HH67ha5Hzz9hwXRR0wwA8clS8uI+TKimXhcSfN5iFOLBgt5VLr+Z6Ux/ymVaVcuaQtq+
         swyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        fh=T6u23apVB270PVgLpFBZanyttpx5ENhppKuFBsK8TGc=;
        b=DU1oIG2pjt8s5ECVycGn88TYfMp2ddtCyNxXxhzLOHGL1dA6oZyd58BvM112Q+mIIV
         4vDtsPE2/4tM79adlLgNXO8YArsdv5GLTRHBWkYWwchgqY+mfVJDoHz7YTqBLuvbgOGk
         Z7ypfKf5FnMuMLEwkTFuwLdcoaTNE0IDLOep6xTWuiQ8Kv0Ar4nNLozo7D/QUEVWLOWU
         b3pZ6PUTUm8CPIlumNEBhEvS4yrtZkAognvu56bMpFX3vwQ7DhJ896Zo59bdLt6s/1IA
         4ZVpHNYRo2Fj+A0dCkdnIT5Mt3D/loqBFyMyEl/wJFTlw4mDqb1Q3Vi0AM4HYrq4Slqh
         KzoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796937591; x=1797542391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=XQZL3EOwN1ysXu9Qt3oyr8vSzTMAQVLn7QSwrvwjlOSVqFd1poF3ozn4MavMvz3ZoJ
         0EsXiF/mC5gt2Sp5TIqOU4oBfS7w5gixjtwzeAM3s8xKQA3tZlhxv5JkAvQl/g5cSkeg
         3shyR5zaOPH6LKpYdp/egAIUNDhFQX2Se3+rrFccXCp9Nmod5/bUT0TSRdppi3MGwBlO
         6SpWhkbArmLYr6fX1xYCBUbtm3yZd0AGqlIvTG677LHZQmQOAJ2DP0e/qIWnrtgKRS5n
         GDKcwdPx6+RmX/S8TBcvte1UQ9NoseSb6+5ewYunQ8ox31f2WpiS6s2yOOjPAEaRq9gE
         SrnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937591; x=1797542391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=xtA36PubHiXv7IaszNKuyecvvmJIuPl/ptb6Zz6lVUrwOmyNAFJthird+3JOLiMcIb
         7eN5Ja5o8csGgdJ6O90oh95KCxJX8pEtUhYQTy9oE7Y7p5zkTYqSDKqQr9JdgBAPOwLl
         axQV4DLFMVvUe4/JaC2QjGDKpZaT4SId1/lpSptVfe2vktmFFZpeT42HWJP7BvUuMvQT
         RWQUCFwzI9JLfeduoe/wb+yPRdSt6//IiQsXGQKZGyk19Vk3blrVhL7qQYITam2P0D47
         Te9IfTqgY/AL3bVB8FbVrATAMsSGHxdwNxrJtQ3Gh+BilXlFd1ET214oQ6V9aYyY+Ng3
         86Mw==
X-Forwarded-Encrypted: i=1; AL+hErEOrsw18cbSFQIHvH5spIitkrS2IxFgnPhWEJ9Sl9h3Mz2Jlh6ird0id9ShpOa7RbDP0XWTVVUz0XIFWtYE@vger.kernel.org
X-Gm-Message-State: APuU4Z/qOxJgNV7Z8LWv1oK5U8fbyXdV7QmHQzmm2bVGTreRYBaVLPec
	7ln7hXMeLnZ3U4Ii8OHY/3LoIVSJXNyWmMIo4PfDISR5KffIO3MfWmsGJ/O3tG0aL2Tk6tGEVoh
	QBphNtWt9NFwd2OZs67d7CpYCyvlxXQkd60UDgSw=
X-Gm-Gg: AZFdTZeuOx89HRWuxZ2euREOjDdmH0zjhNBwV2ETVV9DsqpaeebnfCN1RzQk72fHIYV
	tey1n/0kzz/iTmzW/9ygwaZjDdWQFIA8F54YGGKVxzcsydJEAdRobJn5hShJCQnxAwK2q0puzfj
	vrK1uwZD0PmOGQiXY4d71Pwjfc+fyTFbIWq29DBnQWrvkNYtckmoR5/AKJ7Kn10tUPmEh8ZleNJ
	nPeiiPDP4N2wEw4KoxrwsZgJcdCY9ZOSk5/+19Q2Qqd2noNhYyV+q4W2Fi7Uts0YL4ASi/6xgQO
	TVK/iPiCnoXp7MwkT52CyOH8lcHQONnhh1v6ppeWCVOOGqrDeSXnP1FIBR7abxpkMrnJaZ3v6l6
	NPOmDD73SNulyb2i4QsnQIxJZz3izZyIkFKqJ0QCqiV9tKD/pTnyzzH93wNmd1MmYBjTHlzVi1W
	fdDx65PXsbZ7M/C766cmfI5fMFINA38LBnnffXRAoeS2Do/ti7qdTlp2GncBpwTPXJ+ifZPNW8b
	Yn/WRAX+SlKmQ3iRcblFXtkePr5zFJlrIYmObGb8teu+/Vl2CcqEVL13SWC44uY1U1s9e0Amx0=
X-Received: by 2002:a05:600c:4e8c:b0:4bc:2633:65a7 with SMTP id
 5b1f17b1804b1-4bc279fdd3amr11000565e9.7.1796937590409; Thu, 10 Dec 2026
 13:19:50 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org> <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
 <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
In-Reply-To: <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
From: John Stultz <jstultz@google.com>
Date: Thu, 10 Dec 2026 13:19:38 -0800
X-Gm-Features: Aa3M54qRPIYIu7CCymqXbUPG3MIA5Mv4VkGdTywOCwmiVFHqvLKnd4ULa8FFjWY
Message-ID: <CANDhNCqB2dmF4sHE1gY3peFVUBJwQ_ed6NpJy9p1BgiLTA=6Ww@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, 
	kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, 
	hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, cgroups@vger.kernel.org, minchan@kernel.org, 
	raging@google.com, ishitatsuyuki@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:51=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
> On 26/12/09 12:56PM, John Stultz wrote:
> > This may be a little more complex for applications to utilize. As it
> > seems to require them to always have an async design around the task
> > being stopped on a fault (potentially even after UNFREE was called)
> > and having the userfautltd thread to id the buffer and do the re-fill
> > (or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).
> >
> > So I wonder if it might still be useful to have some return value from
> > MADV_UNFREE to signal pages had been discarded?
>
> I don't think this is too difficult to add.
>
> ...but the migration of entires will delay the call return.

Not sure I'm following this bit, I assume it's the cost of actually
evaluating whether each entry is still there or not when marking
UNFREE?
I'll let others with better context comment if that's a problem, but I
suspect its not a major dealbreaker as the old volatile ranges had to
do a similar iterating over the range.

>
> And never written pages would be reported as a lost page (does it
> matter?)

I don't think so, you have to re-fill either way (or intentionally get
zeroed pages).

thanks again!
-john
