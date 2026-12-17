Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534733;
	b=JhHoHF60cU7EdnN0azgB2kCfMLwBsvz13hHk+Wd/N83JBBVgq0diXGujpJRPU7X2GIrs
	 FAyn4ccfwUk9HTVbsWg83Sgj0Cx8jvIGmJJamFBw9hRWcRMe3byOT27KhvjKtNyVhRzTF
	 oAIN9qZPoWA1hqyrpVnaAsVYfYRK2xG/C/od9L3PbBikBsyGaL16z21wf5PqJ6k4JZlQm
	 IH9J4ebgcicwkV/quCMq+3M48AMgMFP9znZZ+Y5B71TuvoIjkdj4QBfJSrIwtjTotySw0
	 jv0ny+OwUzVcZXk4FLT3bBofsqDIkXFsCuZMesum2bbCmpjuoGDk4m5lQxRyTJn1xWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
	b=GRHXHJaOyWIxrvPjUpVZ6EPM4G92WtBaZ0W7pCHiu/MYEZnxCkYpDFstIIj2vExQGWCQ
	 2G//xkMzfz37wag6Z4c+9uMYS+MrC7/EWvZ+2OcJosYgqN0PYTUPIugi1D8JIJAsk+wG4
	 w7t6epX9whXW87+o/redOtOpvgG4cJc54DbSLUpikN7HVDjUG85Q+e03XaQa4MdV5M8oP
	 goTD2t+rZPYdxfwqNixPZ4n6FJadfwiym/g9y1nCT/B+z/JgWRr+hlkBMy3v7t+OfajC6
	 BHd3YD2XpdrHA/qqJKMG0ugBaBGxupxCy/VXpKmp5abSiv9oZ4lTamNp7FAW6dJ3jsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZenqBwC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12522606A323
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 19:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12522606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZenqBwC
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1413792a12.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 11:12:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534731; cv=none;
        d=google.com; s=arc-20260327;
        b=rfiTBdq2lwyUlTSIPNb9GYOI5imrTER002JyUPDJglSpYMY/grWblc9yj+MZWK/Yqm
         5FnPVG/+8uH1hXEgAat/5G4wXJ/yH7JYv/6T24Jp8NRSvq10ZkvtqRVixz7eos8Cpi90
         Cf2KpgD1CCT/9zClH+WVctYALMhka83vsFhDEAWh1kW8i2PkAB+qbgk1oEBDD1YBTfJV
         Wh6ZLqkdOmb3kvoxe3uAu2q3ce/a4yjiWFj4Ofupgbs5StY1xH4uJkpS8cjPgrNPaJRW
         2GmVHj5BYCePh2PwWqKurNi78TrSaanpYMuiAv8b2UF56gHNGNhQ/3CwpyQkin5e9vMo
         U3jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
        fh=udtZZ6XCuD0gijMMW+b20XYVOI3UFKeF0ithodvK2l8=;
        b=W/r3MYqKEMtHznyCKj+qkE21EO6VhpZLnhGi9WfQNPuU02K1EDE+JRguyktLHvdjei
         hAV+Mc22yVXVa3dao0r8Z4C5Rudo/34KbbgAH/Bn3ONTqdHqzGEDmZ5Bb5LyiJmASxB7
         NT8C3MFNbYnF+QrUKX2ekMeOhKWin+X41xMelbulIKb5yGo7v5tLQuIHh5btTdOt8+0h
         zv0tjJj/FgQvX1ubZNWFiCBF7K5+1Lx6XOeDxp+TAzW351YCJd9gi8ubidDCXDR2AWG4
         Y6suw01Mfz8WzDw6n+wkuBT2iQ+Z0sET0h+Mo3PZXAN52g9BQVjS0F7c3QQ20d6mAl3K
         vTYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534731; x=1798139531; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
        b=mZenqBwC745PtbD4fhTXSRoqXtA6Jqu1L1i0bJ6z7TfgZpz4+RZNPgajzh8YzDyRbL
         fTuz2ChuBY2gOEaKkAwClH6Sd4CnPrWcgwjeC940aYoQKWDK9MGF1eAaSiiS2epiChxr
         FIJ/PbMQzaGTH6kifnGBwu5RtULYPqHFvThQR7BA9tvV/mTn0HmntbIJjnpM9+vZ5fVL
         KVVPHwRBeKSLo2oRH6Kw8G27ehROlYY2SOm4yZPaEirz71gO/NgrdAzjAFET0OCs4hGs
         X2SvHNxptooDUqh6jAUnz4eHuy6TSc2EKXuXg59qIGxqfJJ5ELDTBwSdkEo4yFdSFM0y
         BenA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534731; x=1798139531;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
        b=jfbTggyosXjHchAz60cCDWn8DV5z+AQ1T/suuUxkS10xMs6FvzXlcfd8eQoZ2NrPlD
         jyrcAz5rY4roJBmiOkSfLy7L2MNZa/Giu+AO87JyRNwwKiDYzebaDBMlNgT79889DE2R
         tu8+7Gba1Lh+w5SCYfmVhlb5yGVj3h76+Xst14gYHlF+3kJw6l8J4t4EUKa0SpDkCxOb
         F/OyPpaKxAWoUwIZLpFfRauCiQ9ttJfWMH7H/Rty5WJMvXBTZeyQDH9TQXsosDzfhwG5
         u85dcydlnkkh5zBOa//5E6O24yjbGi0htlaX2UHsk838QI7tBF4kM+axkcITWAlARvnO
         gK4Q==
