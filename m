Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713436;
	b=QRl2CVTghgX3NXWYMFfCIYhBNWapPS58apMFWyB7ZGmDlF2B0FiIsSJIjHhqDqWRDlbv
	 4RnR9PuEOQxottu914z61M/HEt3aj+JrtWDX0XoJiEzV7Zz7L8IelPmj3mPgxGaAnBc1+
	 RKMf3VbcoGxsuJZbS2Fg9Hu6VM6Jy+agV9BH+rj29kkU0US8w1gDTY7tN7XQ4eQztBn09
	 SXtRLq8dip7mAIJRwCmlGyt+3u7ijnEoMxo1t+FHkf+6CxPW4+qahSuKgEnctSNdP0RsL
	 P1BMghWCr8vilkK2dXdl4vChXabiJEh5uCwYBlMAXd77ntMZT3FLQyjt6w9ELYGcIYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713436;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=iaduYdrun/EGm+MBy8fSy+mF6pzVI+MbFL/p6ha8098=;
	b=5qeWSuLXlclOceQLGfVWWp5ZsdEz25UR9g3TYo/VFgo9w9ZQqWAquLVlV67MABrPF8ZJ
	 m44zIXalNWf/iwRh95APuIsEQ3qO9HQ2WPXdfN6TG6ZGvXfJ2IyRE0Y6jSk+T4vX8VqMk
	 KM+vJnWaFledJCih5LEX2cQwWKQREjjMtgMzd9UB7w/8VGNv6zdYjU2bPlWLWKVkq8CR0
	 7nPvGEm/6H5nEPqpqIKEK4KNb1oG3JSWaVoPjeycCOK6qGLY816aNXkTH98Umf1jhkoET
	 RLWhghNJwvKi5h/mcLuzIFFjT2b+HIi6RK1L44fk2aysF1KpurIO7u95ZuJ80J79lfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=JHNjzgDk;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C1E606A33F;
	Tue,  8 Dec 2026 07:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C1E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=JHNjzgDk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796713433;
	bh=iaduYdrun/EGm+MBy8fSy+mF6pzVI+MbFL/p6ha8098=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JHNjzgDkIJax1YThjDoIkw5hdxxuMO05GlNBxAa3rRpEfpEVZxYAkgjA4oJRNLz2c
	 sqGSqnQGiApv1h9LLsmwAjTomor4RxThfYZwJhi3zOTS4lMXmEHU5uG3U/lQUUFEK3
	 EehwnTKhpEr6w1Rm1Ntd3osU/mfnnvoY+HW90tKOaGgB3onZN9SFOYqyYt//ZjDTSi
	 +R8MHNKpiDwoFqGIKIqLDCbhL5qeWe/IiV2mnViUUqVBclwapmwsN1rU0itX08bsQB
	 aV2FVw9K4qtn7ochBkhkBYQ77jAbQeToT/BVxEH1p63MigAPx3B82Xu6vG4kkpioQ/
	 1A9CUw4/7Yp8Q==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 56F056062B;
	Tue,  8 Dec 2026 15:03:48 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Matthew Wilcox <willy@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Andy Whitcroft <apw@canonical.com>, Joe Perches <joe@perches.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Dmitry Ilvokhin <d@ilvokhin.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org, 
 linux-leds@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-hardening@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, Miguel Ojeda <ojeda@kernel.org>
In-Reply-To: <cover.1793027261.git.d@ilvokhin.com>
References: <cover.1793027261.git.d@ilvokhin.com>
Subject: Re: (subset) [PATCH 00/10] treewide: switch to __nonnull_args()
 macro
Message-Id: <179671342830.3873934.8249177906384712025.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:33:48 +1030
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Wed, 28 Oct 2026 08:19:39 +0000, Dmitry Ilvokhin wrote:
> Commit 22302af28d3f ("cleanup: Annotate guard constructors with
> nonnull") added the __nonnull_args() macro to wrap the raw compiler
> attribute, keeping the attribute's quirks in one place rather than
> open-coded at every call site.
> 
> This series replaces the remaining open-coded __attribute__((nonnull))
> users with __nonnull_args() to standardize nonnull attribute usage
> across the tree.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

