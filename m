Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306606;
	b=Lx2Ty/HBjRBUlmlQp9fFlgNqKfRb2apK4DYCz6Rxrhn+KIFRV7RpjDwVr+q5g3gVMg02
	 2AI8rV8PapavKvCWNbG76XBXmTrQ8hw9h7AlBBlYoM+i7tCFjVN7uDYEXacIoZ98uPLIs
	 McorXDrKNlt61iBKC0zQkrWl/0qfXgcs+EYJbG/KE9Mfhql7wW0HvTmOJ1oQewb7+2bOf
	 GVetpC4UVbB9DHKKeNNZUIomRknvtiYzeDq1WQl+hjjUwU6I8YtAnABpwVy0p63c7ZKYY
	 IRbZKJ2gXwAUins315asAK0PF4kl1OQ/Ik9MBCyg2OxUvsn1sHMPAXMQAm+GJuIc+sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WpwuxYm9sfLTuKfDOjDJA04M0fMlLrtg05FIONYQMAs=;
	b=dvwldusRXuo4Xu29mkqGlQIs3BuQ1J6eXOTsnWVbSdOMxPLiqIHPDBszydHHzN/nvptz
	 /9yRIF0refvQnH7AHuHXYE0nTEG5kwriDjdKCsKhO69DZ+x2t//i2CbxnMx9si3oy8BzG
	 01aM0x7sChlIxtne3GTu7ABQ1IzNrgfiDpvv+iTBOkkAcOtpWg87hAe+/6G6zST8gUwg6
	 NlBgksg6XVZgpsbS+T3fy1rAu1IVunHEzAC86LePfDCaerHRfZY/q7ENjjNIuWtV96+tu
	 BooAYOMWA0q8mZkFPvtm71N/D+5bDXF25VsbYuSl7fSvAv8GNInOjm4k4KQxCQ3ffRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=lcVujYTC;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFFA606A32F
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 14:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EFFA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=lcVujYTC
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55e297d7a51so5269521cf.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 06:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796306605; x=1796911405; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WpwuxYm9sfLTuKfDOjDJA04M0fMlLrtg05FIONYQMAs=;
        b=lcVujYTCch4BCn/dT2j51Ja+B22Ot1MtExbqnw1gIx6AIYV473ZFs2wmMxVFEAxipV
         3f5slFBCRz9glnM8yMtDU6mOvL/tDTKVVLhVBuljKBln0iBgMyqW2XJcjbqlFOy0ETFh
         DZUYM50v0lfLvVt56wCqHASse4CifZE9MCEeNKq5Ijvk8jhlR1/edjNchTG+3+L6zJh3
         jKznLLoCvGmBZweGJu1CCImZ7ZzjQ6tLmqLfQTYB8qsDcVSAzZpXufnoMmOn9agp5mrA
         9Zn5RYYDlxSUy4SqHrvxM1iEicrJHYa7/XgC3TIFFLVMKEXt2T39DNpx9mtXMRJJDVO/
         t4Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306605; x=1796911405;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpwuxYm9sfLTuKfDOjDJA04M0fMlLrtg05FIONYQMAs=;
        b=ZhZcght5knvJxDmC07MBIZFYV6lcp6TO+hQ0TBD3mJGihotMnlTAYB7nRv51pFqllW
         X7ZINoSmQnN/oqhQyIfgqJap++c4aLMkN+9o82VcXiqL9fNL7N6qaj5ZyEVkz7paK10C
         3B0Gc9AY/WbeJcG6E8o3X8XrWYbMzxO070oz6bIOUn8XPvXSOf0Hv7u6zw0pOqcI+dOM
         slHoeewtF/hNRTTpeKHTPccVQrdC2d5ypd6n3por3+cV/IUBnF1SufncKJ5IRQ+WH0rR
         LRyoTknq+fQP3fRBptSxNwuvPZr9eLH7FxRTkUWNwwiDOVgyWzjvVf5dGYO0/VCw7eGs
         RmFA==
X-Forwarded-Encrypted: i=1; AL+hErGQ3znBFjqWs2w0VO+f0WhFTHIvRUlC6J/shNpyoxz3Jm4dJUxF4iVyAi1dwX31pZBI6HkmyWOdtW7xRIxj@vger.kernel.org
X-Gm-Message-State: APuU4Z/0tNIv0VHxzq+LchDGzrZEHZzKQ7uTWNTyZlgcTlpAMPf4Iaj4
	5QdN0CQfzbEkQtqdxob3RcbASPsGagTUkyXM9Ds9GDK0EwhX0ySzFoipMuXY/YA36A0=
