Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240209;
	b=PYP6CK5ubG0iDRTYkg2hWB8XOluxfSuJf+Tf7fqDgLH9f0jul0RVU9ckis7xFwAtWACj
	 X2QvH4drDJDf6cL9YmkrkJ6zGf7rHy6H2wI7XxPq6X5VoKRPweZLu9bUqGZMFfM5to7hu
	 oVyxlUTNDxmHQspLZp26RKMTgDvSDokBKF71qgx8MX1Jadn/qeSbZDWreOp2nKxH78idE
	 PnNZCsWgKjsaFz3zLW72lTrjjDAUspUrQldD3MIfZ8bBCaRRcnhMVlfpHoygko/3Kkcg4
	 gtIvsnB0gTZuBCtP/xMti8UUwDS9sQAIG4/gkEYfVpELfax1rpiJ98AJ593mGcYRKkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
	b=UIJuSUInlMkoBqL1Xj8twZ9aEzoS5zibRv2FI62Tvf6sOLFvKlw7u6kugUv4Gk7ZDGFS
	 BJQdH1PmFjFvW5SKFIB2Fi4RkA5365sUuQIVw/WTkOQhuzLwsDbKZKn6aiqeZ46lL2J7P
	 F1M9ko7osD6dZQ6B/7s6QTZZiWtQ8N/yuaxTK0ksPB4jFHYyu9cqFSZk7C2uS94H4FZel
	 x4nOPo8bqdx0xGEQYnUEhP9LKyDv3tuGM9oM2J+qi5Zpm/P4N6zTzzac4x2G6LZnMnXlN
	 zBCYCTjzsbQz3r+komjEhR5I67mx9xEmIjS/Id6OEh0jlkTBynlQfZTXcC5+D9Ne0hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dI8g7+IP;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB460606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 09:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB460606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dI8g7+IP
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so25944225e9.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 01:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797240207; x=1797845007; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
        b=dI8g7+IP1nXzln2W8j3XPBY+6tJpRhc5QU41jEqE/9y2KBgC45g6ic7ccagFIdnpbY
         aMvt+uv4VowMNuu9ZXVQKmloH9nRudLOdrxQRWwa00VjHkfx0leYGac9GarR4AmalX7K
         if2vwpjg6VaiHhA25szY9Q/dhHNs4SZQJ7JxDwjv+5HrnM1+rZE+Tsqnp7kDwf/f+Gs6
         ksWCtHr60sVChRi/YiFYZ7m77CaIppN838WRo3790cQwn8M4NLOhCKZd3bWFjaSXko3g
         VhyiKiBry+n/Vn1kKWzo6uXP8T4SztODqll4XoVKGo11+4y2jwkUw+MCk6djPf/aEPHO
         E7Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240207; x=1797845007;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
        b=vEiqOGreIuDeBx0NGlpryIv5r5eFwK7Wa5dCFn9D0EjsGp+D6afuEi5ZxnGx103Ava
         j6lvZ+DvcIKwZckZjuIiPcIWqnp6NJXj+9zB9llaQrJ3KgCDElZxh7vteHoC3097xfdS
         9Agl1uyQkn1cVLRNkgLAOgkMYUQLLJpa0XwnzDIABnhjKSpNpPvu92rM4f7622RgKDRY
         6pxFy3UF0FGuDqUSXBIZGi2UrbXM4lkhGf/33E+WcYLj46jUOlS+1QqlPxuN5i7ttH+R
         Uc2jUQJY0FfkK7aWx1+d9b1VxDg0dsr/Jt6U1tv71T15NDNlg5f/gBQI39CuorU2Xhq8
         n9OQ==
X-Forwarded-Encrypted: i=1; AL+hErHS8u2dRcaG6rUafsqU3h7FJCtfjoh3I9CbON5IsOJZ+AyrGKTS/8aqrGvJ+osZrVOfRJs2vv/cREfW5Q5C@vger.kernel.org
X-Gm-Message-State: APuU4Z8//FgeD4dJiPEQ7gT1f3+aHp6peOFKxDZFPHQT97eirfxdF/97
	pSqff76WYeB/kPcQtZ5MdllLfGNn839JO0O8aX6mxEdeFd/j6bqwOn4t0qs6co5X+RM=
X-Gm-Gg: AZFdTZfNPoYZEcMp8i7VFVbjFq0XpcfCJGUqsvH2slrp/XzpZg8Ic24z3AgW3SdnOxk
	L3SatW2CUW9xT2OTyaFjqBBlPX73e2fjQGS0k34WX66c8qNee9DEd8qdSV2TbkU15F7LQ3ZYabx
	pe+bAVoeNUQ9qZc2IjRx7YRdrmpGnjB3OI2BkDOM4IzfCdCmmyLq8ToD6pnma/CS/5i1iVwcvPl
	6Vf5lM6xihWNoZZtY58AdODzN5IQStPdmvgV/HYY4sjMRqYCezlqfQepzThLy3cIKv2CSgTsOXP
	2+CITSbcgSVlqa+mBa/CE97aCI1/hxLuMqsDk+8EdsoCKQG/hqQeUgrZ0rFJELRj7UPU6QcraPH
	i1T5meCdMn2D40WGpkaghixaa2JENpK0h4flScV/wAHj7h8kBjcoUNdk4pDjvsAoT3YWyhUFPVm
	lFcIjLTgVE7NE7ofsjUJJQPPzuDBYjDRmg5qR2H7zoGpq3GTV+PS5EDEx/wAjKcCDSJJsHUQta0
	FhA+o6UeQk/1PZF/SYkqe+cBUSh2wdZtvWdMevy6YEUMWpGYGHEgT35TFjCDTowXrLz7F+P/HHY
	KsWHB9d2xm3SoGwkNN+t
X-Received: by 2002:a05:600c:3b9c:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc368b2c7cmr119433245e9.32.1797240207239;
        Mon, 14 Dec 2026 01:23:27 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm8640285f8f.59.2026.12.14.01.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:23:26 -0800 (PST)
Date: Mon, 14 Dec 2026 10:23:24 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 0/2] docs: filesystems: proc: Document the nbcon flag
 in /proc/consoles
Message-ID: <ax-1jNwX3AfIjHtz@pathway>
References: <cover.1797013080.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>

On Fri 2026-12-11 13:34:14, Chris Down wrote:
> Document the N flag in /proc/consoles, and while there, fix the example
> output and the description of p, as John asked.
> 
> v2:
> 
> - Take the example from a boot without an early console, so ttyS0 keeps
>   its p flag (John, Petr)
> - Add a patch rewording the description of p (John, Randy)
> 
> v1: https://lore.kernel.org/r/5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name
> 
> Chris Down (2):
>   docs: filesystems: proc: Document the nbcon flag in /proc/consoles
>   docs: filesystems: proc: Clarify the p flag in /proc/consoles
> 
>  Documentation/filesystems/proc.rst | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

JFYI, the patchset has been committed into printk/linux.git,
branch for-7.5-trivial.

Best Regards,
Petr
