Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830538;
	b=W3rGMDNxU9cUaI0jP/oY/0k0MIa7H7p8Hddd3ycp+1nf4xw7pz77kfbzILu9/0avy+mU
	 KBY97Fe38mFdqAVrz3AhfGqMhqcp1AqwYla3bB7nNsmAnR47HIt1aTlP33hVFPd8GwPhG
	 GefGWgdCIArcgQ8EIJazHyQvG8IzhSXI+CBAD/zNWbe6arWJn38R9zWHvqBSUhSEBRumj
	 HRjsC1LrPlZcZ5dP3U06TwBU9pJWHDXiDfbE1YMklKOpqmjG9mETJYARWfobgPi3FTnx5
	 BQdvyIVoi8rCzM4YnEXt4tjDiM1cbGYKvIDmov1eV2aWSYsxyqK1km5WqGC6nsSk5wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=d4nW+PZPZkCQE5BurgswFeSNeWKiJshGi6PEc8cuyZU=;
	b=hLB3xysjqA/iq0gOD9FeaCCI4QBZgP/FKGG5gd7aYdLK5uNWX7WyN6ZTSHDQ0ZBAEUSQ
	 msOieFFKGd1VKG6WIkZoxXKmcBX7P8CP7r+o5ciNdOUxs3PWgU5xJpvPbD1WqpLTqYeNk
	 7HmJ86+Hg2N983EKcYFq6XEHerSkY7Gzv7QtuOh2XN3l79g158PbokyILvEnuUqqbI/nR
	 Ol0tStWdquLr3Pdz7m8TH6jQa0erA85RMX3N58B6nRUuCeXa+l7CY1q8HqDszzN4tszw7
	 h9F4hfarJT+Fn4K8zaAw62soaHJtlDLxGZVCz6JqvizfF3ugj5ZysLUwmN+Db3w1yKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=X21A09D8;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953C4606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 15:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=X21A09D8
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c52640e8b95so204564766b.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 07:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796830536; x=1797435336; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d4nW+PZPZkCQE5BurgswFeSNeWKiJshGi6PEc8cuyZU=;
        b=X21A09D8BuB/eIGGKMp/2d5OZsBmF3q6/ivfNJgzHsvRa7l0OU1G9/WajJtiRn4KZt
         1w+TLqameMOtHUypx6Bi9RfG9LovGgc4+a5JXetTmHPzCRCK3cd6Uf9Iaz4o7wG2nONk
         nGKY/QKFbgTd8ZKiYPXwbE1IJ5YhXzpJsxNG0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830536; x=1797435336;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d4nW+PZPZkCQE5BurgswFeSNeWKiJshGi6PEc8cuyZU=;
        b=AW8AQbI/qj4GZ05JjpsShmwxZpiKt1Y6L/dq+iMxE2zEBqPOnWXah6T66aisqYv7L8
         7ibGxMKTWWitNqRRaBjhDRE274bmGgIqRldvMaIf8G7XkdqAUpo3fdiUTKY0FxdKBH8c
         b8GjhooPhbg+XySR/h7luKnWrGKFsDDzHffsxD4nSmHJGXyfrbsxIeewN+cyDWzT4Mso
         LHvKHjiDxV14GYGzTZ8swfYEd1XcYDW30Krma5wFE6Lx5FJwkHeob0PRffaza2ITtWvp
         8tdmkFSg6YdTVOE5nk9fg8PxKSJuZb7oVSJO7+jI0YXj47XsM9gUskYe70oqJZ+qzCTM
         n0cw==
X-Forwarded-Encrypted: i=1; AL+hErHxzYTHfdcgkMByv/KZJTUyiNF4/KzSU7OCUyP34fzjR4nUDqZJRSNJjF5ZbDdzHbos7vFNxBLwDJcnzsqS@vger.kernel.org
X-Gm-Message-State: APuU4Z8aChn2Q+36bWVr/u8DgFFzbtlkEPnsu8Ghq5vcgFtC9gBrwieE
	6tS+EuES94alw8Bxw0stGcLPmmlvAgLTcyNs0T5RTTOgf+1mdTJHwS40/HCJHaGNSBDbnOSSla2
	aOnlm8ms=
