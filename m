Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920826;
	b=FBgaA71DE4gIkjt2agEXe1BmuLQLS/PLv2cSwhtryjhq+18D1aJZ0HxiHzO8KnanrZan
	 KhAU5V1xCFcKqmaWkBJPRUEidzaIFHz0Q9Mh7GqT5UUV6/D2RZAl4HE8kvP+/gi7XrLPs
	 hQcEJXUhxe8tVtzqF3SUXOZl93Qk/JmVCUER+hzlWeokZwFJQ1Gah4/iu6Mhcb6ELvIwv
	 7+2ogrqohRqczkrcvKzVnkqAvIAJdoNuYyDhaHO90t1Kg6G4XZW8HxM+18Mwyj0VWZRPU
	 LBnVv3AhMvZOjg6MYA5Ij9eV3oowogGa2ipW7n6Pz5kvt/55CqO3MJox0B8404icRnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fy7BFtuIUuweZeX9Qa4vUrFOJvJQPMbfm+5EK55S61g=;
	b=E1sc+M35y4MekW8jXa7HbQxYl4s2MUNjV8Y4nW9Z6IJXIOonJ3hhwdwC1uB1onZ/dor4
	 7Jz1wTX68lDoWXRiTjiVPoTvwECF0hG4Fgqekqr10ku+P6gEqiPtG96eEGtKbfC92pqSW
	 6+Yvx0JfX0nIXca4cDDutHAJb0sc97y1o9/Irowr9DEsyiiqlp/ffsorjhkPaYv4BPL39
	 D7AVAM7/YH7BDwtllDngAZMZMO47fhLD8bKEBb8J2pn+EYpKGcc0zKaHweBfzyKbWP83n
	 v+DZJUX9qTo+tfgaP//C1foYdctoEz3L8oaXAkIjAw0GMMXMkHlu2ZzMeDFMHvVrmRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4ibNR4k;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE0E606A333
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 06:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE0E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4ibNR4k
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso3514605ad.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920826; x=1798525626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fy7BFtuIUuweZeX9Qa4vUrFOJvJQPMbfm+5EK55S61g=;
        b=D4ibNR4k9Ut011dAhpkAhZZXDqCwV2U+3ya2uPg5nNCBmRLOoKA2xbiQVnH6excFLG
         azx3OSxDoLsIiS8aoNc7HRI6YWGMWhH3BIAoQbHvj6L1LongzoW9Svgj8BXRpj6MwPdW
         eL3iyVSJei4x78h4soWh1hEnGzc03oAMMtAYtTvifx7bM51uHHx81i5vTa49R77UXDiO
         xLWLeKoL/XgXP7D8YtawW2RKldvomUr9VgK8qX+V+alCXYMKtgQpF5e+RjPSoRo8Y8sa
         XIW2dVZJSp0WWOxrp4sSute8PeJOZK7dWmI+ZWXr/1hOkiEr8Ii62kqLQdJvuGvFlrmx
         gFrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920826; x=1798525626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fy7BFtuIUuweZeX9Qa4vUrFOJvJQPMbfm+5EK55S61g=;
        b=tS6nxfP53rmFcCA+lXeUaQKZxNqbb5r1LQg3sT5pB+hlzcniWDmZcEKZCQK2GeY17x
         GSKCr/KHW2Oe3+dNhTBJPxe0YJgywUsyZaTktPE8PuXXuRBWm2V78+srO/SYy+90Dwz8
         H/r0jDFl1IReXJS8b2r5HYjOtuXObHpNLjIlZ5Nqm4o18CHzLnA+AFbDb7ForKQTiHf3
         qsxX9EcfKqBlY5uaFwEWX4kTY+vkCSYOp+4KlJAWLltGvWpRo54u13ZhLq9vGqCD9o5Q
         xSdbBTQnHEltpDoD7YKRoNQw4extFyCmIow9L0wFU4D/QOJu3YJPDtgt5oWy2CKX5n01
         IbWA==
X-Gm-Message-State: AB4q+uFxhrc4jzAOzhXq8spxSFIjItvoRSGQdQ2jVhX1nW6Hh4DzHeH0
	hePhtzJjLqSdH+MtYMy8WrmfDpcpjSu1NvTBm0JCkev8faBsYSldm+yldKGRXn2W
