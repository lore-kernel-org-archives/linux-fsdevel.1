Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513208;
	b=LInApY3yYiXmEnS6ZqLjlmPy1F7P0sVx7lJi1Dae4AsNg2L76Y6rdvuF0ETjz1xZJ3Z4
	 QF9Gp7jMx+IK1LYUXm83lHG6KFyQoaWvG6PoteXwTcJr85ezE5qtq/w9ZYyQphrBFdvFe
	 eT6jsYh+OTHVHC+cO2fcP96xqtXZInNEkBbREPHDgDbhYrU9BEn26GTz4GyWkvaleX/iT
	 b82YxdydzTk9d4kcqS9Y5/fnQrH8Vh+9ng2D0co60g1/7yExHXw1VrZnHmmcFnWYIrKrg
	 Df9PXRBqksWUMKhBqwgbvWwzKnseO4nkV0Fhu5gh9lRJ8W/I4imTMjBGm9lP/ymfyQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513208;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fps/sOJTD1FNteE1k2m+qlpyA0XdfaUKs5oQBv8P4Pw=;
	b=B85Q9KU3WATeqCRXBNYtL5ntz4l+COJ60PXCEzHBXD7PH89zXNR5Zk2Y0jufIO4MeWYm
	 FrnRs30AdAWj5e9sPzm1x+Y02tyYNYQe4roOlFTXXN0P6t/i+Dn/btDlYaVtdoasoJ+b6
	 G3F6ldn1LJuvfrz29KTtuKUKKtUaCpvuzTkcvQGgTgAUmLkvncn0F6dgpof14tyhv6Hib
	 2RODP9i8745jVh+hbzdC/+joIglpmmF0CckBj6coHj19KTRVJh+SRI0zygo9SrSXKtg8a
	 et/glhlW82ziKff/xMwINMzZ+xDPFjk8eGm4zR42bhp48h39L0xDgs4vzfvio/fVuqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Bfpx8mlH;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KfunYzCO;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496E3606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 23:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Bfpx8mlH;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KfunYzCO
DKIM2-Signature: i=1; m=1; t=1796513207; d=talkjune.com; mf=PGIxYXVqeWs2
	bm1vbzNnenFpemR3enR5bnU2amM2anZhdnc2dHFwdXlnajVsc3pndjR6a3FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:PV7CZCBVIe2A/QNKmHwMoZcUGVaj74bcVYfr3E0nvS9QqBA+Ouob
	RFI3PRHyh1gfvN/8QRK/1uwTljrGreslxzISjUs6nYWkxSj31nw3zRzmV1BKTojCdzuJSs0z
	oKUR7pwqQU4bypqTURVF+BZ5Oda3o91oNqJZIGhXrcwygy9F/IaFoRAjiDOdZDA2fQquD9bh
	U3arJuqp6SB4eM6YsEgEOIdGW9mif2Xa8Q5DnkJaCW48VoYzEow1k1zZhkQJW7Id94kNgQnC
	GrWeTwG4fLKogsPmzhMkVjPtJWcV5/c7N6We0CzCOh2o0FK3guOCXRoCqXwHrVSTHicaD4Y/
	Vg==;
Message-Instance: m=1; h=sha256:nUhZoZjwTsqYQoePVhJlXbPUXU6MvSOzqdAHVfQT
	FC4=:P5rE5YbEy66g2Mp3AVAVBWhUnQsD1R6zGnBLOIw+Kt0=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513207; x=1797118007; bh=
	Fps/sOJTD1FNteE1k2m+qlpyA0XdfaUKs5oQBv8P4Pw=; b=Bfpx8mlHsd0VwN5w8IbdVLo3z47
	dQJDsxL683F3gGnyOIuvPOIJ2H7tUbKeYI2vQZ5LXSep5Qt1E0ONuwW2keLcy9QdZ/f8bIC27KO
	fMUfAdhdcLyAkrHhMstMhK0klgd7I2MPsGhj02HImkQkb6KXGtshFZivkig8EheXom2EV4Vmz7r
	kgn6vXoVp8xiKEmYCm0qo0n65HLjGJ2u6J87VIUtWUa4HyQBTjFwLVIsofpZlVUjPV22XqZW9BG
	3Fw8GRRGjtWbQOVVk2pgkRzn22W5BkeRDGPdhRBlgOXmp/T7b+at4V1XKh8MDraXpDqSzeQA0z6
	HmIerHG7fXkEaeQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513207; x=1797118007; bh=
	Fps/sOJTD1FNteE1k2m+qlpyA0XdfaUKs5oQBv8P4Pw=; b=KfunYzCOivgXm0hMUE4T9GX0dXX
	GQaLSpJT8FcPMm9NzEgoOQ0XzEW5+jE2RBJnvI59Y0ZaP6wBWNbIO4LBhR3MqFYlyRwL8IOOGw0
	YqKY/3wIN/ncB0TvzCDVppGAH783AZYIi2/3PDLq5qtfbieQcjovTujh5y0UX+A72tJedtpKiuH
	Fznv3uNtxj4luNiFMf/lS+zRbgM8f93TgluzE5XxSkaURbg5NlUwBWlaIHCf6RWovWUWd6vyHkU
	+LpXJM3FRFoEH1sZQb9/TmZTZ1DgvNAfHXdgwtJP7C0WckIiqxObvdtu5sUqCo2z26HlPFfjbX3
	iIkX0icSdLVftfw==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <nm3jUvJ9U7WV1h7pVtfQiSQ2fqS6LivuHHpH@talkjune.com>
Date: Sat, 05 Dec 2026 23:26:42 +0000
Subject: Re: [PATCH 0/3] coda: check and serialize Venus replies
To: "Jan Harkes" <jaharkes@cs.cmu.edu>, "Christian Brauner" <brauner@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261205232047.fpt2h26fsn4oamli@cs.cmu.edu>
References: <4tunabGBgBhPxJPJjae4oObi5JWoQRidatkh@talkjune.com>
 <20261205232047.fpt2h26fsn4oamli@cs.cmu.edu>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

Hi Jan,

Thanks for the review and the details on both points.

I will send a v2 that:
- Reframes patches 1 and 2 as defensive checks against a buggy or short
  reply from Venus and drops the security and Cc: stable language from
  both.
- Fixes patch 3's changelog to describe the actual signal-interrupt
  window (after the request is unlinked from vc_processing and before
  CODA_REQ_WRITE is set, leading to a double list_del() oops or a UAF
  when list debugging is enabled with BUG_ON_DATA_CORRUPTION=n), drops
  the inaccurate timeout/post-CODA_REQ_WRITE wording, and notes the
  vc_mutex/mmap_lock lockdep relationship with copy_from_user().

Best,
Mar

