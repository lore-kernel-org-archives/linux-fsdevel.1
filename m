Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797724559;
	b=WitpN3xS9BOLJS3caOW5idxdngsxLFo22mpQ/IZihKz2dz4OLUO+Y4oY/6brnyPKIpiG
	 kXKyGqpId3wbOydjzN+aBRZDGbSvj6MckLfOg7naS5jmRV1O8l2ULpSXwPJ/4I5nbqxL/
	 39TyFSOAdXau57i33zi1ctakfnv2KKEW/bNWxd4hdzjwdSQnWO7KfL/9sXdHsuKFFJeZJ
	 RPuHR7Ug+h5qarfqBlFeX0QQMcg1b9SeHwV8Q0eZr0qI9KhtOmucYrPGOqYa0i33/hN+5
	 Hn0mLMKecuFE8ad66nMUjWoycuyNY1n5Hs6OlMmian39jHaxnJGF8f8oQflK2Ijyd6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
	b=1Bp2AHlp0oEK6ir7I/WrID8ccuocyLehpdY+tV2wSWYiwpjhWflUGeqQQWyfGNCsVN66
	 atvS5L16QzJniWBGGRORtqIeaIwVGGFaLek69W/UT2RQ5B8u3OlghUzN8zrqSFFqFqX7s
	 2pxideiIeuhK180bPPNsTPUquOu2C/4Ld84yYCiEfoYAp4JeLiGaqz+lnVTMdK+4mvfO2
	 6HghtGPq8O1S1UgyhxKO2NQAMDnESfXTPFmu7VCFJAgG6t+174MiqczTi7nWl8TuDgsv0
	 mZ2JZ4gHAGdUNzn7+m+hGczP8g5T+ABNXqAfyCqILLx4YRkefCnRlECYa5dL1c1TmhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pentad.ai;
	spf=none smtp.mailfrom=pentad.ai;
	dkim=pass header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b="EhRn/zUY";
	arc=fail smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C118C606A332
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 23:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C118C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pentad.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=pentad.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b=EhRn/zUY
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-48e9476e26aso1277459fac.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 15:55:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797724558; cv=none;
        d=google.com; s=arc-20260327;
        b=VEJ8mcMekV4fAgaEFHk/eUkef+xUOnUKhk9UBrPmP9V4BffJEE5PKuWeoMFaOcZRCD
         dVqFSSQVxLiKCQyZ8+HgfXmBzz4t9xQQAQvm/5M6Pj7I72R6qXjF1HKbjw+aYK2tu/Rc
         J0g3QwBZKrNTxRieuQR/5f1d6Z8d8paKltZu09wl27fZ9IvvNoEfVcmWLLAGBwswJYbi
         mrD21VL6YUeM0Dslt/5qNiBWOqeASiUjfeHReWUhGa+waaW/EzyEyFK70sv01Sskf50b
         hqbwF4in7DgY1H5kN1lV0BQprPFzFwJm1i1O3CKfN9WoQ11iy0qUC4LMej2+YCP5EMCM
         TFWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        fh=Mmco7vApG0I78sNJCsAEVNsiBaP4qwlnBxprOHM/Kn4=;
        b=O8AZXR4dA6Z+qAq7u86OuC0gPf+gK6QcFh5skWDqLfEGc1zYUABZAj4xo8wVh3Yb8l
         WsuxV6WLlfjp+QBeInKi1S7cleVPy0uBPHVyXjiotf7hNmBdupJeCDwcS4dciQWuM8wM
         HJ8tstNEUd1UUM5zbAxwRcJ0vQWsddtKZW8MaoooMJmAaxwwPG6kZIQZSq7/amneg9rq
         M+gyx+FheFN0DlUYrcnK9cEYAbsFYcDwfkuVYs4qQwqmjGZg9NjCKMCLNTG1Wc/OLkUD
         aGBEjsGqiIKiplDcKlOAaG4OTr50owue9cpEIGz7v8N4dunZpNwsTuBKfqIbthhSWWzA
         7R4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pentad.ai; s=google; t=1797724558; x=1798329358; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        b=EhRn/zUYpnyEr0ivBsqYbMKPqYYtS7dumrqpTmeG2ss5I9NkK0qewxASjl4r7ed//q
         6ncdOLQmR8/kQZy1hIzUTzX2Wf24BaitTQqogOodRzmiT/PL9IKHweTCTeioMydtl9uN
         wu7jRgds+SfTH8LLwrYHYqtOiG1+9f9Oc7wj09PIV/srdzHvCBFeFLo4nyi8c1LWcANy
         VwsaqjHNg67Wh5NX2seQFkVCxQX2QK1brhh3wrNuvUMv/M2Cq9YTtLiw7l2/xgNDqqdi
         OvYT0jKQfvOXhxdChoCQ1pJdTcxG8C4vqTm1JtT/MDf+z33M0+Mf6h2oLehO6bI36sZN
         XL2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724558; x=1798329358;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5FaQe6MtGtu6e00j/qCipzecLtK51HnJmXI7+Ab9bgk=;
        b=r3BXLwQYoKhA9/pAEPRZ6GOetHqm+OQI0S7RaNAydQfZW2GC6MLtxrWoKVkRL+oN6F
         TQKvKldS1qxm9dC7mJeuG2yhfBqQ1YXUbgZ/4v2aU5ewQdBEJuW9Ik6b49Qv2F7jwcKu
         xA8WVl6FmLfyylncvcaBkz2BiD+39xj3ZcyFOJ0kprNsZ9FqSNMhcP+utzdgHvb5H6xV
         IoOWrwFv66wNXBrTxp2Qk0ZFN+8vJsRW1Syh7Hh3nJGzcZnZbnnr2RMo+VoOUWEbKXa5
         d+PjnZHowKBK/5bZtbMR8v9s9HCaQJ/BILiA2LXXrr79MyfcJ8q3CgWoeU/uA+skXY6S
         quRA==