X-Gm-Gg: AZFdTZd1e8cabBtlDqdbjPKgk2baj3oIem1hLoQQ7d178/kImAmtVXVGBYIFSg7j5H5
	OCmmdLpFxuajKVSixraTc6KpA9yyorcdJoX1j98qHY6UPi06LWZE4QY97VVJ/LfS0F5TuNF+zjp
	YpGnxBGUQYnJyaXJ3loUmhgj58UHmN61mUPF3i7e7q4AFHdwxPlagFyaioek4KumoPcQnvZh/H6
	l6hlaFDfFqWgN6HNXZDgyR0ggNgZ+KKSwqy7AHiNZeiZaa92HJs9rQx33s+S5Gl1JuOmno6KtaV
	E1MdtHj4BZrt46L5WIkClyF/tauLI7AFl2AdQgOct37ahg7xxg7z/t18bBERuwZH1IUHxxt8xxf
	eqYe7B7Tv3Zfnn04xGnxoEFpk43Gs1LtUMwWVZbPD2+CSGaA4mpaAqmKOP5ITeOMCe3OCn9lrty
	aiR4k371LI7TatPX/Mj6X4ldvTi2TE77UuJuxABD1H1cUBihlhKLjt5OSlpmOELdr3s07obTzXZ
	DiMyewoNUuFX7AYNm691q1IGYQU76s/KWXeoFOdAcA3QgH3AJdLBTyCcrAyH2pKDMPY3taVU2HG
	SBCO9RQN48XA9RuK/CHjHJCLxNrKj4Udulg/12UTfEQMhtdvROdY3QK2hYA0BwizXXdteDjMxcC
	EYA==
X-Received: by 2002:a17:906:1710:b0:c55:4ffb:cd9c with SMTP id a640c23a62f3a-c55961e4f52mr230943966b.29.1796830535835;
        Wed, 09 Dec 2026 07:35:35 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7bfcsm90358666b.14.2026.12.09.07.35.35
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 07:35:35 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c52640e8b95so204560066b.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 07:35:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRU9/PvsWYoyvYUATAqooEEpir6MvKVWyW1/1GYtNnq8szJMgNPKY2+E2BFP9pgm+FfWGuwRJYY4ytVhfU@vger.kernel.org
X-Received: by 2002:a17:907:96a1:b0:c52:5fd7:6fd9 with SMTP id
 a640c23a62f3a-c55962905eamr260905766b.41.1796830534881; Wed, 09 Dec 2026
 07:35:34 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org> <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
In-Reply-To: <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 9 Dec 2026 07:35:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=why5u8jUX_wRKTu6hFsbScC=gBaM92ZeZOoQ_FNkmAo5w@mail.gmail.com>
X-Gm-Features: Aa3M54p72okhIJC4jxkytVbWSUQVANzso3mG2tVsafUrEadOOPlTyUaksZROqOA
Message-ID: <CAHk-=why5u8jUX_wRKTu6hFsbScC=gBaM92ZeZOoQ_FNkmAo5w@mail.gmail.com>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Wed, 9 Dec 2026 at 07:11, Christian Brauner <brauner@kernel.org> wrote:
>
> +/*
> + * Names are short and there is one per entry. Checking and copying them
> + * inline is cheaper than the calls to memchr() and memcpy() would be.
> + */
> +static __always_inline bool name_has_slash(const char *name, unsigned int len)
> +{
> +       const struct word_at_a_time constants = WORD_AT_A_TIME_CONSTANTS;
> +       unsigned long bits;
> +
> +       while (len >= sizeof(unsigned long)) {
> +               unsigned long word = get_unaligned((const unsigned long *)name);

This is disgusting. Not because of the idea, but because it looks like
an LLM that did a mindless conversion of the old code,
unsafe_copy_dirent_name() in particular.

If you actually do this whole word-at-a-time thing, then just do it
*in* the copy.

Now you have this code that walks the name twice, one word at a time,
first to check the data, then to copy it to the kernel buffer.

That made sense when the name verification was just a lazy memchr(),
and the copy was special.

Now it makes no sense at all and is just ugly.

IOW - don't go half in. Either do a standard memchr+memcpy. Or you do
a tuned and optimized thing. Don't do a halfway thing that does two
separate special optimized things rather than just *one* single fully
optimized thing.

          Linus
