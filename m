Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783142;
	b=Rs4j/uVCeabv4LktTZHMMhttmGiH8ZkAK22Rg1yHdmrECENV06i+2olXwPaSYkN+RFfr
	 FRqkIO96DCU5dwHITV1Y38FT0+m6DwNGv78isdau3k6l1vsGwWD4OrPSMoY+PQaf9N58Z
	 clnxVIKBib4F1E45T95SQk/FcNrn1E3Xq59umpU2YN9PYxNZFXIusBPBxrpouZ/il35Wm
	 mJ9rIlrl8vrUOc+5I7WJpik5qcO0SANa1bdAeitsIznyrjeSMxslYLqqWhXzPJ3LbAsJp
	 h1iOzPpSJrE+pcrM8yY73nyoLIItvMa1AiOFBCerI1p4/wCzXgbnOnnT7Nx0SYTSheA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BuOlwMdpMXZOR2liWBR/GJG9EhAkAg48Qonaac9xjDs=;
	b=W4Q8Za7uDfONifWG0sMyUa4RLLQvmfjMahwi29mCZkQxsRR7fyk2L5x2Wsz0iV5be2Cz
	 2C0zRnSkUW4Z7Uiy64Ml788XG+na5ljoQCW/gpu718pFi2ZKiygtnjZlnWKHkysWoisnf
	 E1iVkAYS+oOhl0eaZOHlgsmUX1SrL+D1q9nujzTFw+YiQZtkrzmNzqI+FEKWxkRyCqJSs
	 IE+8y/sFWgmsEMNcndFvFOo5OnVoiGPHOVm0xRv4MF5oiL+3yAzRGuigb36W2/7q9bsgA
	 CoSyk222Iru6SUy987/+6k79WSCnqvzG7pUHRSwK97qqEXCvfwHBFWxwXaNGVn2TjQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YDKaHJoQ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEB9606A31A
	for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 16:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DEB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YDKaHJoQ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef23c94113so622210f8f.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 08:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797783141; x=1798387941; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BuOlwMdpMXZOR2liWBR/GJG9EhAkAg48Qonaac9xjDs=;
        b=YDKaHJoQbOYPjRvb8nXajcPOJxvcIrJ3fdoxxVcZqbqFy/f22TUmYyqRCC1jlB47Dc
         rWPlXcXk2LTZ7Krl7iX+FMVqxbbfv9Y8ZCFzjVjYI9ETvlUaZaOlbiK1F0jmQOHLWpQ9
         i2hlVk9lwctq9pMfjK56H7Q0c1693aS3cJvJE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783141; x=1798387941;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BuOlwMdpMXZOR2liWBR/GJG9EhAkAg48Qonaac9xjDs=;
        b=qQr2E+31MK4kG0qBtOcORSkKPpBbAAucNH4lJdK3mm9ZXXCepswJUeeBfzV1HD5Ci1
         ebBxBjRUueMHKIDwzZ0DFl8zJyHGNwXqT14vN/sHxtx5E05tplcBKO5/RT8Jl2dUGiC6
         gnW+MTLjdoBG1rrJ20Uaf1FfnK3uyzWzw4m/VHbxPT0lHL4ZIPOVP1gLZeKdEZdv4ndb
         HkuFZ+l2ecHYJ1HK2AcPHWHKtHSC0gKA7w010wzPES1GHOD0hA0rDxD8h/bfyLsTvvod
         YJb4m+Ff1BGh/8cVE4g1zIb1T51ymHawa++EqCZthwjkswkugGliogJ6dvw/2DppxdgS
         3wQA==
X-Forwarded-Encrypted: i=1; AL+hErGIk0MscD7BKsMVqvKliwepM0aqJydF2GQFZCR5ZsWYeSJj82TEDwhwja0zoTKXXNewBFdk3ZbBSzRlufSZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHoAEfpv5ko24KEeQfXc+U9v/QFv4XGuI4mYBsJNrQc+CoUW14E
	X/cO0s4isZLLgCRbVpdToq6ugfEQScgyZdQgQyzz9Njy6A3i4Br7aPwAsdtsrRc6sDg=
