Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275222;
	b=gK11JLUvnk1SYIC5UwzDhSUXGB4fGZmoFKRvU1ukpH0LN7/MoNQPU5UR96owJb3jfrk0
	 vVANGBW768pSGWpjgVhE8NV1fCGL8Hxsjlz1sA5eJFaGdaymS7v6RvWk0xTEx8nujoIqY
	 pvI5vd9NaLnu8jlYzRew259nNF3sVtKQpAKToTtig2wGud677o5XeDVrOx3dZE/eIGLd9
	 y8apOEmD5gsh6duQH/SOGYPLofZcoRPPLkZO3vHMMikaC2G/C5NQnXzkvsVlUxGjsTwWD
	 tQa2X5F2TLP4XRmL2aeZQMW+vJ+u7MdWYrKPqwURe9baLJedKkTE3yly9p2BmJGpjGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HSWrMwP7J9DxKYtEhkuA9JC0rB60UToIH0WXVzJOW9Q=;
	b=gBj4eIJZjFeBjLLu1QwREnU+wVOCIBTPjEaM0Pimmvw05I2u/pjasICNzql0pY+zGulQ
	 uvUCLiFrbUMq9kkCVySEHvuCf0QGnLqIQh6wODsLs/UAcT/3p95ljvULSznVNGG1z2jyy
	 3/TRdd1dSEd0n7bRrSn6jnALDsrQORyRIE28mgk4d0+BuWWitz7OxX9E1HbEu3zwcHqUk
	 9mhw6yrWDYt0M1sEz08sqd1Xss7AI6gAHX5q5cd/LY2kEYQFHEVJuC5n6L3iTqzuroxaJ
	 PXJjIAMHfg5XDDZWk3ZPwCzrGhAsg0Qlo6ycBsrkgekszasET1Sstqj2DSJHkmAeHew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMYt6Gli;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299BD606A32D
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 05:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMYt6Gli
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f052ae3c86so76624205ad.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 21:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275221; x=1796880021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HSWrMwP7J9DxKYtEhkuA9JC0rB60UToIH0WXVzJOW9Q=;
        b=CMYt6GliUm47go+PD9p0UvuU7o2WVeJqboboNzrK+GRLYopqWPLZeuzpHMW6KpBXmJ
         v5H4HHrDvRRUdGjkQlFPD+iTKqHplr57xof80abWu4iIGuLNL2eUX2ZWwflA0sbUb3P/
         VbccBoY4wbW/75PCb5DpRh3g7PIGCQhVviOXslRyVMRNnne/MbEAg5LIuxOMpM7Jd/x5
         p7aDJdDg+RuBxb//kEdKZNN1DgT128Reuk2l4jUu/yuwGLP1m2f7Rz2n5C1s+gXoc4jt
         ovZIQ/aU250rTvyoEErjozOS39A+pYHk1YQz9l6gksZkjxjJrL0BnHC+zQFPDqB7LJpa
         VydA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275221; x=1796880021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HSWrMwP7J9DxKYtEhkuA9JC0rB60UToIH0WXVzJOW9Q=;
        b=CkiOFOzH13C/hM+2+91aKD4ATfiBcm6ngHhqF1ICTWVxJBDWYF9a2Jgo6k2VE883fr
         DPen/MTAQZwyTD2GgR8CdOjvGfw8jJURgwj/2YDV+qqD7B9KnE3GO11xizTIYPpRwrX6
         9eERSOwHwzKW4lUf4VqXfQ+MJ21ZvnReVYNJ4kSROsrDcBkOlyiA+pbujOT+2ujWAcvo
         ogVsYH9marPdAUb/4XAfdeQwVzffq5pDpadTT6ibfHpBo3HDiWNuNco0QF6EW1me1G3J
         SzfxUspNE3sP5F2zB4InGXCIwYE8tYjF124Zy0A+JD+CG61t1d6GR72yy321vmIrX00H
         sSDQ==
X-Gm-Message-State: APuU4Z8kctpT7wLVTXesNXEx7PPR4QRCugDjd1PT227ZhjyeNGfmTRsH
	fhh5SDlbpF0uYtnLWdRQk9aLKYpuzST6qFTYIEv4HilaD/OIrPVlppG5VJFzBg==
