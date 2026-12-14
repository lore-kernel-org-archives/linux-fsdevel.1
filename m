Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274774;
	b=gaJjOQfCZBTmu6VXFAjvGYyw5bXQGuj+YlXL7dxc+7CdhKONU16h82lsHfxBIVe7nnmf
	 xsPTfBG5DqGWb16EixVikm9VvzF34wYoLV/f4HQeqccNGaupvVd4TUuUJRCy8+PbfC/zl
	 tndY3yt+2npM86swsUmC890XN01YDI3vvdphJEUWMJ730IDLZREQD3dQGb3QuYEsdToVY
	 JKeBwtB8AKGZnXqQbWu16NwCz+drFBo7AJb9mOl0hnwIduoI+DNTaJWoyPMerxhg3oGG7
	 e7NUaFvnT9WFV82v70hlxOvN1+cL6e1arinAAwKeaUnhtff9DpqRGnF93CZUxi67J2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
	b=nIgGBmybCispduWXxubYjJep6ziyCrNt8GGUkqqyY0d046hw5vzf1lmuKeKlyRSpAGZw
	 BbU05hveCU04QxLmJRSNgajD9tJ4jP4mO+P6HH+xryeK/gCdwMMWA0KV9cy/Ge8LUsShq
	 QAOn7IAPUyM5UbiVldGUj+AIawBZnpTgBzSZ7Ico30bZknAcyQfuaBUSzQWHiza9uqYMh
	 wutQO/vgQEHMtKwVUP8R1O8GozaXl/QHYZsSkP0XlhzI0fSUpEWjiCQ8pOJOMHbJbwvE0
	 Z0OEaEijWSd2ShSmAJYtB6ZVK0h1IURKInPNhmRFySS+UlIUcHDtCdfn0qZ9sgy2GJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="WV/QIWYC";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E68606A322
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 18:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E68606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=WV/QIWYC
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso4617473a12.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 10:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797274771; x=1797879571; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=WV/QIWYCKhnLm8zs0WP/UI+y888/bDn8f3grgqhhK2u3AT6dcGt4go//6KdyTRRMkQ
         9LHtkFwBVKb1I8FyUw9uCTyww2TWHe28Pzh8Fwd8d1jzHHPKI3LQKLQTCFQllhBMnil1
         oxiD3xkRoQwROAmiMHSo42kHJysaVVmhZ1AWg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274771; x=1797879571;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=kJ5v0dqboz/jmGL4K/gW7WBj4flifj/2HovyCBQbl7NEXVSSIufvOAFDIalFlJovB2
         /XkHXXZeIjZIt7M1LLVXq1ozy1wBTjphgriLrcu5hrTVzKlQ3NhTaBeWq/7uL9f1LvmC
         bpHc2a0Ruk/vgCOvnTCb1Bs5laJQXQ6MQZpIEOWda4w2dAcE2GMJf3gxHRswYL1K9g76
         vksL3jHHycSH5oqX6bE3jOOESDm+Zyr1A2vQ0sqMS3GvSzqIz792SICiEAF7TGA7J0Xp
         XrWbYn6sQ6UkpJsb9glnuXeXRjbYzBp9OgU8zUtL7moaCGGtC7xqBDsGWQBdQs9iRskD
         cO6w==
X-Forwarded-Encrypted: i=1; AL+hErGyNi0+a7OuVmjkUq3i2tM1JxB2F+teRNjhiG4ISFu0GQGD3pTs1GJMrGa1aODrpyn+K2ZHf7ZPOAW4elP4@vger.kernel.org
X-Gm-Message-State: AB4q+uHW8wjOUgcSNv57ippJnj04y3/A9y0UIEf3JrUNl8+tTvJBC+iw
	bRXrfT3xqZsHvS5mTG6qDI6egnKdz/z4lHr+poQxCS7FpIR+HKt++PCF5bwn+9qHPKYKPa57A86
	O0vQuD2c=