X-Gm-Gg: AZFdTZe+kfZPVr7hk0dzrfEZvTg/7wtdCyYlgek7/psgYpob2iWkMoHMc6Q0Dvdg1ks
	isErNYEnVduixFmYfIJkVeiRf1tkIJZzCDKmXjCt9ztDViNLYQPsVVJCoIhoT9t8/ECZh9bLjkX
	CKxHf1GZLO1ApeIWvO5YakPN9F7BoxjT/l+zdrELBf9JngVCVUrXUj3BmPwAVscY0bCEkQxN54c
	vFzipTWZU1uzopdrghAujYj4LgE0EYRe/RZcwr0tLFN6kTamov+buE7br+m/FXbyDZrBdAF3m3F
	8kH2dRtZlYwTHiUVNLDaUT3yFnXk+cWvN0Qdi3UXRRruGIQmBbDZpGWlq+bZnduPUkklWKUjlzv
	7REifMnkmxUfvf+1qt76niEVGcUp/v5MH2jTFFjooVnFMm0GhNuHh0SH2UlCM5nq80R/zxuUFMr
	PlyF2xeyZpAPWedqXp0gTn7/5ULrsLPAtAF1sHdH7Lf7esjfHkBL7Z38b6bUdeIG5sUm3JGte+7
	PVvCFi0QPtaz8gzZ1TXRKtUPfwEYqQWCzK2ZsiLdODnPXs9yV9CxCV3O2m08WJB7bKnhrrRdO9Y
	/eo5armojUZSCMDzvcfEMjF8UNuiK9Z0QWMRo5jZln46S/XXb7go9UD14OE1YZNxMbfrtJHaEXu
	jcUqV4TGClwn5o5Nc5+1lFI5jPXmQSQ9pv4/t
X-Received: by 2002:a17:902:dacd:b0:2ef:fcd8:df75 with SMTP id d9443c01a7336-2f772328222mr10037645ad.36.1797920825742;
        Mon, 21 Dec 2026 22:27:05 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm7388861b3a.43.2026.12.21.22.27.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 22:27:05 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-fsdevel@vger.kernel.org
Cc: brauner@kernel.org,
	axboe@kernel.dk,
	viro@zeniv.linux.org.uk,
	jack@suse.cz,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: Re: [PATCH] eventfd: Preserve batched vectored writes
Date: Tue, 22 Dec 2026 14:26:54 +0800
Message-ID: <20261222062654.30408-1-luckilystar08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222033709.28786-1-luckilystar08@gmail.com>
References: <20261222033709.28786-1-luckilystar08@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I retested v1 on x86-64 KVM and arm64 HVF with CONFIG_IO_URING enabled.
I compared stock 64d0b2eb8742, the same tree with only the eventfd
write_iter conversion reverted, and that stock tree with v1 applied.

For two 8-byte values (2 and 3), both architectures gave the same
result. Each pair below is (bytes written or error, counter):

                          Stock        Revert       v1
  writev()                (-EINVAL, 0) (16, 5)      (16, 5)
  IORING_OP_WRITEV        (-EINVAL, 0) (16, 5)      (16, 5)
  IORING_OP_WRITEV_FIXED  (-EINVAL, 0) (-EINVAL, 0) (-EINVAL, 0)

So v1 restores the old batching behavior for ordinary writes. The
registered-vector batch rejection is unchanged. A single 8-byte
value split across iovecs or crossing a 4 KiB page boundary still
works with WRITEV_FIXED on stock and v1. An empty registered iovec
returns -EFAULT during import on all three kernels.

All 148 expected outcomes matched on each of 10 boots: one stock,
one revert, and three v1 boots per architecture. All six v1 boots
also passed 11/11 eventfd kselftests and 13/13 supplemental syscall
checks. The matrix covered short and malformed tails, empty and
split segments, reserved values, counter saturation, RWF_NOWAIT on
a blocking fd, and both normal and forced-async ring submissions.

io_vec_fill_bvec() can split a user iovec at a page boundary, so
applying the same segment-length rule to ITER_BVEC would make the
result depend on buffer placement. I'd keep this fix scoped to
restoring the old behavior and leave registered-buffer batching
unchanged. Does that scope make sense?

Thanks,
Tian Xun
