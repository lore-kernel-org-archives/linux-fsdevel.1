Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301088;
	b=W0AF6zeVw93rWzNsparTq4hL0RX+6IrjqC8I5kErZsYorHxmMIXc3MI31jcCqBvf5Gug
	 Odu9fvrezzPmOzXY+4VlOmAVRETm8fGbUG1ZR19X1zsBelflY5PwJHP/HZobbfHE666+d
	 9PSTbqE8Q2rCt3WSpAJGWpzeqwZgCl5NwyYx0DYna7fmqjwgeVsD+VtErs8WqFSN65QuU
	 S82flQmSx2Ivnnkx87uzK4MF1ysqh5tvu1/2htVaLRzJb4BxaTPn2x963yDNZ4O679MvO
	 tyn0aVwOrynwYLbDB/xXXfOtsPDdGDHzGDvxgyzKIEQjyvCuO/E6NkADggsd0Eeh3LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
	b=wwA91UdyEPS2WN94XDHKOWvm/N0Ql87a2Afnvv2xQhvq6RddiZ/TrH6DqmcUM+HgJyBC
	 Y6+mZFP60w4fTh1OjVUcrpdZj1m3dQOAra2Bj9izAMT8QaMbVaJdLCowOhONNk1DQlyIj
	 rID1npjxD4U1GDnrFeCoU4Ffw3p7OcJW/KNXwIXv9WAilt3UVA6/E6+1mzIaY1bZ9e8I1
	 +ko9EkDC9foSKxzEsLSyU5Ak3+SppmFleTZHd1vhzTLH3S9xSu79gQhC4IPYV8oE/u0FV
	 HkQPU9fArd0rrKktt5QeCZb1EFf0cTMaz0dUfokKciHG5zp66jAwOUGl1FFSmc8n+1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C12RJ8wu;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022E1606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 16:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 022E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C12RJ8wu
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so5273357a12.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 08:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301086; x=1798905886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
        b=C12RJ8wuN6B/9MOgB5gDt5WB+E5mnUK6CCY6+SPjBGqbSKDxK/HRPJ1JQr3btSAYiV
         1fxIwtUNf42DjbHREvPdfoywHMiJh5AZ0ywqIoRSfNHl16byecDNb+dnQ0hXs3+1Xo2U
         br4OkbU9mLqIvd7rhARbfLIfwLlzT82gPQ7IHczSNmycyq3zGUdgdzKVihHRpGy4pzUN
         a0S0733D5G+/EDIfF3c3gwkq5xZxdm2HvgMgatRflLFqmOtfOhQd2EQ5s1ZKPi62VtiI
         IPcGeiwQPhEGwndVy9/zCKr5Diy4J07x6zWaRwiab/3+5wtLEAgEUm28i3h+oORgQ3Aw
         KXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301086; x=1798905886;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
        b=K0Eo2IpjKUN5VJC0RgjB75GievwTX2XreTavqgI8ySnkun6eyI+wS3+syL5yevvoJo
         Wze04vdaEn++mFI2QXRA1wADfFd0nwumm+kCLOKd+bqQ3XibIvrlwEQBendK5nTstXZX
         wNfwb9iH2acWu7dw+RxyHYSgw1AEHirTCn3fsevo0fzrX3rVO2r/8L1QIfMe78xoGe+y
         Tp5/quRedVg/ZddmJGM/ASpJUGvHSPMa2juyA/7QkwjFH0RQL93+Slpg9gMi1OX4usOm
         rbtw4L2I4WiIoytn51K2Ui5EhKw8HMHYX3g4ZknyYIgpA1Dmv3TnQCwQFUyzufxDzBU+
         SodA==
X-Forwarded-Encrypted: i=1; AL+hErGugXVZTTgEU0PWTo9ItdhmJoGcohuoSuWIL1/kqZBbjLXAfqp6CRMiHwvRkvyhc1kc0uXe1VifXedHTnRC@vger.kernel.org
X-Gm-Message-State: AB4q+uEdYTAqAn+jCR0i+6ondD/0G09qKFfItP8PiwsYmjlT6Ha92j94
	DjH9wBbgmwMwLrQZIULjhOxhTd+CQ3Gqx1WVA0p24SmVYxB4oVePn14I
