Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006391;
	b=a1msE1Ulyy8KT4glsqrBSwGiQPBviZ8BBf0HBvYznEUWmbA2ulHEC4iStY0e5ahtaccU
	 TO/LauLGbHhOna34hciVkzBjozelav+P/K2mLcjSI7dMqrkRYxWSGIcMbSHnOeVfR0j+f
	 mvgVnzg3fjwn+9F1MvXgcN55+qWWDOw2TaPC4hbT8CBarVaWY0rp2VW3l8D9kTTjzP3B9
	 72bqbmCjWeGH2L1G1mzlWjGyIkNvy+EeKOhhzcEt5X/VjX6W7VoI2qK8J4nmQyj8nfTlD
	 NgknyH5vn+YZcSDTFw0q1OqRG382ywc7LpJ1Ck6svsp347yeeT5AepqLbXo1gnlVvbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CfC1lPEETyAhDLFoltewn6k7wOdQOtzoZHnFWdOdUcs=;
	b=Hx1MWKaPbeHhgbTq1Sd1aOdA118sO9szmHpgSmLj6dA8Q8PsMzzGUORlYr7Bl0gsy3tq
	 6sIRBrfVAtRuVcturk7KTbIAUeYOT6wbFuHGz6ifBTrDPf1I2oZQmsEOc+vhhMuwd+T7Q
	 bICjkrO3Bnt7S4Vis4D9EhDTMRKvUgt6zeDqjCwhuld91s81L+9xo6T/rjfneOlqR5tXG
	 j5uG2lrIQHODdc/5of2erbc2XIiezNoeU4LF1EJ3RYzxqQXlFzc4RPEUAhmJkCZ+Ktg35
	 WmJSPUyebKuvs88bQoycAweAGrAFxQjc7JS4lmFU0QrylvnpRYHNlKFdjG+JW0PKpXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=iGYhTHet;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1DE606A33F
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 16:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E1DE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=iGYhTHet
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so1174285a12.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 08:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797006388; x=1797611188; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CfC1lPEETyAhDLFoltewn6k7wOdQOtzoZHnFWdOdUcs=;
        b=iGYhTHetYbJQe4AQqPeP4mOQeeZnBiwomDSuKaCYKzVrV3Xp6deJ+CyY9A+j6j+m5L
         uf3RtkXf7+S+hxu2VAqrALjjetyC4Ui4EsQ8J5PhaBFaGbbVRxcIe3VO6Jqmc3MzTOAQ
         Xi85fChFYd0xDvN48jquPXNDSHb7r5INbxvQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006388; x=1797611188;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CfC1lPEETyAhDLFoltewn6k7wOdQOtzoZHnFWdOdUcs=;
        b=VZEAhB+4RwpLUq15dasswI65YPd5wkYHp3pPD360Lr8hvUeg+IMSfKNrl9QoeZlowX
         IM4OBkucVpNR6Qxnb15h/7SexDkjKVqoqb4e887j+qNvR/1JHHpdHmEE+JhwKmfjNxE+
         QO88asGTcdjpQsMqSbDUzZMHhDZ0gisKyXAFvuTZs2T8NEpk3tev+vqjYnUkG4AQ36u7
         pzY5CS+w9bvy6gLR8CFWFo4WFNlPbEB1ARd+o4PcUlv4hJxzbCYJ70qPpJsG68l2P+XZ
         L94dpQoP4Sdk1xB5a3t4eD26lsdGbWhNp2Jwmf61UN7eqfD95B2g7Pe92/UTG/QQPr28
         ZHAg==
X-Forwarded-Encrypted: i=1; AL+hErG5yegiJ1qYeeFjKEaslfZDHWlATt+hQtCBPn8jBOEythI0qI25lZy19mRFQ/NN5cMMNCCxdwGH1yFPprHr@vger.kernel.org
X-Gm-Message-State: AB4q+uFli77u80T2qtGvRr1eDaEbY5v2E/HtwW9Pw66Pgp9MrciFoZNz
	FiWEGSv6aD4PRvI4fmWucdwJZAJ6kzRI3l9780OOlZvN3/pqqSFL8W3BrJQ3ITszZeR027pQSSo
	1696pCDY=