X-Forwarded-Encrypted: i=1; AL+hErFaqxVQquprQSXb3wtdcmkKQnrDZO9qPiJXNtCaxYY6TIUTCBpuZJ5eB4egbrHSta4kkt1EhkAYrq5tZ3Dq@vger.kernel.org
X-Gm-Message-State: AB4q+uEgNL7ZJ1dpkCaMQu2H6ZwQQbG5kP4c5SaGknPj6eYiHJQzkLaR
	kA8sMxsOte2fJ+9OifS0C7xJ7hMeVhU4a+Amrb3X86svT20BiSaeXJrC7ljLIsDssOWiSAYJjeJ
	+Z39jrfyGiHCgzWQvgEYFKCY0ZIGnNAQ=
X-Gm-Gg: AZFdTZeJyhKjhBYWRSJ/sdJTOJskgc5vP0eRRq3NcDskLLSYPpQ8hT0RfovLpEIOQct
	BwjFLwuJ7wC+Efy6BClJfhwBoApy0QWozdYAGvHKryzDMZsoVCsO8pBMidcPfPHhzTi4sHWQa/q
	q1gnM4e50aLkXcoCSOuYP1OFxUOwNlveCcRj9RBJNo+pUFjrm4cNM5Mbu2oxpZOlrjKPl1HFxVi
	oICpsl9Kp3XeukG4f0wTX9T8YRk+qiRTX52Tv7iCwS1VMrNUZzO6rv3JB72bWG4nPczX67n5HCD
	hEQgwrHj39vSwx1hVLwFdT7e3jNAHnUm721Ss9miMB7F88gxg2HTbvn9GmUtPWHoEQY6k+I6fcc
	I2mzSQMg8W+S4pzSGgZwrSJzI0lSBLjpp4eK5xrf5B99r3JIZDPM7BkQi
X-Received: by 2002:a05:6402:1d4d:b0:6bb:3374:42c1 with SMTP id
 4fb4d7f45d1cf-6cb345d6987mr1850926a12.19.1797534731278; Thu, 17 Dec 2026
 11:12:11 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216165236.49641-1-technoboy85@gmail.com> <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
 <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
In-Reply-To: <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
From: Matteo Croce <technoboy85@gmail.com>
Date: Thu, 17 Dec 2026 20:11:34 +0100
X-Gm-Features: Aa3M54rs_b4Sc8DL4z86g4qJahXIYjxbKJr57TZBtnRfYW0C6FGyemWd16_HjWk
Message-ID: <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: Jens Axboe <axboe@kernel.dk>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Il giorno gio 17 dic 2026 alle ore 17:55 Jens Axboe <axboe@kernel.dk>
ha scritto:
>
> On 12/17/26 9:49 AM, Jan Kara wrote:
> > On Wed 16-12-26 17:52:36, Matteo Croce wrote:
> >> rw_verify_area() fails with -EINVAL any read or write where
> >> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> >> Such a request should not fail: a read should return the bytes that
> >> are there up to the maximum offset, or 0 at end of file, and a write
> >> should write what fits and return a short count.
> >>
> >> This breaks ordinary programs that read a file up to an end at or near
> >> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
> >> the last block, where it should get a short read, and cat fails where
> >> it should get end of file:
> >>
> >>   $ truncate -s $((2**63 - 1)) hugefile
> >>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
> >>   dd: error reading 'hugefile': Invalid argument
> >>   1+0 records in
> >>   1+0 records out
> >>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
> >>
> >>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
> >>   cat: -: Invalid argument
> >
> > Err, guys, is there a *real* usecase for this? It's hard to imagine some
> > application just for fun accesses a file close to 2^64 boundary, has larger
> > length and expects things to work... I understand that theoretically things
> > should be working like what you write but IMHO it complicates the code for
> > no practical benefit and only opens avenue for bugs where the shortening
> > will surprise some other code in the kernel.
>
> Agree, I feel the same way. If we could fold it in with existing checks
> it'd be a lot better too, if it needs to happen. Also not convinced
> that's the case.
>
> --
> Jens Axboe

Hi Jan, Jens,

Fair question. The 2^63 file is only the simplest reproducer, the real
problem is with large counts, and it shows up with ordinary file sizes.

I hit this while experimenting with splice() in cat [1]. Like the
existing copy_file_range() code in cat, it passes a count of SSIZE_MAX
rounded down to 1 GiB (0x7FFFFFFFC0000000) and loops until splice()
returns 0. With off_in == NULL, splice() fails with EINVAL as soon as
the file position reaches 1 GiB, because pos + count then exceeds
LLONG_MAX:

  lseek(fd, 1 << 30, SEEK_SET);
  splice(fd, NULL, pipefd[1], NULL, 0x7FFFFFFFC0000000, 0) = -1 EINVAL

So piping any file bigger than 1 GiB fails, no huge file needed.

copy_file_range() with the very same count works, because
generic_copy_file_checks() already shortens the range. And short
counts are nothing new for callers: the VFS already shortens every
read and write to MAX_RW_COUNT.

That said, I agree v3 touches too much. For v4 I'd keep only the paths
where userspace actually hits this, read/readv, splice and sendfile,
and leave aio, io_uring, the write side and FOP_UNSIGNED_OFFSET out.
Jens, I can also try to fold the clamp into rw_verify_area() itself
so the callers don't grow extra checks. Would that be acceptable?

[1] https://github.com/teknoraver/coreutils/commit/2f424e60d29df6ba0e654bf0354e238ee5ec90d6

Thanks,
Matteo

-- 
per aspera ad upstream
