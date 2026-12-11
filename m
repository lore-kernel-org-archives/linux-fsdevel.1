Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029409;
	b=4eBcCYkWSp88zJcv5tgtBle3XvUbXiGgBl1mkUoBviRk+JSHEv7vABIZIc+0NsJT63hR
	 sZ56inFhZUmpwcnGZtxAX98oAg2HLcxv2prqD1FvKIy2o7pJeWaHl1wPGWw8aZ+L9WBIg
	 WFDHmP+IHmnF7dD8jutit1ZSZiVMpJTuTEozSvB3h/RUzToCB8GemdT0QBvbI2ZckjGNE
	 7ZG7les3Xrrlt1izzUlW10iQRUZv+SppnrhlKgGK/9DSmtIkT+yyxatQT20P9TJvRar8V
	 qdCwmOOfxXMMUvzPTBH9alZHGeUZq0K8jGARiDrUiUOrN9pSOBYaQDjUkyKX9YVcsvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029409;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=IWLL3MfUMhZXBMpqZDze77EGjajvvyEtH/uFtv73eFE=;
	b=4IrNoKvtbB0xbw4dZY4N3X0qS/qOxgBzSAsmfRLTrulFNP1MwdxYNt0FKWu8UY7q/tIx
	 pX5YLNIKbSk80UZDB6zlFyheRqQNmv2RFKcA1KUYSc5SLnJx0YTjCh3pgmvVZr8Ao5Qtg
	 fNDvNnMz+kskgZHeP4E8Glrv/MLrDQyVxuKVAwOvIAQdk32O4iVZLXwvHN2dlrgeoQ0hk
	 Ys+R1tZQG77QYkR22N9bEYa315M0Y2rEuS+KRhhQvmZ7rEjr7gGEgXICxfpc0qymTNURu
	 3XMmOXor8liKAK2Sj+TI2gKERo//iqKabx+y0I1bvr0doY+HGUmYExlMRcUhz36J4Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fL1ynSbQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gMo0aM5k;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E9A606BA4E;
	Fri, 11 Dec 2026 22:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E9A606BA4E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fL1ynSbQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gMo0aM5k
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797029406;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IWLL3MfUMhZXBMpqZDze77EGjajvvyEtH/uFtv73eFE=;
	b=fL1ynSbQAAccnFimN9/a2kTKFWHb4S+zw1+6kCE8+DZWRTs7I+CtyowyndAAbadkUchUOS
	ORIJCWdUBvE2yBXEqjlu2tSnNYnMS6J8o7wCZ4djdqLLB8zaH2ybuQMXxJBLZoDJQubSS/
	cQvHQJnXSjCkw9PJxHpHYRAwuyjQCoe9/0HoIUqrSKNKgud7x5MRGvswCojAP6kaOmWICf
	FMa07yhExfxpDjGP5ha6zXKC6ZuPVOE/wrIn/caspt8T9QZ3ByewNxcy06jNzPn2wnVLKh
	7KirH2EM76cQPdjSJtimF/oQgPcCLiSA8g31G4u1K4Ap2Lc2M6Tc+wHUBEcv2Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797029406;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IWLL3MfUMhZXBMpqZDze77EGjajvvyEtH/uFtv73eFE=;
	b=gMo0aM5kiUQtbYjDtqn5wQcukZpDwGXThqg0FqTPdzBEbR3+K5z1NTjhh5nr2jE812+n6k
	wGljg0WQCQ5ii6AQ==
To: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Petr Mladek
 <pmladek@suse.com>, printk@lists.linux.dev, kernel-team@meta.com, Andy
 Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 2/2] docs: filesystems: proc: Clarify the p flag in
 /proc/consoles
In-Reply-To: <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>
References: <cover.1797013080.git.chris@chrisdown.name>
 <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>
Date: Fri, 11 Dec 2026 23:56:05 +0106
Message-ID: <87wlpfcu02.fsf@jogness.linutronix.de>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 2026-12-11, Chris Down <chris@chrisdown.name> wrote:
> The current description doesn't say what CON_PRINTBUFFER does. The flag
> makes a console replay the existing printk backlog when it is
> registered, and register_console() clears it on the preferred console if
> a boot console was already registered, which is why p can be absent.
> Describe the behaviour instead.
>
> Suggested-by: John Ogness <john.ogness@linutronix.de>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: John Ogness <john.ogness@linutronix.de>
