Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287569;
	b=vwVi3OGZagY01/2CpN9BMtlSxQHcvM9HpR7jgJ57/F0pO15a5eSXTKYOzna85Y11YUnw
	 HMAZ0sH0A7NZJg+vDURLCcPtYaCqYqCdNgB2UNugYWUPaGcGXFTEN6fvYkTAPvWhPV+k1
	 1gbJOCHno9WThuBNWihDRFoIWyVbORyAn2Al2rAzUqqYswmI3ZJtiB2IKu3TuW4I9f0Cz
	 wEjKaOtY4+hE4fiSRMRDwrwTCCv4kpTv1wDhV7jdL4TFfnddJ6ZFeJEQWIynk/OAqU8O1
	 KO8dduG5pfoCdbdxHjFnHREOnKRPMLpytftDAhgg5MoYTH9ihmILkG4oWUnbuO5c5BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
	b=0dEIOR+hVBd5ovXXl0C9de3yyTeinFAtht/cxQho6mtPaJudRdChHUppkR3oLpPhNhJK
	 Fje1PtOBdmqpdoQ53SP996z1FofyPTu6YPKVnOmzZNC5aeRnsK5oPxLLpy+Kz5ednx3Dw
	 19sUUc1rjDfmtBgCjCXNEy1eAaYjsHSqaKBvI6xlexDiaJcUlmxCPsBt+OZNmo2ArLfzR
	 iucEcpg5SheTjAE0HslGUgMmSeL9OgqtNaMlnY0pRgaIWIKJHQ6m4+5wAWRJV2kU7JPYk
	 j6EDoWwRRNwNcfbx+z+j0kU+Gix6DT9ELfHe8Tj3Q2ZEnmRqNkKlFG4TgTjNEhQKSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XIg67Csv;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76E6606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 22:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C76E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=XIg67Csv
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5198302d38so25646166b.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 14:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797287567; x=1797892367; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=XIg67CsvmLwbei6sBepQSfQq8mZ7Lck6TAc6OVDR4CDUtcPaCXcrTDAJh+MYihAv4A
         xlE1oDp+s4tPwjRAd1u+DQpL9V14zhHYEclSJKy2Z/vjiMT3TlS3XlCZt8D+M+h/Vf3x
         19MXqm0ZtDZpxFM1wOZOt41Kw9OwLt4IqY6hA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287567; x=1797892367;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=jf0BTE6Ng58y496kXa5JeiSNnvOg3JKX+kNMbU/508NatklwVsDVhvqKaDyiiz2hIX
         /ERt/rHdqdv8qnqLpDkFBIYtYdmVd1nePFwviRmgcvb7G0z9jfDuv3DNQkDax9KJrLYf
         sx8ynu9Eu/fQ+4GcLr/fYNdRyxvhe6QPNGnEizEJrjSQMLcg5+Tub28JRdE0/ZuIUxdN
         TqZpfbjAkcoCJieN9rx5O3h7vXRoyLKErxE0GUN6ePTQdIh59UO74neT2pxOmha3ozSb
         +4eyYbjjKxEN8SBZz++v8S9Da1aYQEpF2Cs/2DBZewv33Ls38nG0+/+6xIqO2JEzBMgN
         A93A==
X-Forwarded-Encrypted: i=1; AL+hErGEh2GH9H2O2e4kBz9a/XPHxM4rPL7NLGMpZuSxe9yBxY9iuiZiK+kNA0Ir8cb5yRshknDsAvHmjy61a8is@vger.kernel.org
X-Gm-Message-State: AB4q+uGGry/tDAiijuV/SkXnA2MLp6EwsByp35eGGQHKQ2yyBOkp6kTM
	LsH1OaJlhX/XUc1SV3HsqBglzuPK10J4EeGXS0O8zJig9yfOHmEN6hA5t5u0f6JApwZCf79FVHb
	ThmGijqg=
X-Gm-Gg: AZFdTZdAqw3RdnQAd8Yw0m8o/jSnTcPlJdNIF6MbYb1USk5EunsoB4as8dnW7DB9ANk
	0qWI7RmcdhfRuTYu3F2qjWmOezuxhgBCU0E7sAivFPKgnL/Vk58TDWGJlFhyNxt3UUWhJWJ45bP
	4sR2XuU2hFKBvRcH54iqG6nHjyXSqSac0xIwNPZhruMurtad235ADjaottM9xJZCInFKfDryP9C
	hPKy2nK+Mjs9XlnQacjncKgC3ClG3EbyJ7GNQPp4xwqmvTTch45R811DYvy19liGAgtCeTBlL3S
	lvBREcdv6qz3pw5/lcsWxX4wFgKxUFqH8twVuVSjsmuPYWC/+qCoVqhHh4wMk1pNGhd6wtkpJQB
	rK0Dpd72MSazoHbITtOP3+9E793XsY71/4m817ufoN6nJIMvaJSQccCyIu6Dnkm1DistMwMbk4o
	ncpA1KgC74h/IJr+VfF9KZ832GkA1ly7+hK/7m4ZQtwxf/6g33OzI6TXbusGakN5LpuuTEgPmLH
	LmzTxe5Jmuspqthbfz+4EOZAYYAjlu7+cO9Zr0ln/1Thgitw6engeLCEvtcWGipW3exYV2xn4Om
	Jt7+zwX9uXClEp8bRUjG8c1z1oHSjsoccMzUFxeBiSpLmVJqsTXUJg9mKT/+NHU3yn6ts32Uk8J
	dL2Q=
X-Received: by 2002:a17:907:9486:b0:c55:8b99:e60b with SMTP id a640c23a62f3a-c564b36d80fmr25864266b.48.1797287567077;
        Mon, 14 Dec 2026 14:32:47 -0800 (PST)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com. [209.85.218.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017892a8sm236545766b.17.2026.12.14.14.32.46
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:32:46 -0800 (PST)
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5198302d38so25645266b.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 14:32:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH9KnpmfqWyP0kKoG3DZs6HMndUshB4Be0ArZ+KJOpQ7FrQgk0rlTN+YfI3ebfqql+Hr5iD5T1CFUWdp2CR@vger.kernel.org
X-Received: by 2002:a05:6402:1951:b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6c7fa0b31a9mr33197a12.22.1797287219724; Mon, 14 Dec 2026
 14:26:59 -0800 (PST)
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
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com> <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
In-Reply-To: <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 14:26:43 -0800
X-Gmail-Original-Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
X-Gm-Features: Aa3M54pZPBhSkGwSiRWJA-OiIimz5LoQfy7cPs-pdhNU1cGf-yN56xeBODGFOg0
Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 12:53, Christian Brauner <brauner@kernel.org> wrote:
>
> It would be great if we could get this. But I have zero idea how likely
> it is that this gets done in a workable state in a reasonable amount of
> time and I'm swamped enough as it is.

I've wanted a "specialized cscope for the kernel that knows to follow
indirect branches" anyway.

Something that is more of a text grepping tool than a compiler, so
that it generates call chain graphs that are independent of
architecture and config options.

I asked claude to prototype something, with your "user copies under
namespace_sem" as a first hacky trial.

I'm expressly limiting it to our normal "operation structures" kind of
model for indirect branches: not trying to do anything truly generic,
but something that recognizes our common "VFS function pointer" kind
of patterns.

No guarantees. But I feel this is the perfect kind of thing for our
automated overlords to help with before they kill us all.

           Linus
