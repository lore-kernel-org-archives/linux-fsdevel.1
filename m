Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018411;
	b=RmETHWNnserTcekLCf9I2nIguGok3eTxKs8KS2o6GfSGvSKDr4+m/ggt7WnCobD/RU6R
	 Imo/amPtPztwWhkCGmAw+XjG9z5ws7rENPi082ZiEuN3EqT+itWR/yAnLoWmz9qb1QkJF
	 Lya+RrGJqpmelGdCYR0gx/zi3pVQ3vbuGdyuqMY/i3XRCTr7Wi29sfjfC5RMoAcdSk5NB
	 UjWHFYbskTlqxMVrIFQNY67a6e0p1mFttg5FdYGDggJ51csbM/7IPYx7yPTWrFBSAKyRO
	 cj9AhTJNYvUZ16Obbn6jJuYvUuUGzSWS+dSAZm1FdjwPXvCsCsoEIsULtEwD2L5nduA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=j75Gkzq8PoB1/GL9gv5lyQ4W/0mBLdnvZ+s/4LZcG8s=;
	b=0tSF525jQpQmaxMM0OdFuAA3aRX4v15Suxdtr4fAsBLZWLNj/BVoUiLV0VuRrEIDs13U
	 +nP0PRuHnLLbr9WOto9j0IRYhJniI1N8OPMjBeLzSQP0a78zDLJxCIHnl5/35yPrsjyHV
	 Czo2zNYIYIx2MNDdWU6EIN9CUv/zlQC9/mdQFF4cNvuHhDpAs4JL3DqqFSsXq2b6lpiTk
	 25Y7wG4tQ/C9LQ+2yCMwccsTCdLnlVnxDY9ColVwChLeV3Bp9J8zVVs01u8zO+/MykmoH
	 ztp1Sl7iv4GdGUE/AzZIacsonmNa32e2qK/3URCI0ztJg5S6Ny9GUeiCME/KrWpKulA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ae2YBLva;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D61C606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 19:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D61C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ae2YBLva
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-923c1fae708so15394226d6.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 11:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018410; x=1797623210; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j75Gkzq8PoB1/GL9gv5lyQ4W/0mBLdnvZ+s/4LZcG8s=;
        b=ae2YBLva1gb9xCNhtyqgSPUmEtEo2YkK8iIsOY6S0G0Y/R+KIMT6mpIldVK16vrQOu
         jFcCrutVRqfyrMAc0bFqCbxCCjVXAvSiWFDmo+QIatbf+dwoCYrUn/SKFJ/BMRnpK4yM
         wpBhbCDt+oUdF+FWrLegbNlecnmGqXUjeM5Pp3r6xXjLoVaPcvq5c3qF9hcIki0yEjsn
         Wx9jLKxIQfFekb5sBIvAc2oRTGvQub+6gnblKM5pZ4Uj7acT9r/SLYrQGEAoFyfPqzFt
         S4rEP/TqFQt5ttVTzHnAfwryULlckLjccqgmcXbM4MSVOmAo4ggPhk4KyVcxL4Rp290a
         JeGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018410; x=1797623210;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j75Gkzq8PoB1/GL9gv5lyQ4W/0mBLdnvZ+s/4LZcG8s=;
        b=UzU9rVlXPhoshWwl4pws/KZzJtaH1oOGQ9brxLaLktysi9ZDmuupOmKhZtVQB+qPI2
         gRGOYWDbLT6lwYd795DopdxhcWcaSQcgv9AkJwb9H7AtJ7NutiPO64ReAkElqGCD3W4A
         o3n1Fy+RxKvLl0AbCoYXIgJFVlQd+PJ0DyOomEVotndsBklybQHkE2QbLracRRmSNPKv
         FMBSKgxBONhOD+CmZ7w+9p7qbQNttVVBcAAfUebZA+H8NVeQ/KvfS5TyP9mUkiZh6sQh
         o2p+YprQjyH3e7k68vLQLBNL05VsU1bWs7gFGlc1QG/iDLVhcOiNKoklnC5h665T9JP0
         UV7w==
X-Forwarded-Encrypted: i=1; AL+hErHYm+jPHrPbDaTGM9Rw4c4vDsPhnvyOdSI6NeoFGVWiCuFHKAcuzjs6Z8mM1xUSdJqAwt05DIjIoLD/zQki@vger.kernel.org
X-Gm-Message-State: AB4q+uEYdUdF7PlBDUUANPPmCCAVrR62xQg81B/z0ZlX6yBkzitE2agr
	o4Pk7y2gA2lZNg2nLEo9MsN/enGvUMoVym5O60Bokgbp1NFIN/hVsABn++hWjAh3d8bm8Rt+3n6
	b/fmhKPdldw==
X-Received: from qvww11-n1.prod.google.com ([2002:a05:6214:80cb:10b0:921:db77:e2a8])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:262f:b0:91e:85d8:f3ee
 with SMTP id 6a1803df08f44-923f3f37b3dmr6291486d6.3.1797018409802; Fri, 11
 Dec 2026 11:46:49 -0800 (PST)
Date: Fri, 11 Dec 2026 14:46:49 -0500
In-Reply-To: <456e2daa-cd0b-414c-8a86-e35afaabfba2@redhat.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179607207060.562302.2730435649142138817@skku.edu>
 <20261211-aberwitz-strophen-bauwagen-d2a7d93e4a33@brauner> <456e2daa-cd0b-414c-8a86-e35afaabfba2@redhat.com>
Message-ID: <willemb.ef87710a3fc0@google.com>
Subject: Re: [PATCH] splice: clamp an over-reported sendmsg result in splice_to_socket()
From: Willem de Bruijn <willemb@google.com>
To: Paolo Abeni <pabeni@redhat.com>, Christian Brauner <brauner@kernel.org>, 
	Willem de Bruijn <willemb@google.com>
Cc: Jan Kara <jack@suse.cz>, David Howells <dhowells@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
	Cheng Yongkang <teel4res@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	linux-fsdevel@vger.kernel.org, netdev@vger.kernel.org, 
	Kyuwon Cho <kyuwon.cho@skku.edu>
Content-Type: text/plain; charset="utf-8"

Paolo Abeni wrote:
> Adding Willem.

Thanks

> On 12/11/26 00:57, Christian Brauner wrote:
> > On Fri, 04 Dec 2026 01:38:13 +0900, Kyuwon Cho wrote:
> >> splice_to_socket() hands sock_sendmsg() a bvec iterator of len - remain
> >> bytes from the pipe and then releases pipe buffers for as many bytes as
> >> sock_sendmsg() reports. A packet socket with a TX ring sends the frames
> >> of its ring instead of the iterator and returns their size, which can
> >> be more than it was given. The loop then walks past the buffers it
> >> handed over and releases an empty pipe buffer:

Clamping prevents the crash as defense-in-depth, and is a good fix to take
in vfs. But leaves the cause in tpacket_snd(). Would be good to address
that too.

tpacket_snd() should reject MSG_SPLICE_PAGES with -EOPNOTSUPP.
MSG_SPLICE_PAGES is in MSG_INTERNAL_SENDMSG_FLAGS and already stripped from
userspace send*()/io_uring calls.

tpacket_snd() is the only ->sendmsg() in the kernel that legitimately
returns more than msg_data_left(msg). Once it cannot hit splice_to_socket(),
that can add a WARN_ONCE() like iter_file_splice_write(), rather than
a clamp.

