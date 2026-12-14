Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283223;
	b=Ze/nq6Jg5UfX0FR3AT/85YKqRh4iAQuGTvF8UsR2J2+ZP+tLYA6+Fe9hwGlVxWnWULk1
	 L/nUA15HZvstQji5pbimaOp2SqTnkTlccABHW/I63QYfeOMg3pvdf+Vlu0Ea+SiUbvBMe
	 cjn9+VWsWPW2d2fI+m7pEKe9D3BAYwo33qOWd2q3f/7Guo6JCeyGzfx7tSicJ/zrYnMEN
	 5Vm2e1XghOA5fb/EZNZNxL60QbQpZ5ASzNriEaB7LFAaAkO6m31pZeQbp+YqR2uVds2jH
	 moDb38DnggjbRgHqxMljzyVkagJhwekry+xuV4nYF1PxH1HdkyXAcVFrZymTEgDCs5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
	b=C+Wnds5qW6TZOdbcTwSd1FnGH7cZ8geMoqc99RFQMv8ioQ7jeWKn9767SKK3s3pg7Brg
	 7YOJiwoJcrTKyjhidZKJtVsn2PeWpozz5nbJk/dWgw7ZeZEj/HIveTubVT2L7UrDAYztQ
	 15QuWXGtzRbwDhUSZmal7XJu/13akurz0HpBzBBiWL1MoiibmQYX1ONmAex+lbAAPWDFi
	 r/hzjPvRHUg9BQ87VG+uIAIslmGJC3w2J+h+3VT+fD/n+0gQb+lbd75TbqDtFJLXgYwJM
	 87s2M9wID2qEXSO03eSZtBPcxD7jJFlbSbtdlYn+q2KEC2O+taAZG/GKjpWXcSTN3ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egX6U13n;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B5B606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 21:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egX6U13n
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so737915e9.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 13:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283222; x=1797888022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
        b=egX6U13n0oCXxl2jgV1XGzUrKCHRs3w2Ra+f/QsIck1uSZIwdLnloYsIUAwii3+Vn4
         LwESUuUT2jwTiEsBLHFP0TsN/t9nMc83Mb96ELPxTMJkWrUztfFs+1aMKlQ2Cj3K0oev
         GfMTw42Z4TA1BhSAHVJanlyVjt9mjoBSQRZ7SoJMAoOgwx8w9Ah+qCdM0bOx7VLqEG6x
         OCXnVZwyPTB22vkTIEEWM9FPvLwTS/iOfTLsh0k8Sb5T4KHaFAILpzxzT35nl2t+zpGL
         1oHEQrwU7qS5U1yxeMWaniXYZQj8wnBGzAS2dmI7xRFH20X2R4WzuY5wuNYLf4fQQjI0
         tYOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283222; x=1797888022;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hghI5v5ABICHb1cTi92t3mzvTDh6K/Btyr2oMu20bzM=;
        b=vFTl9Xt24fj9qV22obZUtYdXFMmtSzPfiVXs34AyeWlDMzbwxJTty9paf4lM/ps3Mw
         Z1A12BTHsht/olPdlY4yC1dteEJEamKIdRZuJMCsCFMwDuROLV/wt8IyOXFNuG6clSi/
         zedtVYl4XXAoel3dyNBT0yy2akKQS43rN3rV1vFKCQ+Er1N2aHl0Twa88/1t+cd8nlnO
         pp+N3J3/yZtozV1TQcmX9wGEFu0r4jbrdSM2097ZJAW94EJdti3wJ1DIUpz0v7TsRliQ
         8AH3vzvzc8UWc2f7+jnaKXTwWWh0zhIEnUwx0/7VaT05vdBDSeW9Dl+ZayqBiK0eqO+E
         Frpw==
X-Forwarded-Encrypted: i=1; AL+hErE8bH9C8z9+S8YwCh7LDUX2HcIRSUP6w15H6Evjw/MOlimpTUobsRSNVxij/cAx2rI2mZS/ivL9mNjuwkTO@vger.kernel.org
X-Gm-Message-State: APuU4Z9+CyRo9jNEEnokrtEOMdZTH8ZwayPo0EhgcmJKbFHAQcIJpvQs
	dw0Fe1pM4TsFDpO+FFBN8fL5CvbRuVR0+m1vZrWUAyfYtDO+9k7AKpwA
