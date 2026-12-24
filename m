Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798102264;
	b=bJesQeQtVU0ejSOonIxB5REYkjIGq34PR886IOACkE084vzVcovKPwHKCwiNXyvZf+dY
	 N8VNuqM8HHgd4adhMmTR0vMmNYJwbwk5P/BIi/z+deS4yyLAFiEAcDWTaoylNIIXSEGHk
	 WRs7IYmFkgfg0k3Kw0xT5DXlfPViklhlRgjyvMAo/ggminnzeZIecXtJ/URCNVpuze9gF
	 xUSR83G8xj0VdC8aEnXm/16Rk+1ZENkInT7114npZg6zZyAF6q9xjh3UVUnsRnK+p7kQ0
	 2St3ELP8RZK0gaXsVAAgJas3ivvcjQBvFg1DGkJWNbINEGVgtHzueKbBPkIWwLxV2Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
	b=uzUldatYXpLc/skOUyaVu7+CakfhTjxZKMGfqw2sn6D/O7FuwIyPHnhyauKO0szyNVYH
	 jrekjkVNjQZiWFfJaN/k8oIkF2oqHdUFNhSHMrYXdHYTq3ABjKP3V3inKpeueM7cHPJGh
	 un3sbhC3dDbmJXd3PIdaw1OgWdZyRbochX7XPNnyMxmdEr86wa7rOlo5JpKP2iQdPXeu4
	 vLSZtZE3peuj34liSB2LD7dW9VGLJ/agToMyoj46shzMR8+Cz2uzHiA7OvfZS+SniD5Vz
	 jekLuTcTyLJL834FtNSNULM2/SK0q8t1q0+TczYNDQ4g4LsI5lRbOfRxAFkGDMuG4jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1e6T1CS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4F7606A321
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 08:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D4F7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1e6T1CS
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-518a783d3ebso441400fac.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 00:51:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798102263; cv=none;
        d=google.com; s=arc-20260327;
        b=A1LulTIcaAvK+Puqn9vQw7Mm/RtV8Hk/WmGUasicygpWjQY956l40MIG0kSiPu4WID
         Luj9aca/GAgYFwAoHEVygLA6s1NE/uAeSO8xJKjRMmbe5rHyXvVNPhU1lWeqX9M23WjA
         3qTXXGXGL4infhyEz4ZnB4O01uxCy4bRHyXrSmg0WUYcFlZEf6ZK27yhkWhxcyz5+AVo
         oaPhWnGMK0VCXdQqzNLYtjKRUPYhml5EI0T661GGgQ+9RCwQm2jLZ25gtIujbLfHjyNc
         eMMUSdJ6mxoOUulKEkNGoK/CGJ7ro/xoMXzYiXWcu2c3ROK1frNvSSVWSmMI2jhtffyv
         ZT/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        fh=nmfH4cuQSkRcEk9XteWN/L4TwwTl3bVmZwCd0zW0tuQ=;
        b=QwI9zFNTRgc8zMSuJQFkauYync/UnjP8ZsXeOV/Q/ek/RJ2WtygGvt8UrX/vCrViac
         GkgzBxuoVm+C6pVW1YmKEJ6Ctjfgc1XOLTLG4tqweuBa+ZSsiqFLiuOw9uB62YZjGxKK
         9NVwfOLRio5foK1sGVbvc/zapG32Km+yFRVf/9fWokIeeYEIUekUcOr7jVzCGzZXHURz
         bamh6ncB+WDGY7p/lGe0QltSfWOuYMCT/0Et86Fysq1DFlS2gITBHuL3f0LCscGDPD9a
         pzJewemRsmSKzDpMyUiMlgQ7daCpse8VASscpZsPwFSKFZOT9xSV2gSxYB/fYuIo1aYM
         0b6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798102263; x=1798707063; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        b=R1e6T1CS4jce9Xs/gH2vq+rX3OIsEduUe8imrFE2uQloDAubUkxVvCJ7dWQ774hWlQ
         sdWs/s5keMjBScqjnRolbaPCcj+onCVZZaqnJTWpT4mir1SFZ+dZcTySNAeQnyAhabXf
         8IFwvpkU92Z/BmSPWMoJOf//7loE6Tr9JCi1extSpn6B7KMtAwfBPgq7iEwetxFcC7Ks
         Mida3/fcWo/54e4z0oaWpl+1OLdAG53NNMYcM1O7T7n6YU27RIj4waPegZ8dpzrcJ2nD
         YctTdJlgiiL9CcyLu/rxVP1dAzgBlfgQZcY7XTB2qh0grSOrMe1PurSQ8Fdujg5GRyta
         nJJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102263; x=1798707063;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        b=SXFl6Dw1+4SAnt2EkOUDNNgbsNnAPpVN/zmM5fldyvmMUIA9fGzfl44/EEJVAXfaYf
         eyg4L3drESHK0cSwO64ulFyNiLq4JWlzVn8/hoNGhiktBYsEGtLQImcu+4Ti4twmifS1
         ef3q6KbdFwvRSyya+CO1vFkJRxeFUqZdvoZQn7F428P1iLz6z6TYsvoLuiYfOKfKzSpf
         OE1OslXNs+PSgLa1sgqv/wE525TG8F1mq4brne1irrAnvB5kkNF6VKgS73qQJq0Llcdo
         geNRIfKLemW2Ak+3gbzjqm60jCqVlc/x74KXQReyp4C/XgvtHOSMFttGJnEtwVALuyAJ
         0S6g==
