Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798194534;
	b=Gc7GX8tyV1YxZtDz+SoBic4bdPC4rCzUAD9gbNfl2dbn1WJOCK8LasG+q4lQhYiIxfHv
	 3Yjy5KjV9I9RqVfOOqEtbNv4B57Hdc9h7Lm2uRbU0Wc/2EApa6DTRw8c6Eu1YeKW9C1FO
	 OGeFfhFGu6czsjWi2NgQ4x3OPJaWD3DwlXcy2FDv2+GCLsVf3xXgt6l+fPBrp8LQLshJL
	 A6snZBffecZFein5ayDuuKAm+BN6DXjsxLWK5Lfec7w66R3aR1m0jVQ9Q7+8PDkd2k+3T
	 gglAwqQ6INvtIzlwdCUrPnU+EvjK6EBiJwJ+9gZ1+HOz3tuvBdxe93ABo0kjkH1qR1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nf5+k+XznJFWbaP5ROKJ8pkZ05IEcAZKZVGeHseZosg=;
	b=e7scoFdFQQy06JJPRwsVh0hRMPBJbzHFQsixvf8mXfPkrny1svZakmY34IV9tap8l9bz
	 9T2GsRPu7y/4KuXn6ItDx6kL9rK4fy72S6HYcIO/goyzoqLuB9o0kg/xjJDQlLuenc+6n
	 ESBSlOcpbdgn34ELJni/dNXHzkRUXwz324vn0idO3Vqm+bayfbYiUiPj+WxBATvmXy5nS
	 GKonYbyuQ2m//XMCBJs1Imat3SFzSEwnr928XEBhew/jZdxm6lR4sVPTbFuYo6z9pnkL4
	 H+ArYreDYa+TwKFbQH1qNmjbpWYBnFFA5tDXvX/HmHlKTPHBHoidJAE8Ol6n17T8hvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfi795Pq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011CD606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 10:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 011CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfi795Pq
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ace304021eso32343771fa.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 02:28:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798194532; cv=none;
        d=google.com; s=arc-20260327;
        b=bBH6neU61hqm1k6LiQWlJODQVLAEp94A7J0Emhl9FutqTumd8MgijhzXkUlNg6XLOM
         e0x8gVDC0gzYuA5aqZ9eyZERdgIyKImqghWYXBetTXKIbPAVFcqbI3/hB2f5BqDz4CPc
         And5HfgTaiB0IZuDpxiaqmnS7nrJPdvmtd43CNSW/zdZwj4iRPwmZxXl/MYMA7AR402g
         lX8SSBtnaPUJcd693P0pUGA3RwRbtYoIAOvHzDZpxFP8F+m4Zbivei0XnpB+wNSWwiat
         Kf3xzY1F2Iw3fklnVPCf7lD3bEy1NMFChJi33t77+lsS+CxRjUWgiHkLokPQp7yjrFel
         t9rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=nf5+k+XznJFWbaP5ROKJ8pkZ05IEcAZKZVGeHseZosg=;
        fh=Jxmy4UH7UH1rmUM/XdQHh/goJD4jzvkchPclXRbmlFg=;
        b=U0vo6WEctvsweMZi/xZBHqDUDJMRN6b/WTsQJllHnsVDitBne5XdKzurC7nwhhwLg+
         HoVVc4JV9HbsofCmA+59sa3A86ckYRdDWvn7JR1UBiZkKNs7QEJspepKLIk637t5h11E
         tqJdUooMdFQ3yCGL0otiXX4ls1W97rXhevloTbIBwUb2AtCZu7J2DUj1q8oT6nZzXnrP
         hfkVx+ZlVBo+DmcoEPSTiVc64Y8eCv1ZqOdN9RSOYoy8/oq5YesnSFZpsNjXpyQvSbFJ
         jhPCkUyOChJ0RiJ+zTfQ2aAtmhWA8O9Y+MDjZcbD322SEclwQ8o8Pm+XLDx/v2A+FX2S
         PKfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798194532; x=1798799332; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nf5+k+XznJFWbaP5ROKJ8pkZ05IEcAZKZVGeHseZosg=;
        b=bfi795PqUSHnPZUprtnxoJoSCZwEQkv2zPMAzxA8jc59Brrw8lMtSkEjuk6Qbb/V5s
         +sCWA8nwLtOlOZHrNc9yhYm/y3DTJ+z7PAQVHUY6HdrG4JJKXRec86ca1TgY/08tTiiF
         IZyjdF75SVBXAZYvaKLE0Ma4ZCT2MGgwJvsF0256R/ecBMWWt/1CBle/XslqKLfvr49B
         GGv/4PxdbJQKKeh5u0/KkATWpcecUnyDC9N79/Ixdt2DpGJrz6fPd9k/yAEJecozJjkv
         kg3mI2CLKgirU3eALYu+/dEAZOTTEmZWdDbld2IG4K7pg3oMU4xztWhB/2eJ5K6GtW3Y
         Xf3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798194532; x=1798799332;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nf5+k+XznJFWbaP5ROKJ8pkZ05IEcAZKZVGeHseZosg=;
        b=WtxeZeKpPYVesEsRzCZgcK3uAG5AULYyqj99extr1KYZcCJLj+plFNJHWTb+L4FCeU
         R2pY4PCBkIxva7RvILlE6YyV4Usj9rBPedJdbchFXtjIlO+8B4aFmk1miKbC96cvNhjh
         9fqWgZb+NjcEfMOKJJ2q2cXor6ZvL4QbGhgqgDO7gv1LpGj97gfcmjpqW2Gw75c7wJZT
         NuNl6Mg7cO8VoRFEQPycfgyMnxbRiCxicZh8R8YD5ENjrt5oodhvh/ZJFacfwWTzNyGa
         uEUWSfQcWk1YIllZEfCf1G+BgCoUXpJ45PeM+oimXYqipa6brfIvk1GlOso76qJgOaBK
         3NUA==
