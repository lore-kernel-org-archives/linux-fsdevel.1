Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950270;
	b=HhbVk83YbGa1E/+yG/h1vjflj4muHYYYBNf6ccU63f2/8xRCLPjnmMNwNTc6oEQz51Nc
	 5AxnpKVVDXx6q1ENvtkzCOnEnsK5sWQF0o5bKMtNI4drd4H9V0/upqXn0odSFQ7N9GT0u
	 SSCnXnkZfNWaoO9wIUv1L+92YPBW2/CoPo0n3tyiUWaAYL/00YQaa2XVaevL/kcty3nUO
	 IScVFNbgNxOzgZxqf2F2lLLLcHpXq66SdkkVMHwsdRkfMHuRMGPJARPg6DRQOeNACbMF5
	 XLiIISU4SKWgQrcUurrBwjcKthWJFumXSreuQf3CAjYH4H5QCHZ/TR5SkpPHq4VFw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BF0fpqTAkkbDY7Dt2DHfNCdYIWFDLkLnuz8u/iBpy/w=;
	b=WlAHDD14mbXKzv6jAIhikh9CZqsUtAo01MDwbgupbaC6tcK5K/Nf6E2uwM2cv88Z1SGu
	 4Fp/qwEJBF/gO32ueUTMiKEgfsgsPw+SmavM3mF+mb/M/+noS7ex7Z3kOgPItzSXvFenh
	 VHfMBZjURGcI4BMrPTilWHLGtId7Wms/pmgE4OjdvmFRUGTUtsR0b3Db+LpEzK2PST8Qh
	 0ihkJjqz80DYwlNIwLS+GE0rP20buo50m0vbHVJO4TJ63z1E3sOM6zFTS/hrky3dgR1sC
	 /uGZFKGH969wmuX2L9bwCS6o+3iisXkpZdI/ILLbzdnabuTqAab075KHvaERRfci1AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BXmYFSs5;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE7B606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 00:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFE7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BXmYFSs5
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso38690f8f.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 16:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796950268; x=1797555068; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BF0fpqTAkkbDY7Dt2DHfNCdYIWFDLkLnuz8u/iBpy/w=;
        b=BXmYFSs55NM0HH+LnmbX0xI2BBmnSrn6d7ln+4gIECIDuil6lQWdlcB41NILC8/e3j
         kxdLAsj1yAsbEc87J3eSAGQl4veOElJfWIaMDUCjoSeTw8zkaCVepUXaG3mY0vRn9DX4
         fsnqxzp+Cafgnmky7A+bWwu8dDwleRElvoU1E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950268; x=1797555068;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BF0fpqTAkkbDY7Dt2DHfNCdYIWFDLkLnuz8u/iBpy/w=;
        b=WGOcBgHAl03WTlqKNQHpXWrZZOHrrcyNNP7CC3LjA/esrAUtIgptUzDagARa4DkSzW
         RuNWqTr5VZ/vWXfLa1QDWwqAVFJwdV7/58l06hXxdWMFjStxQWdiiKM+Tiu+K47sBlMp
         neJqzcm3kmjjluoDRxC9RgVtG4HD+fWC9qR6VWkF/JLVhP28YpdxizCskUu2a69zFkbw
         Sdny8PLHmGqAaSopmRTeQXGYb1G9F7/ouRR8eLZ1lPBfHbMKgL38wmhbmunmA03SSRpg
         DbOOftrYH/wM1l2bDW00Yk0mpfIzEVUqx0z8vxlVkKSxZfVfWfRuO/hBDIaAU0E+jYJQ
         xQQw==
X-Forwarded-Encrypted: i=1; AL+hErHKBwmxdatzp8vSgkT5ADoORw8yEgtNAt+yLOe5LA+9RD4h6Yy4r6TgK8z4Q6X/SZZhgF63kEvmJuHsywpq@vger.kernel.org
X-Gm-Message-State: AB4q+uGavuDE5/yATwSHI7DKP/YvJVbnlv588qvOjHqSKS4fU31Ul+R5
	jYjLXZe8iw7H2mu2as1k82Jky3oxzenE6YBZzbeTUGPUXvNPjGkP86Yh5esnm3jCipGuAxMTfYA
	KoZvk8VU=