X-Gm-Gg: AZFdTZfl7o4k5r9QfIS9SdQpEA7n39brhqHa1GjR/Tt1/KienaupHmcqDWvAAIZDjeB
	PuVhGzVDAixbqxeFuyo/HUXcqQr4vnZFzZux73iXZaSLBZbdJBWfK/SuSA2uQJlh2ilMRk+1Xnz
	XQNahqorvYXbEWTMebmDN+pr1xp/p9xFyh/hBI/m96SkeLdof48VAY5SqHdYk+UkLFMMHAnDsWi
	QbgOS/byXAXys3u9+aATik7CRztljDAumYgmb3DC3fGmJwQsYg+9t3+Mn0CQsgob0STVm+71k1Y
	K2uM1rgOstFeFQMzgl36WF4sSmTTrs3OCQsSziLd7UkrGF6nXbcwPS8Im1ar9wsyRniT8CL09Cl
	uFwSPufexsqhIAcF1OsgaBIkJbTY5OYitEZwgetRKA2thH+wFrHln+kbSX0PMuH85qAcO/rXS+9
	ZKJAcub1hNnRSs+HTBAuKPETnGhR4H9BjeXR6auJfjdqfnwHtUVvvGaW0dkw5xrpLir+8Y/RQEo
	ROuLf9x07sTC4NY5ZkPEJmbVx+a5TtSzNPTaku5ENG1+ASv+ZiabJMixOMWapzrhQnaq6a9rEiU
	kERpCxS6E2dNG8OIFS84UYMZ2rZhQTKLte+IK1MpQlkVGcZ5RhPSsRAYPwdCK4GraQno2z4W32F
	fm29d4ROGCdFWat/JnZWwVSpY9G+sj1OgDUhx/CW/cwzUhms5Ewrs5WheHE12HsJACd4xdleSqf
	9kQ6yZCeXNyPMitma8LkV3itLRQzRHPGXSRTWS96iOVOwUa8vpPR0udAmapwA5NwCzdSrREAhzA
	HKREHk/My5d8ctdIE+HxU33OK2MyrZJQUI2s9Rk1vkSwbQSxiPPU4LSv1Jo8uH1
X-Received: by 2002:a05:6000:420f:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4ee53180e98mr12135219f8f.21.1797783140722;
        Sun, 20 Dec 2026 08:12:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2518623f8f.7.2026.12.20.08.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:12:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:12:18 -0800
From: Chris Down <chris@chrisdown.name>
To: Harry Yoo <harry@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Muchun Song <muchun.song@linux.dev>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org
Subject: Re: memcg: kmem pages freed with put_page() don't use the per-cpu
 stock?
Message-ID: <ayf-YkpDE6ri1vdV@chrisdown.name>
References: <20261219-unstimmigkeiten-kuhhandel-revitalisieren-9c98f7e12a92@brauner>
 <ayaC06NldhdRF9uh@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayaC06NldhdRF9uh@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Christian, Harry,

Harry Yoo writes:
>[+Cc Chris]
>
>I believe Chris Down is working on to improve this :-)

Thanks for the Cc, Harry.

So for some context patch 2 in the patchset I posted makes uncharge_folio()
hand kmem folios to __memcg_kmem_uncharge_page(). Or that is, pipe pages go
through the stock like other kmem pages. Patches 3 and 4 then let the objcg
stock keep whole pages and then the next allocation on that CPU can reuse a
freed page's charge.

>> - Any reason why uncharging a single kmem page in
>>   __mem_cgroup_uncharge() goes directly to the page counters and not
>>   through the stock like obj_cgroup_uncharge_pages() does?

Not a good one as far as I can tell :-)

That came in with 5e8d35f849b1 ("mm: memcontrol: teach uncharge_list to
deal with kmem pages") when no kmem uncharge used the stock, and
3de7d4f25a74 ("mm: memcg/slab: optimize objcg stock draining") later only
converted the page allocator's side, so it's probably unintentional.

>> - If that should change is that something for memcg or should callers
>>   that free a single accounted page at a time stop using put_page() for
>>   it?

memcg, I think. After tee() or a splice() to a socket it can be another
pipe or the network stack that frees the page, so the pipe can't fix it
alone.

I ran your pipe pair program (now that's a tongue twister) with one pair in
a cgroup three levels down and counted calls to page_counter_uncharge() per
million write()s:

                                    mainline  with my series
    writer and reader unpinned        320209            3648
    writer and reader on one CPU      883026               6

So hopefully the series I posted should help a lot.

Thanks!

Chris