X-Gm-Gg: AZFdTZfDV6l0+W+nfj+1OwTHo8DOqqcftASmsGFNfcnBxByYPxxZgD3Afgwrb80n6o0
	am9qFtAFPiAy8eyhlblpCxEtOyhT011J//iDgdlH1af5wfIo9CqIcDSMOcL5+blY+CsDOrw3chC
	v4VbG6JalX5JpiCKRBOmiDszCPCK8UPB++rqVh1K0mED9NH58vp/r8JZWcQI4lCtq19z0RfqP2K
	mqSwx3InSg4m1TEAdbjyOKBy8Vn09dk4A7GqUCee7PI7ZTMrlFT4or56RxlN9sr9QqBQaKkhT5u
	tNoIoq/Wmtt7eZdPBryuLXrayeWneuhxWjxs3ljmaG63fQ+xyF0gJJPG6xhC9Is+4DOdOanFT+B
	gBMiJzeoebasDjkK8vp2UL7l1O9nniNbG3Y8J8AqWcjrxYMbHEKXzluxlA3F8Wsv6MDtpi1fSCY
	rirTpOE23nlTl/AoDkHwPeVrmsvAfd+m0Okc2771GnhF/jfXc9tvZY+gw0SzVUVXJWYugoXjdtA
	9VtO8k23IxiH9i0rN3Kqz0nZ1yiqSQeT9IisLUFPCKCTmKgZybPpHbJr6ejEiI8ucBPnxwzV28F
	cwArjWfZwEeAHAVsAZcM2oh4B8jNBNECpWJDiXgCIDlAzupNmM1cvBwgOkmFdGcp5NADC0E7ToS
	o6y0te5h0lEhdgVyNVgj/svGWmRhs69hHxmgE32Shr7zyAowWPRBw0XugC5oEaFJxPsSdn+hD4o
	eLwLF/O3XCrBiW6V1AXloMDbHo+0nnK58EAe0PtlEYry/HzuYH3EHz/waWg4qrg1uCY5J66PYrW
	ls=
X-Received: by 2002:aa7:cd6f:0:b0:6cf:c421:42a with SMTP id 4fb4d7f45d1cf-6d26403f242mr6752224a12.5.1798301086265;
        Sat, 26 Dec 2026 08:04:46 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm5499008a12.5.2026.12.26.08.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:04:45 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev,
	syzbot@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Sat, 26 Dec 2026 17:04:41 +0100
Message-ID: <20261226160443.3376818-2-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2cef82d3-5aa4-4d63-aa59-7ac668aa8537@rowland.harvard.edu>
References: <20261223150726.2436905-2-krystianmkaniewski@gmail.com> <2cef82d3-5aa4-4d63-aa59-7ac668aa8537@rowland.harvard.edu>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, do you know why the slow lookup path of filp_open() calls
> mnt_want_write()?  It can't be specifically because of the O_RDWR
> setting, since file_open_root() doesn't call mnt_want_write() even
> though it gets the same O_RDWR flag.
>
> And if you don't know the answer, can you suggest someone else to ask?

From what I understand, O_RDWR does trigger mnt_want_write(), but only
after the open path enters lookup_open().

filp_open() has to look up the last part of the path. If that lookup
uses the slow path, it enters lookup_open(), which calls
mnt_want_write() before checking whether the filesystem's
->atomic_open() will be used.

In this patch, kern_path() resolves the full path first.
file_open_root() is then called with that path and an empty name. There
is no last part left to look up, so lookup_open() and its
mnt_want_write() call are skipped.

It seems to me that the temporary writer is needed for creating or
truncating a file, or for ->atomic_open(). For a plain O_RDWR lookup on
a filesystem without ->atomic_open(), this may be more locking than
needed.

I am still quite new to contributing to the Linux kernel upstream, so I
am not sure who would be the best person to ask. Al Viro authored commit
64894cf84327 ("simplify lookup_open()/atomic_open() - do the temporary
mnt_want_write() early"), which moved this call earlier in the slow
lookup path. He may be the right person to ask.
