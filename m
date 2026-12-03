Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265207;
	b=30JiCnWcwupUpuFahturgutxI64r6CU3ZXvZLRYtwDOWHTIBFxRzX80+YareRlRmJcNb
	 3TeXJt3mvLYDm+MMp9Vmv1AYX2iljIpE31wM8EA4y5GEnzHEXiwmc1afqGQZSNq1glzFC
	 dfV6HgUnZhVxou61YUxsxcoDzYprkms8kdaS+GDMWmHewanJ3ntGlHP/GaAZ3DTZIJcGw
	 LuVRU0ZK0fUah9TE5YIdslaSFA9fHhWh37atiAex28nlBgo3vspRGP8lDY9Vk50O2jktu
	 7bH2LKE6Nw7x4wxYAJKe8/vKIqPSw7JBA6ymfg3yIZxlMFitSDPAA1B6mFkdmirUFvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
	b=mvpUf6BYnqSVn1/ZA4QZPjkM5CulBS/FDEJeWUMqHpN2AXeM3ABocElWrCyeI3zKUeR3
	 ek0kqJdpai4OuhuNULm8H+AljPmF0+veGvn+Le5OZqW68Ws/77tqF9sY3qL8d1Y9ihjDx
	 LPsUuq8Kw1R8c47xFw9nhVJFwkJ7aSil0WF3iQv0YfpX26CslipbRV1NmOWBhUAkQyM6D
	 3PVC4VkefDXceA4JGREfF9Wq99ysMxu/VTlv6hANCJksJq1HdxHSuarz+ygyP3G8YisWt
	 peoIbEDNJgmrOYtOl0qc2ymSSczqPe0hJRMdd1/7qr77AnSCRTp9G5hvbc+HNjzZXyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=P2Uz02+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B78E606A33B
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 02:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B78E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=P2Uz02+b
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38692f62b22so4428422eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 18:33:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265206; cv=none;
        d=google.com; s=arc-20260327;
        b=Ykb7gICjLQP/qe7LOO9m5+17VBQGOIDWWhpkXgWQaA75y/gOOZjiS2cCLu6p29P/PI
         d4xd63Oxj/gnsQdJtr83OQ0gDgl5vjcHMTDVXoYuv+WHguMTpnCBO1dVz8E4CHGy+Q9X
         QZCLRocucdodvlQuHqL1O9ZACfzAzNw3Vv9WfPEnTl1+KCU73MPjBows+z1VwFXfxiwf
         9uO98GFF1IyYVQYmCp24iO1eJR0ke0cXhRR+9cTdV05PZrDLDqsXUqMC2RRBZx2ujgo/
         e+mgx7a272QyDhkKe+Hkrf4M8ld116UFHf0QK4UeVCXN+WrQU8VRgm/FdSxqO6kGW/PP
         y9og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
        fh=W+yLIozomQQt5SAsW/vAyAV5tbkIFs3hnrWY9VBctQE=;
        b=GYqpC6Q3WUBKogJOUy/2LI5XtWvBKYDq+5TwiMeugSYWcaEXAKfz4nVEJScrgm2C+i
         6nXKkATGiWo34alpW+3gPoN5rK3t/ma20tCytn4502bjMZXljRWuSnGS5qlJ5tV8ut8A
         nsA9nUcjCZD7++uAWIpcDbKfYXmKBgk0F3BM0HuXdiIqP7rVwkQuX7ubwuppx8fpIL/o
         0k68+Xm2q/fa7BZz4WOG9ZEHVafxU13pOZY7HhAUXNRGxn5zA6bBQT+aWJQV6HTXP5lj
         VlpDuizkOzWRIJX7FA4VMD/laW0a2hHTR6DXMjgwN9GNDAXAE+dzXaGLBZWS6hg4WpXp
         YJlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796265206; x=1796870006; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
        b=P2Uz02+bySm3llR7loIJb33GK6HKxBtdwsdsHUhiZb/sMJKo70jIT7QJMeVlOZex3w
         D64hYSwjgq6PkRBymoqj5QPmIuky2b/AmNt40X6EY096i/351A5pOFHq7AN2ALx8bYoM
         9zCgPhGe01WWhoe+9OWGhnOlV60qut5OCJ6thW7F6ty0QBjicCi/bfHMgsz+0zVMF9GA
         fzWWsbOE8KWZK7HlaMrTnS9Op0ZBJ12jNlzcl2uShpSwph2st+JDsLnYOQrQgqRWMsTs
         HnqBgoU0C85tLCYouNXBF7S1V8fsr0rHPXUwiBjqcUYMrZPnVs+ym4vBSWIjtC0FjH4j
         kt6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265206; x=1796870006;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
        b=pqx7MReF2egD1yn3O8CtygociRcVZ2hZZAKqee5BEMqxI8+QR43VGogXzodxeuCeQc
         +VbJ6J60OeKse1j62DDS2zvA/EytUsPFUJHGnJdqUQgGI+K/dZNvqnEEME4P3L4L6a4/
         4pvhhzOveNkZA5byTQC2o8xNm2DVPH1KBgAVXwXpz9BFUnVbbh9QS4qHX6RflAttO+jo
         RDA9VHqzJXhziteFNe28OMOdmBLmsarrXn/pjMm4pKxUPwvAVwTVYJwBbkSQkDjFsZwG
         szcSm9zlMA8qxg6bQcgSvBUN/aD3TYRnLbOPMnixc9cI+SprKsL39sxn1hFURr6acz7Q
         +hBw==
