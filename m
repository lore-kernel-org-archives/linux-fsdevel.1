Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918893;
	b=Ps55xbZtov1HxF5dMJDLtvovO44RGz0nLQJOZgECO1ZmKBHZsa1NJlATDucJ5R3FwyZF
	 kUhgcmu9ryeQGQunym0Pllw0D8Z9IZJDY9vo6BC6My9DOl01HcTxMqX9aDK6lZU4muUFT
	 jsQUqm/D4uTLAmIe944RHLUbAqmLeN/s64faMJA9pQb7pm+7ZLbKh8vf9+cwjJJoCMX08
	 VmtdRXifhsgExXZbdT2wFv/bSWZrRaDAmtupf3KBdXIxdL/iFj9bDKBjGTD1Th91sXAq3
	 PPt/lHp4VeJOrv7mH/gqLiXax7lnHPqCnZyqmfvYOKlT6C87jPsSPmYWSuuOtJTaKKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zOEo2qNHdIDHF22Q26+tbFSCnJjy9Pkb+aCuQl2smWc=;
	b=ZBv/QSQtKesd5w/pJRGPYwP3joRBE5GEghlzfORnTcvdjUDpfyKWsAheM/BXarX6YLjO
	 y1iVZhzWNcgruG1LFDa8VHv++2qHoZrKSqEOtebJ/fYNrABEWxNPIyMU4kgVZKEPaNPfB
	 GIKlj3tbo3FuzLOtgzgDWZI2KIIM0EISm6i6TGqxadx+nMwozgSfpdrSmPuWPVlsKuJT3
	 dbRfJc+Y9+zwCkt4ymhKsw17g5KaiYF7JlI1oSNfRajwRPZDzcVn/eNqQqlYXijdcVns/
	 bxTdPOqIK6r83x10Pyi5rRvoryoqimldtcA/NnkGUsDyxGTuv21Hv6wTQud5bM9Kquw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=SuJgwQMa;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486D4606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 16:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 486D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=SuJgwQMa
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5552751333so360973866b.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 08:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796918891; x=1797523691; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zOEo2qNHdIDHF22Q26+tbFSCnJjy9Pkb+aCuQl2smWc=;
        b=SuJgwQMazHDF/C3AScwJQi8bNIAR1CHmvkGHsJsOVMylvqVGTxm1XMvEpw/fmaKWv3
         FaIUXhlHtWkKb/GyYudNv/rA+k9RRVFd+KIh0NnkC5/zcdGL14AalZNoWB5TZwCfoP0U
         WUkZUTUAblJkdTrqM8WsvayVtRxmFVqEfoebQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918891; x=1797523691;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zOEo2qNHdIDHF22Q26+tbFSCnJjy9Pkb+aCuQl2smWc=;
        b=PBz1aLVhXgMypYZdnYApDcv52VOTbizVr6WHupsWoocWnJATjxYMOGwHNzTE+Nirbh
         EV5FKXHILUBf/DktUeYIrOyKm1uU0DDFy+7SPg0HsqLZ8w268NaeHW9mXijNrw4I5R3I
         Idm71WaSSwAsiACScn8rAzZesjTyC6M/V9wfED3q8DvsKNk4R2ta/mlFjoI1Wx8Qy4H/
         Pw3zZpkINkk6JVBDsprep0/M9FkMyYc/iE7//7SQ6Q3Ec3thoAluQ3V95s/kAQbvcntq
         eJv+hBKnd2w0lvMN72qdZznpPQcwc0fOovV655PJD/+vIFcIyP1Vw6ws2sjzggKkMeAX
         1aZA==
X-Forwarded-Encrypted: i=1; AL+hErHWfHiULqTMVbTyWo6RbUQzavNj08KjdjRKS7b5ThvYkftUUyaUE+9/yCQjYeIJ5w36Ag6+fNzBcsF2RQBK@vger.kernel.org
X-Gm-Message-State: AB4q+uEtqLv0DkMp3qcAIi1ZyWjn0XxVdsA6dDySai1Txo0Eyuk35olJ
	fUFGXTI4Ypz5H45w6D6VaOT8uabLL0jb39h7nzLZ630X/pXzSSmm6QVhQJJm5onRdl0PZx9OpPf
	2gjV5FV0=
X-Gm-Gg: AZFdTZeS9zo0H6wwtF/NhAvWUQi6IigYvrCG3jGFudMuARjCEe4op1DkaoljwuvM1CX
	DltH/NWKwdHRnaEmXV1pKrOTrHX6nhmcmVPiNM6KLf3k4OhlyaUj7IREzA97JVBJl8oW7QV+j5u
	l5HgVpb4kD3YST/m4M7pmZ0CiVrKuAVvsDMfY82VT53kdTbJ+J8fThWKkHG9Ke1R7OqQa/R7dwK
	IbFdPiArOR5CRmQvwDhOC8u6w29mXGfI4dvBxPnKXL8Usj8FUoIEvnWo4CUvnjgu3AqeZ2UWLGK
	AwNjReCIg2CXac879o7Oe8OFcrwmgb8BUE6FRgvK4ticyNdDcFfZ9BR17E15CpXZd2IrsVLlaL+
	F+ZH31vvyLw83e9IIQnVJ+5oYlWnZHDyUzq/AhDi3FtlZE7ihNrzmpShjoQzKB/LYAK+upaYU4p
	0BtdhIWgQnPoQQTwQWU15GgivvLohXgWpTxX1pALsChtduO1Z9XsH4Yd0mr+mSrAer36N7QjQGY
	8nLkHfPXZ4IHRNLCtk42zG1eo80BwU/d7Ovb53p9v9m+PFzvTpbWmp5Bj+xILepfq/02AqTpV7o
	8dvUVEChxNLuy7qGC9/UxYShWwJ92CMZvg49vNKuEMKaq8yjkkcW8xoCIPP78ofmslN0gDuKTbU
	DikpI9G5MHdwOt1K9vmQ9Z9wZ
X-Received: by 2002:a17:906:a3c6:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c55960f179emr331077966b.3.1796918890545;
        Thu, 10 Dec 2026 08:08:10 -0800 (PST)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com. [209.85.208.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c4ebd7sm208034566b.63.2026.12.10.08.08.10
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 08:08:10 -0800 (PST)
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso3266029a12.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 08:08:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGXEFJ5WDtyutKZITKzY+ENvpCA72P1DrqMgN11SywXQnDF7+6FAAMKJez+99MeN/KWWQTQznHdWHy2XBRL@vger.kernel.org
X-Received: by 2002:a05:6402:1589:b0:6ba:3738:aa76 with SMTP id
 4fb4d7f45d1cf-6be65f80feamr4451849a12.28.1796918889517; Thu, 10 Dec 2026
 08:08:09 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
In-Reply-To: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 10 Dec 2026 08:07:52 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>
X-Gm-Features: Aa3M54oDufQxFbE5E6Fyftu1VzYjYjCc1nivhsqjLFKtT_xeKi_lleUZUqrRWNY
Message-ID: <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel buffer
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 06:02, Christian Brauner <brauner@kernel.org> wrote:
>
> - a 32k buffer and a loop

I think a smaller buffer (and the loop) would still be a better option
- 32kB is PAGE_ALLOC_COSTLY_ORDER, so it still *works* from a MM
standpoint, but it's basically at the cusp of what the page allocator
considers to be "I will fail this if I have any problems at all".

But the series looks fine, and I've killed my
'review/readdir-kernel-buffer' branch since this is all on you now...

            Linus
