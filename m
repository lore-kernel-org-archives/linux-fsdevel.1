Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798064409;
	b=m85cMUcWfv9Ay/zqtK66b1BUaLVmPpwW2/e/6oiyruNVAKh7oIE+wczNQu3DwX62UmFu
	 5cBtaivkOOViJVLieZuyyaEvOSek7aAHLcwKzdVvK/Pji5N2VIXegzUDyn+uBetvA9px+
	 5MhHPZc32p9g8V94uWhZ2k+cOE351YMgmCVEeG6le92JxxL9d4vrVCibP1pPEV32zqOhg
	 heEwOk80GuVGUPGj4VVtXJjLKrdiMZ/TCEf6fg61Zs4ExH2M5b36IeXNJvILUOcb3yEnn
	 Qd6PkT1Vl3RcBpXqcJNGQsAulcQ9HGARKZRUDIlkJFHA9rmXIBgGlvFG+s9/iw/NL2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
	b=N1+lT+UVgDru/VsPIH3sK7+uqYSWtR6vkhh4QVC2fYcSKeLMOz666qi0hVqDNk5Qgc/P
	 a/kMdX39F3wZ5NshT5tDRrjUG8bUPmTSQq87ZROP/wzayqGq7qFUWDcrQkVeNs9oivbFM
	 rUHYMWmnBAtaa7L/UMSkQXV0TUkrDz2eVd6QeiVLaF8NMtftXJleJU83YZ8r33ZgNPdQI
	 hNUImpExs/ahmRghEOec+kog4vBzMAQS2hFCshnOW/Zq5JJ2oba4IQbUJ3VlPxt7HkFjr
	 ey6IllR3WE+DeWgQaYDnI1jAhH5ZjZjkYt1juTthXLHweSCC2vkXjwJ65rskG8xEpJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N38ceDbW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE4C606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 22:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE4C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N38ceDbW
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso1413379a91.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 14:20:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798064408; cv=none;
        d=google.com; s=arc-20260327;
        b=GNk5e06aZwzsdmFsOiWUxHFGjuliQ9LQz2puQHg9NXYVlkQVyzDqTVGKnD2JXEPxQx
         +wh6Sf6NvT1NLzVTdZAugMcpqTOvcLA+dL5EiWiU7iK6QCZ+yQqIk2Xvq8wURbPitypW
         FPCMCKXQqmRUJu7/OK1naBEnPF9cfDFkvolCd3pAW7btcJ7hv882q3IuaJw3RPh2OHAP
         ejk4SgJwUbiL6H787rEQNHv0GWhMbGZ86ul5nObbkNbeAWHFzWN+7BwSpjpa8g9PVbpL
         MJ/TEVP8tyLnFjUu/S6npsY0qveNYx4VkuM4xoaREmgvwfHfV8Ub8FDO6ZrFRQl/g9sW
         d/6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
        fh=BiIldpXvXyCdCtKZ7ylFgEt6tv3+9KW86z1+Arl7Zzk=;
        b=QV5PPmAE0LQbOyOWQiA8HMS04T3vDS9EW65MVmwBnSuYmXrvH55v8tcBUTx3Gc21WC
         eN8Arcb30yhqo+4P03QimVbdQmpRnDRc3uFAHYz1nD5k4ctTBPQmoSN8/TsLu5VOSoOW
         nzKZXiVb9JaxoGW5kExFFNyCIQc2Su44cWprM5qTmSbrsoqiK+a2GLDr/9xG09vLGrxH
         +f+8O3t5bZnYi5//wogB9HqgYHJ70YbxMoa6KijZsB3nMxdecQxJkY1iR4Au77yUJ0n6
         8pJcn9mgGkVc7BPl5rrup9i6NWcofI1/b0r0hz7aou8E+lir1HlPJY4HXRT8KuHb0v+P
         9rXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798064408; x=1798669208; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
        b=N38ceDbWJbRn7PCJMD9d9VP0/oY7TDg8TcBvzVmqqA97lYqPDHMjNp2anjnQWwUak8
         K9No8PNLl1dqD/fSnz7FT6KG6YAXBU3U28ObvTcNU74ml0cZxvJ5wvZtwG35A4jQLBHY
         4zabhPijfFkOzA5hAQPYnF4YQrH/4C3UFnlYAvasSLf8H4HbShlZAjuYPfLx8ywqcULQ
         1jwURLmkovFOx79t72gXJw6mxR2yGn4/hlCeIklOMQv2K2pifiPtqOsGOQkHrN3IbV6S
         3YAJXzzzpMdJ215HGzFHZqNkap6IyCeed81yKdlNTYhIC7xJR+NFfBZtz+nLhUk7TKsF
         rooQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064408; x=1798669208;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
        b=LZWun1QRV8xFMpdI/jWgF10yZVa8J3GnhZfIfrc5RdOgBqAMIIlHI14o9r82LEKg1e
         jcSer0KC1mK80Ejg19CW4GhRpQBA+0cVubG7zm7apPcmY1DmE/b3S7rFV0WP8S9Ufpiq
         yCB6eqYBuwAdbHN13WukMkavHpv+MMEAP6ec+hCDqvAUFxFg42wovt2mx0Xw4KF5d6BP
         /feZ2nAlBot+rqq4Tsq8md6l1kPbH2bJji9+7aiJGLsw9jH9wEtZDmoLp8TzSSAmLKp6
         L+DO8slrzkMMGRUzAH4pUG4W5j8G4NtNvZXJzMGkU7bRrifQlxvoRkrCCYm70m890BLk
         wdIQ==