X-Forwarded-Encrypted: i=1; AL+hErGdNVRUa6BhO++7xUWJmJJXEfIDO9Ng4LdgIU0wb6VPgeFH1CQulBKcSIQRCwzfaIAH8Q8CEB6+xvC07Ylu@vger.kernel.org
X-Gm-Message-State: APuU4Z86AfIY9EP3FSfRAQm6oVB233HCDOjeH856f6rxssH0zSvkUrqu
	Jtgri436G1kl60jzIls4Xuvjzxmr4a4dtxAH6Eb0YGfhtIzK/XM8Py2tZGUIM/VbQwaW8ttX1Jr
	nS9AOgdaDU3n3tY/rdbMbwql6z2EJHeeHGMh/Q1f2ZA==
X-Gm-Gg: AZFdTZdKU5vFKcSY4vW+bj1vts7i+E0wWf9JWKhsHGwmrYGg8xrYFehOtxKx7rPD18q
	uZO06reMH/ry5aYnq4/cnlXTaPa0N0NQZRsWDn0ZKFoCZ5RIs9SFNrH08AZUe6mnwoXwSsUniDO
	dXjmex4+hGFVvwS4h4HkeWZREyjFs7J90l59bz0Zy4DQhgaEcyfncjbPGIyQk+RxVmKtzc68cij
	qkO7fkkz7IjrNuXb+mDXlms1s98tIF/S0G8lK0BA2V31pRVYkct9KFvoAPe+khoGei6OZOnXhRp
	gZ1T5nNgPJgxDmkJWRj0c9I7cyIx4lcEZLtDkWECT4LSuGyv8GcP9aFBICHmiP0Zf9qLIbJKqdG
	Zeq4+CUjXtECFx9SOBFpRlGSTO8XsnoB3LHhXMA==
X-Received: by 2002:a05:7301:4308:b0:385:496e:80d0 with SMTP id
 5a478bee46e88-3856f55636amr46596163eec.29.1796265206036; Wed, 02 Dec 2026
 18:33:26 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201174324.5991-1-amit@modal.com> <20261201174324.5991-2-amit@modal.com>
 <axC4nR6158JWFbQ6@nvdebian.thelocal>
In-Reply-To: <axC4nR6158JWFbQ6@nvdebian.thelocal>
From: Amit Prasad <amit@modal.com>
Date: Wed, 2 Dec 2026 21:33:15 -0500
X-Gm-Features: Aa3M54p0anu8HvzYm1vDnLSHkvkUB0e81BbwE1ClI0lIdk5Z8_CBIF9dvwPBkc8
Message-ID: <CAOZ=hg7G4367_TH8anNZfWOV2=xdNQpEh4FnEN1OacsxZx52Ww@mail.gmail.com>
Subject: Re: [PATCH 1/2] fsdax: check the mapped length for all
 dax_iomap_direct_access() callers
To: Alistair Popple <apopple@nvidia.com>
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, 
	willy@infradead.org, djwong@kernel.org, alison.schofield@intel.com, 
	nvdimm@lists.linux.dev, linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> This does have a user visible side-effect - specifically a PMD sized
> copy-on-write fault could now cause an application to crash with SIGBUS rather
> than silently corrupting data.

Thanks for the prompt review! I've updated the message and submitted a v2:

https://lore.kernel.org/nvdimm/20261203022139.1022927-1-amit@modal.com/

> Just a nit for future - I don't think this is required as responsibility for the
> patch lies with the author regardless of the tools used to generate it.

Makes sense; I wasn't sure what the disclosure policies/standards are (this is
the first patch I've submitted upstream). Updated!

Amit