X-Forwarded-Encrypted: i=1; AL+hErH9FMDIA7zJSUt7ndqjfrVgFx+rmH6spriLEiLOHqyXBc+QRVKJkfU/AKu+eNiIdw6jlPp6LKEGiqOipfC3@vger.kernel.org
X-Gm-Message-State: AB4q+uHgiGOQd8cdMyjXLPRkYlnVZfGnHQxUsxLcDmmPlsSTZSY9qTX5
	Z4jzVpGVA/8ZNqfyyWMmYEuWywGW0sbDA4nMtgWqy92yVKbGgJpWllMUAIRX2uUWZ5Fb80WsM3F
	BRjOzRskAY248NU83fGqODxD3TZAMikAtRw==
X-Gm-Gg: AZFdTZeBL+Vn9+OUKjeIZAB/vpwjVO6FrTwwo7oxon213h0rSrVJWt1yeNIkUXu7rzd
	GfV/5sQvu8pL4wfICuUpSWwt48RMWPNcfWovqm6oVOUqAaLzptwQvL6HThQHG0nrr5jhVnDK0A3
	S594xcFbE+Dqsi49RA3dZiSpOeJqZ1xenVRvwkfLfRdgVDQF+qMbZfoUzexLPtIK5iURu9ujRbO
	PDoUfCB5nmVm3yeWfVvmKyvrkktWu9ejdzJYsi5zv9g/omc1dmxoT+wAJW4cL8y/snamWJddtin
	1fLyj2rcKaraP7I6Q4IlMIj7ovrJgfrBZR7cjUKXN092/92l5B/j3K6SHFfVQOW20O1+wvNriuD
	7SaAYkBt/TX/EoNlzXMc9ATX0xrg3u4UtAm7y5iGXvi92uBk5KKG7ZFlE24AgDaasWSge5FkwI/
	JSnV+ZgXX2pOoOXHxFVkOYofft8D9eF0LQDiNII0fUzUK8nE6uUmvB2ZdXnaFjLnE3Izcr0wYfJ
	g==
X-Received: by 2002:a2e:b8c3:0:b0:3c5:33f5:e74c with SMTP id
 38308e7fff4ca-3c533f5ea5emr10615641fa.18.1798194531986; Fri, 25 Dec 2026
 02:28:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 25 Dec 2026 05:28:49 -0500
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: RM <r.manov@gmail.com>
Date: Fri, 25 Dec 2026 05:28:49 -0500
X-Gm-Features: Aa3M54riRGL8pjmRm-aObPclqvZdYmzOiwVF-_FdkGaKAw84N91IbgpK_wcKQTI
Message-ID: <CAH4KD_YzMRTdLLB0XNe=rf+4p2=bMKJmm8+8UCefmS3_ZxU4oQ@mail.gmail.com>
Subject: Follow-up: [PATCH v2] fat: flush with new writeback_inode() helper
 that sets I_SYNC
To: bryannamarihugh@manhattantech.edu
Cc: hirofumi@mail.parknet.co.jp, linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thank you for the writeback improvement. The merged code still uses
the HZ/10 wait on writable release with -o flush, deliberately
retained in 9bb56d5. In the 1,000-file tests, PNY improved from 5.40
to 5.68 MB/s on average while SATA was unchanged. Have you measured
the time spent in that wait separately from data and metadata
writeback, including the final sync/unmount? If it dominates, would an
experiment comparing a completion-aware bounded wait with the existing
behavior be useful, without weakening best-effort flush semantics? I
have reviewed the sources with AI assistance; I have not run a kernel
benchmark.

Original v2 discussion: https://lkml.iu.edu/2612.1/00310.html

Best regards,
Ruslan Manov