X-Gm-Gg: AZFdTZfM/JvKCZtNlzeyLH4B0VI2fQelhvH7srpwC2Psc/8HVu9Prun1shhYkCNDFMg
	69qjY/G8YKIJHbJuixV+0WLfuG5y0NLuxqDIwnrbP95uMKufLeUosFRnv/4KUQ+Pg0lty9TyPwI
	KqQlsSMACvYwZy6PQmjEY5duXX1oN/+TNuapj9qUb9y5eiHnr+anGfiT2qQiWrBSr/GoaYN22a2
	K/lAmMIViu9UhprrQIGXqydiaXNkZvUOapbreaBRPaxaeXL+2R7sW0xEAJFEqAFtndW7xHJX1mJ
	K+aZkGbCKS5PvVEytd1Pk6JwmREcREZB6XODBXlQ4oS205C1g9pgwIFE5TIhms3+HB3VbT2ld2s
	Att+Mr1lJHNK1OudSotVvABuoYvZnXoTHe41v1FAyJ3HvD9ul6ogVriG7zF9xK1s6JBY47uHNQM
	r7kvXEQyjy3O2VEPYhz/HW1XGZlBuAbTGxlPqoY3COAWcY0MXdHqAnigEcxxixK6mLV78IA537I
	CTIieAj306+Ay91P8eM+n9fwStMfwzpy3SYQ9MzPLk5C0jhdSDnrdDvEvtg18QUp80ri0NC9O2g
	D0fCSheGaGlLVP6Tp80n/h4AiAMxUs+JNOOT28nZ2Otbd13QQdaL56IsRMX55YBEeQ==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bc368b45f7mr125804635e9.20.1797283221198;
        Mon, 14 Dec 2026 13:20:21 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm24967075e9.6.2026.12.14.13.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:20:20 -0800 (PST)
Date: Mon, 14 Dec 2026 21:20:19 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer
 size
Message-ID: <20261214212019.596f77d8@pumpkin>
In-Reply-To: <20261214165931.3288986-1-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-3-usama.arif@linux.dev>
	<20261209112535.1abd1229@pumpkin>
	<20261214165931.3288986-1-usama.arif@linux.dev>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 08:58:50 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> On Wed, 9 Dec 2026 11:25:35 +0000, David Laight wrote:
> > On Tue,  8 Dec 2026 14:23:33 -0800
> > Usama Arif <usama.arif@linux.dev> wrote:
> >  
> > > Let the opener set the size of the first buffer and have sysfs ask for
> > > PAGE_SIZE, so that the default can shrink without every sysfs read on
> > > 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> > > seq_preallocate(), the buffer is still allocated by the first read or
> > > seek, so sysfs files that are opened only for writing, or never read,
> > > don't pay for it.
> > >
> > > [...]  
> >
> > If you make the function allocate the buffer then, IIRC, all the 'pre-alloc'
> > code can go away for readers.
> > That would let a whole lot of 'slightly dubious' duplicated code
> > be deleted.  
> 
> seq_set_initial_size() doesn't allocate, on purpose.  kernfs calls
> ->open for every open, including O_WRONLY ones, so an "echo foo >" to  
> most sysfs attributes goes through sysfs_kf_seq_open().  If it
> allocated, each of those opens would also allocate a PAGE_SIZE read
> buffer it never uses (64K on 64K pages, zeroed with init_on_alloc).
> Today those opens allocate no read buffer.  Checking FMODE_READ would
> avoid that, but for readers it only moves the same single allocation
> from the first read to open, which is what seq_preallocate() does.
> 
> seq_preallocate() is in next, from Christian's procfs work.  Moving
> kernfs's ->prealloc reads over to seq_file would be a separate cleanup.
> ->prealloc was added so md's userspace metadata handler can write its  
> sysfs files without allocating.  Reads share that buffer only for
> consistency, so the write side stays either way.

Wasn't the write-side buffer size and allocate added earlier.
I thought the pre-alloc was done for reads and always (currently) uses
the default buffer size (probably explicitly).

In any case being able to request the buffer be allocated would solve
the problem the prealloc code fixed without requiring a separate interface.
(But I haven't tried to code it.) 

Maybe I need to re-read the code - especially if there are changes in 'next'.
I had some ideas to make it all a bit more 'driver friendly'.
It particular auto-removing trailing list separators and adding a final '\n'.
But annoyingly I found one place that puts binary data through path that
usually uses sysfs_emit().

David 

> 
> > Once the buffer is allocated (by open for pre-alloc, or the first read
> > otherwise) it isn't freed until close - so it doesn't really make much
> > difference to the amount of kernel memory a user process can keep allocated.  
> 
> Right, the series doesn't try to change that bound.  What it changes
> is the cost of each open and read: 64K allocated, and zeroed with
> init_on_alloc, for files like /proc/<pid>/stat that return a few
> hundred bytes. 
> 
> Thanks,
> Usama

