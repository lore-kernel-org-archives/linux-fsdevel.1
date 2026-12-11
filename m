Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947565;
	b=kU+I3ufHPUuxd2nS2pUGKAVT/MRK4jeLClFheps55hLw0PFgKBICza69JJyb7dpnIPMo
	 M4WRs5gXugmBFXGzrIisuqp8jZdvsKqp1e7esMgpOPP5ymKr8MJLoyqXDJouHxPczm+yR
	 P/+JGf4cSsZaRsCQ3AtsiF5s71xJzMYty9DI1SHIHzRnL3wUKi496VVpoWvRVLnT2nd94
	 nQlnFXzUXKraeSWH+qEwp7XR7cfo5RVjCfo4UnsicSMz8rG67qZIacXmxxKvMENzaNB0E
	 5qJm756hDaZLNQau2O67rvIEiq7eoLkbLsY+zyG7OjAdG+Zk7W0pti1plGzCJAeevsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uIDHwiIc1WUILcIDMHc88UOdIbi9UbkPKoLiOEVQMdA=;
	b=Vc4bIcOTlwTta8FN3jFmKRfXXH695vV+BVG8J4AXnMUnu1XtB3QED/1q3I6z2ZVS0bt2
	 XCX0osT8hExxSatYkaSJeLuZNGNRFS08k9cuiLS+FBmCXhCcBWxjBjK9xXTS836imw3kX
	 o2LiOScc4zDIWMcO3Pz4mRbtR2HZI2gWKJ8RlHpkG9A65IqiO+AhrbdzrlglybZNm3bHg
	 InsliXEirWtFBg+qCgShW65Tndvf0/4zO2HM1XDLCRIbhwrxd6gS9z2Y/BC+zBuyVaAnY
	 6WzdRDudtwT0PloumrXNQYAqQcJeeVf32sQzztYY1AO2VuHWn+Ktfmw2ZEcOaF018FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HzXjRLjs;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8C6606A327
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 00:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C8C6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HzXjRLjs
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5552e47aaaso58838066b.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 16:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796947562; x=1797552362; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uIDHwiIc1WUILcIDMHc88UOdIbi9UbkPKoLiOEVQMdA=;
        b=HzXjRLjspvlgZ511sx+l1bfjsnF3WOtC1PjiOxC6HXQu9jUgEseuQZENofnqSMvwS5
         sOSb0gExNH4IP9g8QS3yntjsTwqk+bXscLMM2zzBtCcBFEZc9+kY6pSygZpghJdPM3c8
         QIXKvghjkOe8LMRDE/4ujwTjDj3x48425wDpU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947562; x=1797552362;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uIDHwiIc1WUILcIDMHc88UOdIbi9UbkPKoLiOEVQMdA=;
        b=uc5gm2jtM47FMMIgNHPaSsKbhfcu/3CIcFIzXvwbjQ6MhRNrCRU7mO3kzgppKiw/fv
         tx5bZIuQMl2bRqGwriQWGpaVQzw+Gbk70NgqSjJAcjrS9hot+zhHpPX5LL/wn9tlkvty
         psQcDktA0IfEOrvaK2hl1Eo4CiapAGasLwG4VqoZhyrCZ++I6ABxXikRUGyhdMTAKSSk
         dJl3TBwgopJCZ5k2fVPKL5l37evYTtneHldgosGYxbsmdFFTNTXVaLOTmvThXTGR4eRZ
         qK6C6pkutcvX0PRFT8WqZecE77WL1pMtU+CBBOK+NqXsyXrUPLHrqlCWFEKUT9ghegjN
         bIyA==
X-Forwarded-Encrypted: i=1; AL+hErEhdMQ3RNcc/58h58ygfR2AiQV+1OMVNpMcr5D2/pFeVQxNknlEOa1kbLVLbE+/QBZ4qN/u5ekTiwamaR7G@vger.kernel.org
X-Gm-Message-State: AB4q+uHsqYO8tEUr/QBvbYzjhJrHe+Li1DsRLuXuzQfZgvQ0C6mxU4PV
	z3RZe6VsXCSE/GL37RFkw04OOeaOlxbemXa0fG7umnl36uhyu4tpYobsDa027a8cwtRrw7VgR1X
	MKxhlH8o=