X-Gm-Gg: AZFdTZcgVn5fZPGyjZGhOENTmPb1r3dCmyFuc1pGcl5C+wUJV8OmvLsgOu2kkXxxOcs
	vBeYfw3//8z91xG44gFDPg3/6/IQLAESvOVfPyUclIFsvyj6+rSPjdPxD6H6FCweplqrgJGYe4t
	gqpHEwL9lJXTwy5DsGquxoTZdgECKc455XI4mCXBcnmq9aGnQgPWx80gMg/heu4dqXhP6AgOZTG
	PpipKBsxyyu4CtQDp6fBt2Hwwu5blUNItS1adrGNj13G8OSsn0/j36SxoNatvhjf6mOozQX40hr
	haILM4EBXaF/8VWDmajG3OrJ8O9A9XZuzDIs0BG9VrkBISMpVJIg+9KHuaP5F1yRxKMEPQ5cXVX
	ri5YSCoyeDZ5jO1iN6hUgqzEUpE7mzEO8ifJ0U43FrfaMeuRXKiYEnmxjqZGXMPfb6pEMbDV+El
	L5tkWiwv9r/DFhJP7RDawPYgi0CWj0IBtHlb1wpsmNBWbet+qTtn41b/CGla5+0YIZnqoa9Mmbu
	mg1DOYWS7lwktkeMZ/b8Pd+eiH/JcLscc5cHazzlyw2mGPFqpYLHGTXPDXdXZx32HcX7atBJhPU
	2MRLwBSposCibVkRPAOxqysJXwdgXiMn9eliTR4phAk0PW2prUOsVtVwPeVnL2s7XIHaQ4mC/4D
	Il74=
X-Received: by 2002:a05:6402:4052:20b0:6bc:7784:9499 with SMTP id 4fb4d7f45d1cf-6c3c7511917mr3337294a12.38.1797274771459;
        Mon, 14 Dec 2026 10:59:31 -0800 (PST)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com. [209.85.218.46])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40dcfd693sm2403543a12.25.2026.12.14.10.59.31
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:59:31 -0800 (PST)
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c52748f6330so529656966b.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 10:59:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH/C95Qkgtf+IWPN0e1vpfQp9UKeXSdd9qM0MH71NGFs7/cm8+T/0jLHwi3yYtusjSW9rqtxQdEcuXESnXq@vger.kernel.org
X-Received: by 2002:a17:907:c490:b0:c51:ab6:1c73 with SMTP id
 a640c23a62f3a-c55f384cea9mr466715266b.23.1797274376076; Mon, 14 Dec 2026
 10:52:56 -0800 (PST)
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
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 10:52:39 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
X-Gm-Features: Aa3M54rod09SwOamxAWp4bzvJZxeybNbDfk6rOZy_4JsSLVgURuXPOSHPsjFtSA
Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 10:39, Christian Brauner <brauner@kernel.org> wrote:
>
> I'm not attached to how we solve this. This was the most obvious
> approach to me but I'm not a lockdep expert. So guidance welcome.

Honestly, I'd prefer something that works on a source code level
rather than with lockdep.

Don't get me wrong - lockdep has been an integral part to getting our
lock ordering working at all, but at the same time the whole "test at
runtime" has always been a source of serious holes in the coverage
because it only gets those common paths that actually get test
coverage.

So it would be really nice to have some *static* checks that don't
depend on particular hardware or configurations.

The whole "lockdep didn't know about X" is just one random example of
that kind of lack of coverage.

I wonder if we could have our automated friend simply build a full map
of "this functions XYZZY calls functions A, B and C while holdsing
locks X, Y and Z", and then just generate a complete lock map across
all architectures (and all drivers).

And then statically see "look, function Q  does a user access, and it
was called from P -> R, and P took lock X which you should *not* be
holding over a user access".

It wouldn't have to cover all locks - you wanted to mark the
particular locks you wanted checked anyway.

Hmm? Wouldn't it be nice to also catch those random ioctl calls that
nobody actually tests because they are special cases that are only
used for some odd thing that isn't run on the test servers?

              Linus