X-Forwarded-Encrypted: i=1; AL+hErHKCnqoYBbD+h/COaLCuNh4IFrdikpUa1cEL4Hlt2nDwHIt8Xqegs/6dScqsEft2aRsrNymdrmmIOzy7qrC@vger.kernel.org
X-Gm-Message-State: AB4q+uHNm2qb1drgu1b0CxwOWKjX0TSOOrJmygbUCcMwtLFr7KSHpqcI
	dPDlPYj3ZbHtdjy745E0X0IR5i8vpIOwLVmQWIlh6Tc8WOHJ4O+6e7Le/Kommy8YVz0XdvOogNq
	nN5xItfip97nL5zaVUNih8TG1n7YgRhQ=
X-Gm-Gg: AZFdTZehAi2sPiYU3nnXYYvCEmXsye8yd+d1xz9spQk5vSnxoinnj/IpLXvjFuEoCPm
	gif5I0+o3V3bHStxUhrlRJylt09q4UpDJZgVe3mPR1vrbU26r+X+CD9bCNWKu9+T8PC9TZ8/pzp
	mg5mWBbKtL00v21ep2utN3vVhMbooIMh4x61TzB6NWXxPlgTtk7C4Q5m3sVHZwBrQ/OfJ/xcV2C
	V0fdrPE7K+pFfeIhwOOJ3i9iJek1qi7BmFrGQyJhh/PmfRH3XNE24ppDi1N+5RBwplEYwx7zmYG
	zEYtDNAtblvoCsN5njNtdQ3tavuZCGzo4k7AdanA+1O9YYGaJVxBi6+MEMEqP+VIGF/A4i33COQ
	y7rFdet5H1aQWXODglyNCdQSpaCM54OWMcv93jKV84v1jMdneJi3AmPKkFfm6F/URbxzs0rHxGd
	FMXOQHsfK2C/dvvd6gElhhKwDAe2SwL+MV/0jfcIM=
X-Received: by 2002:a17:90b:5291:b0:3bb:f411:b285 with SMTP id
 98e67ed59e1d1-3bbf411b4f5mr2496825a91.39.1798064408529; Wed, 23 Dec 2026
 14:20:08 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222145312.54636-1-soovwv@gmail.com> <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
 <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com> <cec8279c7ee66173494dbac3829a4ec7c0fe9d1f.camel@amutable.com>
In-Reply-To: <cec8279c7ee66173494dbac3829a4ec7c0fe9d1f.camel@amutable.com>
From: soovwv <soovwv@gmail.com>
Date: Thu, 24 Dec 2026 07:19:57 +0900
X-Gm-Features: Aa3M54rbQ65yljqkIL0M4IIeZ8Nniln5bydDYEeqergFKqiSUphNatOknHpxhqc
Message-ID: <CAHt6fQPnhb989_LW1hRmrfQ3YxSxBivRS633m6wmqOaE_D9uNg@mail.gmail.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
To: Alexander Mikhalitsyn <alex@amutable.com>, bradley.morgan@linux.dev
Cc: Christian Brauner <brauner@kernel.org>, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the explanation and the link.

I sent the patch because the namespace ioctls and pidfd_getfd() return
-EREMOTE when the target is not visible in the caller's pid namespace
(ee8323fdc827 and 0a5864ad213c), and setns() does not. After reading
your comments and Bradley's, I do not see a concrete security argument
for restricting setns() at this point. I also understand the concern
about breaking existing users, so I will drop the patch.

Bradley, thank you for the review as well. I will sign off with my real
name from now on.

Happy holidays!

Best regards,
GeunSoo Son