X-Forwarded-Encrypted: i=1; AL+hErFunjHwkjetLRSx00nSICfzHG7d3dhoCVKMqDrXOSvRAGQm06zwPtWd6SVRIyozGU6TbXacgJ1TIBA3sc/J@vger.kernel.org
X-Gm-Message-State: AB4q+uHeGhH33jRb/+xqpVZxtgfAAT4CZrR5VTFDbu6uaf/NhE2b1Zqe
	SkczyWEUOdk61t7IWcv/jTYdqiVlAva5gdH3oH1TWp3nM1txmJA6Sv/uwSNcUzfHHTvH7OS6Y4V
	87xRu5I5DX//6mnt/HtNL0yJABHmHjcMdC/T8kJaX5/Q=
X-Gm-Gg: AZFdTZd2/udxqS9c7ahV1zHtjFybvf9PyizXL3yOxeL3jMPBfqkPTQKulPsOJo926Qe
	HrFATudPhSU49MJlxddmMjToibgFIZuTmjO3m6mhNNiq+SYCIVj8Zv5kgGqH/TB420kO9j074CP
	eRMOG0Gh2+RYVqj9hqxDE7iVHa+0DK11t+nhOIWlppe7AJMzjejbOrOVNoUPHp4N6S8R54XNcXa
	46EGKY7LB7bv4pxdCYKwS0aib61Fcjrkoph5+ZsVSUDdaJhmBo4luKnKMEUwYoifH1iWRsoC1Ar
	6SWxAh5jL7JWmGXpPipwuSUjEHlG0jsFVpW3QS8oukGa7GQyfje3/SA3QZTqGPHmM+TKiKE1llt
	8hCPp2u+cClZlDSZHfJQ9p3UtiNiv65y+8nETI17OUDdcpAuzIrtdp5k/6iE=
X-Received: by 2002:a05:6808:13ce:b0:580:3771:bd3e with SMTP id
 5614622812f47-5856877add0mr2144022b6e.4.1797724557569; Sat, 19 Dec 2026
 15:55:57 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218220842.97513-1-vdubeyko@coreweave.com>
 <ayWy1VwicI2CWpl_@linux.dev> <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
In-Reply-To: <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
From: Kendall Clark <k@pentad.ai>
Date: Sat, 19 Dec 2026 18:55:46 -0500
X-Gm-Features: Aa3M54qPRcRgBRBbM2UjNDvg5ynH6nnjSBZX-RFjHl1lhdIlRPa7a7PAlJrzFoY
Message-ID: <CANR4Qds=kqfT=X1ZDjRSVd=f4PYyquHtB-idomTmRcBc+Oi0Bg@mail.gmail.com>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling on them
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Viacheslav Dubeyko <vdubeyko@coreweave.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, sdimitropoulos@coreweave.com, bly@coreweave.com, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>
Content-Type: text/plain; charset="UTF-8"

Follow-up on point 3 of my earlier mail (our storage-engine load),
now with tracing.

First, a correction: the host was not busier than in earlier runs
(guest steal 3.4-4.3%, same as before), so that does not explain the
reader p99 result I reported. At 64/256 MiB dirty limits this
workload does not hit zero-rate memcg throttling on any kernel, and
the reader p99 is too noisy there to say anything about the patch.

At 4/16 MiB (the setting of the PostgreSQL "pressure" runs), I added
a trace_printk at the pause: label in balance_dirty_pages() that, for
each task_ratelimit == 0 pause, records whether sdtc is the global or
the memcg domain and the pause's index within the call. Same
instrumentation on stock and on the patch. 8 boots per kernel, 3
loads per boot, boots interleaved:

  zero-rate pauses            stock     patch
  memcg domain               90334      1476
    first pause in call      83648        13
    later pause in call       6686      1463
  global domain              30025     33519

Per boot, memcg domain:
  stock: 10575 26929 9390 2380 9691 6083 10991 14295
  patch:     6   248   80    3  782  324    24     9

Every stock boot has more memcg zero-rate pauses than every patched
boot. The global-domain pauses are about the same on both kernels, as
expected: 16 MiB is simply over the limit there, and the patch does
not touch that path.

So the patch removes the stale memcg throttling in this workload too.
What remains in the memcg domain is mostly later pauses inside a call
that already flushed. I have not checked whether those are stale or
real, but they are about 1.6% of stock's memcg count.

Kendall