X-Forwarded-Encrypted: i=1; AL+hErG4E6OXAIqjbs7vmtLJDrW8RmY3JvwQ2Xkj3QgH6gLbvMvlQLOdz1m1aMprNra5pLwUBIgkKiCrUCQwy9+8@vger.kernel.org
X-Gm-Message-State: AB4q+uEVJnnebxHdzfUT+VnN86Hb3U6GcjIK5PvG+mtXhmqFwvxMo2oP
	4OVejYvwoKT9N1s+sqLJeKC2+bflfTNVCi3/5VUZfsAvaVM9niCzYN/M2ctFmJ8ULh/dRj6WC1K
	0nzNEMTIfc2wqXykkhmeEQfInx0fdE+o=
X-Gm-Gg: AZFdTZeeymewlmz3DDdAzpC56GIw/oeKBklODeyd/8rHgxRt1GLA68qoEoJ2Ccxn7To
	4uv51ui5PaSDIV7HQ2vhj74mzXZSqQRX4GfVY29oOvcjcwrtRuKyabxnVjj5sX2YDHVkB2lpzfo
	dQcLHcLLeKO4z0a9s9ir4XJwjcvsGYeHMpOCOhXMnqG6FCxcpHh9DEFRyyZSYYdtZEhKndoyYQh
	bKQX+WarxS1PXBz8FmRZpdzoVJ4fs27vMFb7z5MhOmVjhGS63aF3YEWYAGeC+ijjdORLxxU+pKQ
	Fi1gu+CmdSX9lZ+OzPqzbhwZ7C2upRYh6za1zC+KaLKYxV7ritZZT0HP/LtzznOq1WI/9OYqwss
	9nJnb+NlNE4U+iKgT2ORmRIveBVMcbHNIo+srkk/olWBwMucks4FUcr8+BIAGkiB3EfmA6stTnD
	1dnvCEy761EgwJ9UNJgfSjd3TCl7rWIw55aCRer47k4uscqV6vffNPxHFmB4TMNULtyJbrl5R3q
	FiN8DoERZ20Gn9kP08/cG2gEZqtdYya/EDcUw==
X-Received: by 2002:a05:6808:5389:b0:4ce:a4fc:a848 with SMTP id
 5614622812f47-5899b58f129mr7140436b6e.6.1798102263131; Thu, 24 Dec 2026
 00:51:03 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218103344.46366-1-dennylin0707@gmail.com> <179759561187.979496.369644725618673963.b4-review@b4>
In-Reply-To: <179759561187.979496.369644725618673963.b4-review@b4>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 24 Dec 2026 00:50:52 -0800
X-Gm-Features: Aa3M54qLwJO_MfYUdU7WqMYBZnFXQcFJlayiQ5Ixotby3R4Vx2T_N5cmTUQiPt4
Message-ID: <CAGEkeHdi8U1Bz0t5+U1To677EK5vdg1WTOF=5M6T7KSgOUKK+w@mail.gmail.com>
Subject: Re: [PATCH v2] fcntl: store the thread group's pid as the file owner
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Alexander Mikhalitsyn <alex@amutable.com>, Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	Amir Goldstein <amir73il@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-fsdevel@vger.kernel.org, 
	linux-serial@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 4:07 AM Pavel Tikhomirov
<ptikhomirov@virtuozzo.com> wrote:
> Should we have a selftest for it?

Yes. I'll send one as a separate patch.

> This has worked since F_SETOWN_EX was added, so failing now can break
> existing users, and the patch is marked for stable. Can we also accept
> thread id here and look up its thread group through f_owner_tgid(), the
> same as in F_SETOWN?

Yes, done in v3.

Thanks,
Hungyu