X-Gm-Gg: AZFdTZe9TWvbu2ZUnnqv2IgQv8KyUuVsFlu1nL/dIkN55hFq5nCJcZX269fvP96JoCg
	grpD34Lai4m554IuLuiTiJw7pNwKtWVdd6lqek4azODxhfkvos2S7Z2oY4JtUg7yFnMg/YRKGWy
	qUeE6BIfCsv3dvhpmfgSYZtt3/Y3J7Iou9eeb+gH+nXTzJsWRqsbiq5gyepagDzymdJeAUeEZuC
	T7adNGt/FZIofomJwgZj05EUMDWj4THJS4N2g+7H1Q62h7/AA7mTt8yFvOnF5r2zMQz6Pqk5ipR
	CEAXktDeLDkHhb599OMf+3IGFfL5KPb1x0Xk9uFid7ldMmUmHCm7ziuJhnaszJ3cO0HdQdtESzs
	I+6JGoZcCaA748Mhh4SwNyTwC68eVu0tQnI81XSxHdQNjtRCaTL9BCQ/x9zZpxZK7n4Y1W1GCeS
	UAJhysHbGz0t2p8oAabaWEfRlCQXG7g3DBSMFGi3wrrgF3NLkB/zl499cBvyuxj/8X5Nla5M/08
	fXm623L8POQHFGmrkQGx7zCKCHITf5Rk42Vr48YaB9s63qpcBUt0uIObyALU07gpiTsfalQ+F/D
	YLdHYfB6JHsuL0fVl/mz4k1UZA57BCEnmtff3fqmDETjbP+/7+K8aRle+8dSSstj+EX4bOazdeE
	pN1iq2Z6Lu9Bp6f/HzDfUqJ0PQK6j2zfg8KgNT2g=
X-Received: by 2002:a05:622a:2507:b0:55d:535f:fb26 with SMTP id d75a77b69052e-55d76a2070fmr824067431cf.40.1796306604770;
        Thu, 03 Dec 2026 06:03:24 -0800 (PST)
Received: from localhost (pool-68-160-167-46.bstnma.fios.verizon.net. [68.160.167.46])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882e2c6sm365503251cf.12.2026.12.03.06.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:03:24 -0800 (PST)
Sender: Mike Snitzer <mike.snitzer@hammerspace.com>
From: Mike Snitzer <snitzer@hammerspace.com>
X-Google-Original-From: Mike Snitzer <snitzer@kernel.org>
Date: Thu, 3 Dec 2026 09:03:23 -0500
To: Christoph Hellwig <hch@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>,
	Christian Brauner <brauner@kernel.org>, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH v12 0/7] mm, iomap, NFSD: stop DONTCACHE writes reading
 back shared pages
Message-ID: <axF2q7AuLuSzQ75M@hammerspace.com>
References: <20261112190911.84702-1-snitzer@kernel.org>
 <iushs6l3mjqkq65srej4gevaf2oeazy5j5miaipy6yxscetzjd@d4ti4qgbhman>
 <avtr9YaUNyjGHk4h@kernel.org>
 <axCkYqYo0E4DzscV@hammerspace.com>
 <axE0vh_NJDG_pSM_@infradead.org>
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
In-Reply-To: <axE0vh_NJDG_pSM_@infradead.org>

On Thu, Dec 03, 2026 at 01:22:06AM -0800, Christoph Hellwig wrote:
> Hi Mike,
> 
> even when you drop me from the recipients list,

Yet somehow you managed to slither out of the depths of your ego to
continue your simplistic effort to taint work that you didn't even
properly understand when you were given the respect and opportunity to
contribute in a meaningful way 11 revisions ago.

> all my points about forcing this benchmarketing code onto the kernel
> still stand.

Handling misaligned IO isn't some conspiracy. Please stop your bullshit.

Hopefully Jan, Matthew and/or Christian can see through you being your
worst and realize my changes to DONTCACHE aren't the big bad you'd like
them to think they are.

If not, fuck it.. I tried.  But do try to suck less Christoph.