X-Gm-Gg: AZFdTZfTUTElWyyKbWpxOxF5w3Sh+2Is0bX6swr6fzfv25zvfvDXfwnATF7wUWhUouG
	DBcFPUZr2xm6xwPT5xQjgH2aNhjL/m6vLcOShxPfC9YbIhbRlezB7eOgD+engFZuI41cgA+k8QR
	0vgxwXZVdF6sR142uu9e7XLJ6hocu1AN3mKob7h/iOkEBQCy0Q2gLljmq45UhJY3Uqo5v9XwyAz
	hgg2hn+UeaP4LsEsR2WDQu3qpf5qZXQ/vy8nCQNS7PwLfY2Ex74NT+fDoJPNZ3Y8Dc+VyA5OVQJ
	fEjAGreqhTzLSP4+Dk77goxtT90CJRmiO4nu9WeU71owON0C7V8jjHSwie57UIyTf5w3J5Y3M8c
	X5devFcIDH0GNEcjNAi9IO21KgENq7fu5pUzfV5vab/afI1BhcdGlXxqjC+WEihCwkMWijhmmka
	332U3IfW8lV27wBC6HqdE+5GM3YXWI0X4abiJYuaIVXhsE7IYjff2etHJfQXztbCSDn8rXeht27
	T6xU+TWU4lg5AvpVxQPoVN/3L63TxN9DMQ46/kvdm3irv6c3zvk8bUKCeZjD8LgXIyXXtg4V9/S
	NqU9KW7lwMsxlZ0qMHmnk3UNu+xt6hIJIafmLPcx3lGH+PONO/JWkKDVbY0h+SfMfW4eIelI7yv
	3fGn5YevdTUc2pY+s4W3y/a9a
X-Received: by 2002:a05:6402:c70f:10b0:6bd:304c:8f69 with SMTP id 4fb4d7f45d1cf-6c16eca1eb7mr1387178a12.44.1797006388525;
        Fri, 11 Dec 2026 08:26:28 -0800 (PST)
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com. [209.85.218.46])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046ae47sm807124a12.16.2026.12.11.08.26.27
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:26:27 -0800 (PST)
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c530a7692bcso164383666b.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 08:26:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHsHkxixqpdoMIqfLzqBU0hvFp6D5h5XJll8TFD65rJSQU4H7HXhza9p3lFdL11XKc0/dk1at05cFraUND@vger.kernel.org
X-Received: by 2002:a17:907:c1c:b0:c55:9ab9:970a with SMTP id
 a640c23a62f3a-c55d111120cmr231258166b.16.1797006387361; Fri, 11 Dec 2026
 08:26:27 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206214429.50817-1-mjguzik@gmail.com> <axwZuFe_PVDj22yi@infradead.org>
In-Reply-To: <axwZuFe_PVDj22yi@infradead.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 11 Dec 2026 08:26:09 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh1V+3FDjOK58CSXz1L6usLSQe8BVAtK3e_z5GjcsjNhw@mail.gmail.com>
X-Gm-Features: Aa3M54q4ohDeBhqtbC8e8CqZpre8dVxW6eZxHNs70MoDIT1u9NWh-w1A9WkYXWI
Message-ID: <CAHk-=wh1V+3FDjOK58CSXz1L6usLSQe8BVAtK3e_z5GjcsjNhw@mail.gmail.com>
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
To: Christoph Hellwig <hch@infradead.org>
Cc: Mateusz Guzik <mjguzik@gmail.com>, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	jack@suse.cz, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	kernel test robot <lkp@intel.com>, linux-sparse@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 07:41, Christoph Hellwig <hch@infradead.org> wrote:
>
> On Sun, Dec 06, 2026 at 10:44:28PM +0100, Mateusz Guzik wrote:
> > --- a/fs/filesystems.c
> > +++ b/fs/filesystems.c
> > @@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
> >
> >       lockdep_assert_held_write(&file_systems_lock);
> >       file_systems_gen++;
> > -     old = rcu_replace_pointer(file_systems_string, NULL,
> > +     old = rcu_replace_pointer(file_systems_string, (struct file_systems_string *)NULL,
>
> What version of sparse warns here?  I've got v0.6.5-rc1 here, and it
> does not while it sees the other one.  And casting NULL pointers is
> so nonsensical that even if sparse warned, we should rather fix sparse.

Yes, if sparse warns for that,it's clearly a sparse bug.

We should *not* add casts to NULL. We aren't some hot C++ garbage.

               Linus