X-Gm-Gg: AZFdTZf0B5gE9UR7L9vwzFrf1Fk15nYV/JvdnIvfXTkX+fvjysm/OoScClb7CwX7QTv
	Do56GPtJa0qLfhvzHc7KLApklKejJX8WjFYSqz6q7tPfjwFOA7BWLDGlyyhWjKSKPxGWj608s4V
	JgpNgR4tiAy5RGyfGDbOgqLAyRwR7NhTjEzjVQscEwCtQzVti76gKk0Y5xECERTH9Hd3MbrJqBR
	TBktPdKXuUrCi5UzQsktsn6TMbuXW2h128pxPWIkCoBjSPTEKW8rkGQVvehATmn9l+e2DN8Q8qg
	6NaqAUZsSu/Rw+hl6KsmxS3fU7erMRQosb4yy/UG4PnEZ3u4MtkzLkfyqsxjBR0QW0o+qsExJDh
	1clNbivsUnbKg2VNKpkvq++XYHgZ67qvWL+516WXbmAZqOtQgc+LsMB3+pdjFxuezIuj6VBt5+C
	lnmRjBJIefQNtFqegekoHPq5Mvz6rO+QKhVxxJntiLRLVEX8ADgBVqK6stbaRJ6X/imA8EpYbCM
	JC3JvnsD9KrWFB0yk0c8GEqE36R5m173BKxx9NYKp4wyZf5XXWWByQ1lSI15zuVJvJIXC6vKTbt
	/jPsQ01zBvxaxNfhZ2ZfWLG98yxOeG4Fmj/+f9s=
X-Received: by 2002:a17:903:2f87:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f03f1b6f35mr451485365ad.35.1796275221331;
        Wed, 02 Dec 2026 21:20:21 -0800 (PST)
Received: from localhost.localdomain ([64.118.140.61])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm218268065ad.2.2026.12.02.21.20.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 21:20:20 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Matteo Croce <technoboy85@gmail.com>
Cc: linux-fsdevel@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Paul Eggert <eggert@cs.ucla.edu>,
	Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 RESEND] fs: shorten I/O that would extend past the maximum file offset
Date: Thu,  3 Dec 2026 13:20:09 +0800
Message-ID: <20261203052010.50286-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261121003356.290201-1-technoboy85@gmail.com>
References: <20261121003356.290201-1-technoboy85@gmail.com>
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

Hi Matteo,

I tested v2 RESEND on v7.4-rc5 (fe6ff8d5d), x86_64 under QEMU, on
tmpfs. It applies with offsets only. The test runs each call on the
unpatched and the patched kernel; "huge" is a sparse file of size
LLONG_MAX, "small" is 100 bytes, "mid" is 20 MiB, M is LLONG_MAX:

  call                                       rc5        patched
  pread(huge, 4096, M - 100)                 EINVAL     100
  read(huge, 4096) at M                      EINVAL     0
  preadv2(small, 200, M - 50)                EINVAL     0
  readv(small, 200) at M                     EINVAL     0
  pwrite(new file, 100, M - 10)              EINVAL     10
  pwrite(new file, 100, M)                   EINVAL     EINVAL
  writev(new file, 100) at M                 EINVAL     EINVAL
  splice(mid -> pipe, 0x7FFFFFFFFF000000,
         off_in 16 MiB)                      EINVAL     65536
  sendfile(/dev/null <- huge, 4096, M - 100) EINVAL     100
  aio IOCB_CMD_PREAD(huge, 4096, M - 100)    EINVAL     100
  io_uring READ(huge, 4096, M - 100)         EINVAL     100
  io_uring WRITE(new file, 100, M - 10)      EINVAL     10
  read(/proc/self/mem, 100) at U64_MAX - 9   EOVERFLOW  EIO

After the short pwrite the file size is LLONG_MAX. A write that starts
at LLONG_MAX still fails, and /proc/self/mem now gets EIO from
mem_rw() instead of EOVERFLOW, both as the commit message describes.

Tested-by: Ding Feng <dingf3ng@gmail.com>

Thanks,
Ding Feng