X-Gm-Gg: AZFdTZf+x9ZYyf5Q2REp/ku0aMOklWa933IUmOfpo2z9Va3847zdzLkexi3ge4sZD7U
	Vzus9nDRuLiWczo12GfbPaCs28Nhq+BrEelIWqH10iN4cW/O8BTfXmKuEHlx2IzKU3GWrwtIgw+
	tATMLR0mnSCFtx9Op5tWP6b2Uy14mHhalxXKzRn54++ZU7yFYRl+JIh0SyJ8xgVYFm6rifVRE1H
	Ix//iXfcGFSmQZZNcjhVsgCk4gWe+s28knWtd+BPgm7RSDlgc081wtRqy1oXAlh4zsCNkBcpXIV
	MdF68aBg2+BhxvSrQeJJHYjpvvnEmG717DZ/N94+MjcoC5Y1G7Jzhmxy1FnUUYpTPoWSM9rEe18
	4NVU2wxee0sgMzcpMTXrUTit7ZXJkiVD5VdiNwByiWZGt4L7QpYIGq3hRsciIb36gv3S9q4gBsw
	RpyJkK0NkV8jDt2da7H/IQdm/vTVgSUEiJxDGSngPbty2o+fpb42Mu+XeBlIX4YqArOWJ+qkG3X
	0ibFsQXmK6HrxtjNCvdoVX6UmVwkMhIgXUO0pSA6DKF/VDGaVRjjWPGVdkYrdlQiJYgAegDQy3H
	MPdZSNOVfXr/os/zgbby+rD4hmbAEqah0bYmIqqgfzgUnHz57nriKJq+exKzT5Ph6XMp4Qgos0J
	XESrj7qm3VOxQZFANRoesNkBt
X-Received: by 2002:a17:906:8e17:b0:c55:92a2:9136 with SMTP id a640c23a62f3a-c55d120ca94mr43684566b.37.1796947562306;
        Thu, 10 Dec 2026 16:06:02 -0800 (PST)
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com. [209.85.208.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d065687csm25609966b.1.2026.12.10.16.06.01
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:06:01 -0800 (PST)
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso376621a12.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 16:06:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEFp3OctN6lJKri6QZ9/0RWEiwNdA06Wx2g8BXB/9ZVKYAK9YlV1GvPvYjbm2eikoib7quCCGkLEk9r5ly+@vger.kernel.org
X-Received: by 2002:a05:6402:c4e2:10b0:6ba:85c8:9fd3 with SMTP id
 4fb4d7f45d1cf-6c16c9b0a1bmr401363a12.31.1796947561719; Thu, 10 Dec 2026
 16:06:01 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
 <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com> <20261211-gezweifelt-sohlen-verzogen-44326bb1c0e7@brauner>
In-Reply-To: <20261211-gezweifelt-sohlen-verzogen-44326bb1c0e7@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 10 Dec 2026 16:05:45 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg17qzmUOgMRpB=3ophGJ78eus6zENSib6351bLfJ0VJg@mail.gmail.com>
X-Gm-Features: Aa3M54rSX_S2_jEz3zZM5v33uxxujtVt_zZTUhzFEn21CcbHCMXQom3iHVHApUw
Message-ID: <CAHk-=wg17qzmUOgMRpB=3ophGJ78eus6zENSib6351bLfJ0VJg@mail.gmail.com>
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel buffer
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 15:53, Christian Brauner <brauner@kernel.org> wrote:
>
> FUSE sucks with 4k though. There's a fix I sent a while ago that makes
> FUSE less braindead in this case and massively bumps readdir perf:

Could fuse just be taught that we will call it in a loop?

IOW, maybe we could extend the context that iterate_shared takes, and
let fuse know that we'll call it for up to X bytes in a loop, even if
the *current* context buffer size is only 4k?

Maybe that's what you man with FOP_DIR_ROUNDTRIP.

           Linus
