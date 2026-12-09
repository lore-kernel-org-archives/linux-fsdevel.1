Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855703;
	b=qiRS2haFzShO9WQBv8PLL+I3KG/qF8Tg9Iv91mPRIPERvPuzfmSE/PGBeyPN0k+Wlk1B
	 DBrqrP11AK4VF16pbN12rRynQhIYqyBb8swha8lrVojBqMK5Ans2CC/nR2XLGTs8g6sjj
	 ZwDnQvLBPkcyf+rKind9hFABon0HLm4FMukuHz4TNmq5otFXvNwOnmo+V5hJUwGtv/ps9
	 J0DIn3x5firZX3ircGx9QnseCz7tueh34TO9CXEHe6VSd0Oka95D3kO7+o+2AJF3qAmhY
	 fBCZgv/DjpTxMGtrifcnwGAZj9mEeIGg+0ZAcHi8qksSdz9IDtAbUX6t9z0r/BiEL6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855703;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C+rYLRZRHrxaedTbH+wsvgunCbmHVI2Bc5o9PcslWkQ=;
	b=hjtYE9Z9Kejy6aSuVBrAW908EHmiUC2GMc9qWlrlo+QXAAqXfsVEgztSpI9MyJAGtaDn
	 KvQNoupDBtu0tyUkZhLZ3UFjBRDeIiDvPtw1ASJJPHj1smuhf6kuuf1GRhB8e6M4M+wbx
	 l8+TyK6JNJKLeFsr1LlaMg+ndBLs6oqnk3C+SU5Kuotdppf/BVj4LLGW559mCJ5mVi405
	 v0wQH5xII3cNC4n4SL6cyR7wD6LMqoRvJtTgTpJFDujB44ak/6LF1GQOIaz/0jhFsKFrL
	 rRFoy/50wfDkCWbHoptjCeJBcR9BzsErMJvwxg5j6dzYVD06VAYbtmyIow1dE7Zsulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTlvJpMm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E6238606A31A;
	Wed,  9 Dec 2026 22:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTlvJpMm
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3DD821F0092B;
	Wed,  9 Dec 2026 22:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855702;
	bh=C+rYLRZRHrxaedTbH+wsvgunCbmHVI2Bc5o9PcslWkQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jTlvJpMmdtLbyCLtXBtqVlsNqq9QBit0z7zQ82ndo+MPdqv1MpMqEZhQ4y/QM7wXc
	 g/4F2Rnyr42IkwRo4HnYCn0T2XCDlgN16gx2rRztdUGMy1PDJU9RVt3dC+RpDRT7Ow
	 Mucu7k4BCsIQDvQFNZvYW1S45uej4ob81l/O7wM5qMlfk0ZeHo0mLan6nBX+YTtyq2
	 GH4rkjPkXd3GRfIgoacIpfeUuRN8cLxFtT3xFrdF5gEwy68G43WS0zk9nFuWe0vCnV
	 +Bp8WAgFP11qI100COowDooJHGnggzJxUY8uRAY8Ic4rZYQNGZVMOJzgyt9il6C8OY
	 qujE75dMIRrgQ==
Date: Thu, 10 Dec 2026 00:34:59 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Andy Lutomirski <luto@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Andrei Vagin <avagin@gmail.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH RESEND] vdso/timens: Publish frozen offsets after vvar
 initialization
Message-ID: <axnXk7DUTwknGBD3@kernel.org>
References: <20261209221145.1259129-1-jarkko@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209221145.1259129-1-jarkko@kernel.org>

On Thu, Dec 10, 2026 at 12:11:45AM +0200, Jarkko Sakkinen wrote:
> Concurrent time threads can see frozen_offsets before vvar_page is
> published. Synchronize the froze_offset update with smp_load_acquire()
> and smp_store_release().
> 
> Cc: Andrei Vagin <avagin@gmail.com>
> Cc: Andy Lutomirski <luto@kernel.org>
> Cc: Anna-Maria Behnsen <anna-maria@linutronix.de>
> Cc: Dmitry Safonov <0x7f454c46@gmail.com>
> Cc: Frederic Weisbecker <frederic@kernel.org>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>
> Cc: stable@vger.kernel.org # v5.10+
> Fixes: afaa7b5ac7c8 ("time: Allocate per-timens vvar page")
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

I checked the Sashiko report and it seems to be in par how interpreted
the situation [1].

[1] https://sashiko.dev/#/map/292112

Br, Jarkko