X-Gm-Gg: AZFdTZcUIFYp+8R+1RAh064hMsdJfGq/8XXVWmWipkSjGKLYcpM/E2KpN8awE++w2D1
	V7gBUhQ9LATJiVDuV9IegSCXtwWrUTngid1mhbBkIMfQgWe+NjqoNm94q7DtOXPT2fSxAyTsotZ
	15lxNAd7m75Gcn++dNbxcoRwxE732RIt7Em2Dcac3+b2w1/RTi3AXb+YzQvJKksnNCL/hWLZ7oP
	EzKHySeFkmPGUmd9S4BwvUgu07gsQ3SumUGDmrb7zWB80STOiiNcmeA/zEmL4hGMNrFs/DOrFjj
	qpgq7SAd17ZtXfSLFSLY329ufD7ITze0deFPsJuePHOvV3FJgfBfkDpDPm1g2Uy+9LYUbUvDN5m
	gQaYpT6gv0ky/HxZn9XHQy7APcTX67A7JCZCFC42GnF+z3JuMfBGKdahCxAGoZ69f3WjfotQS6T
	itOlTGR5WrubefunfGtFaEs3QIrCI3g5/CF1ymW5jmqEqcjYyX8HMQmUD3WPu5OlMUO3OKTQO0g
	twUQaesEVH343GpovUIauIcppEWJFaJgy7N3iWlITQOc8UamfuoURk5iDD9gVFOu2jfU0z1tIZ9
	0xhS3RNKBcR+jaMzc3wGZUIpCkuuLf9slxnpNgr1ib2mspDVeXCr33QpVM/vZhg3LJMpfISx+Kk
	w/jg=
X-Received: by 2002:a05:6000:24c2:b0:4a7:5eea:fd1a with SMTP id ffacd0b85a97d-4e3968298d1mr154594f8f.1.1796950268398;
        Thu, 10 Dec 2026 16:51:08 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm1715924f8f.6.2026.12.10.16.51.08
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:51:08 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c554563b826so34750966b.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 16:51:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGX4N/Nm39+WLXAlFebxx9mGx8UsIPYXEhdTsElVA+/HqECvZoe6gJGZ3/BmEUhb+GCUKHTaNzD8T6RQJvY@vger.kernel.org
X-Received: by 2002:a17:907:7ba9:b0:c55:9f2c:c34c with SMTP id
 a640c23a62f3a-c55d7ea7f81mr2349166b.17.1796950267749; Thu, 10 Dec 2026
 16:51:07 -0800 (PST)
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
 <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>
 <20261211-gezweifelt-sohlen-verzogen-44326bb1c0e7@brauner>
 <CAHk-=wg17qzmUOgMRpB=3ophGJ78eus6zENSib6351bLfJ0VJg@mail.gmail.com> <20261211-staunen-biegen-rangordnung-96cb095ec1b1@brauner>
In-Reply-To: <20261211-staunen-biegen-rangordnung-96cb095ec1b1@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 10 Dec 2026 16:50:51 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg8JvANKnp3fUzAVb0Oixusy6=zdBgyfz9d-VA1H-7Ezg@mail.gmail.com>
X-Gm-Features: Aa3M54osLbnu_odt3rQNXoxi_3jPmykAC1Zy6hmTPfjO204RsoOD4u0K9egDDpE
Message-ID: <CAHk-=wg8JvANKnp3fUzAVb0Oixusy6=zdBgyfz9d-VA1H-7Ezg@mail.gmail.com>
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel buffer
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 16:22, Christian Brauner <brauner@kernel.org> wrote:
>
> Just letting fuse know the total isn't enough. It can only emit what
> fits into the current ctx and it drops the rest of the reply.

See, the thing is, I'd rather make *FUSE* do the extra work of
allocating a bigger area.

So instead of teaching the core readdir code to allocate differently
sized areas, I'd prefer a model where

 - the core readdir code just always allocates a fixed area

 - the core code adds extra information to the iterator context: the
whole "this is how much I *will* be asking for

 - normal use cases don't care, and do what they always used to do

 - but something like fuse can look at that "oh, I got a 4k area, but
was also told that I *will* get more, so I'll be doing the work for
that full thing, knowing that readdir will call me in a loop,."

And normally, fuse would know that yes, it gets called repeatedly: the
one exception right now is EFAULT. But that could be dealt with either
by just calling the filesystem *anyway* - it's not exactly a
performance-critical situation - or we could have some "cleanup
protocol" in that context too: fuse coudl tell "call this function
when you're done, because I have those extra allocations I need to
free".

Hmm?

I'm handwaving. I haven't actually looked at the fuse code.

          Linus
