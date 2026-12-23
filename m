Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051399;
	b=KSR+G8vhlQ7SzHjrxF8+tcuP46WENOM7ooTQDHrM4XZfZRrioNw7T5q0a/P6M1msrML1
	 KrQ/ll/W9epcbTJ7EnbghIr9MlzT20LVoi2SY1M7CQgqpPRwn9sek6T07Q5re+QQgkz8x
	 0c+K3XT8x9N8Q5DWGlr+EG7M2GlQFA4g1TIFSeA/v3X62qVurgAp1R0LXjHSLOA4EOpkd
	 pTtyFr1F2PX3t3UYTRsmK1icazdEPP+TgaWLGaW3O8Ng1ROJxyoPLOiRlcywaCTtss33e
	 pYrl8yf/YBU+Fuu+7LoLXP1RXCXm8eIjPunxkY6hAkRcYA3X82/lXoAiz5LkLhGehBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
	b=VYClpniMBT63aMRuNfDvU0ni0cGFufxiclABhMOdtUcxzhnv3cEvinRbKPbYZMmGOctm
	 0Ah6M0Hs0rhNOGsriUzt+fAgQXUZuyfwv1JYEK+Upbmc7J4RF5epWzm17/QMz8rkTDupT
	 cKEf/yYRKjw5UM2NfQrJeJyUMGF+BJ01c7rpRQWLk1XMJVIW8xcP+yr6dejZeuU/tN9l3
	 iXH2DqiajpLuYXoKuqNCQVAzPLEtztgbNQX5fELCsGCYbRgo5fgL8WGGLhle7P3BQ5YFb
	 XFpoFNzI9ZU4WMEXWLLZjeAeT0wONZtL6BpEzmkn5TqwnAQIIXrPXArKHx7rYawwGWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zpMd7geo;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421E4606A337
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 18:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421E4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zpMd7geo
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2213118c88.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 10:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798051397; x=1798656197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
        b=zpMd7georupY8h112EvELTwhOh+tNOHYE2CatIZEbiItVWkGzDHblC2381+Lo1bdiw
         SBaAaY7ZvB+z8Z9qo618znYF0SBfkvUpOGzlvA7f4tgwZ8xv+Mw3DThTCQut8/3O5cxv
         vB+CersUcY/oi3Hl6PZzEJ7I4R0XKuwa3tlJKRJIWxVHBbMFcGdVl4itSSSN5r8BPqBJ
         RQaOv5FtyVwgWqTIoXpDxw3eb2yg52rGlXykckknJ8L+JPnOxwB96fYeofL20KWInO85
         KHlImYDWB+Lsr3nV61K+wwfqihDFnZZAByc7mm1U4/CKhcHR/OJFp6R9C4cBbeYdjOmy
         VrFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051397; x=1798656197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
        b=h18jTjPAnUMHTbWSaeYvN7od7A5Zews4VvXcKS/iI+rgq5sqQSItmPTD+Cqp7GUeVm
         JCDcOtUA8oOTYehFzmqluCYQmesR/kdXSAKnTj75gDn8gOnEDBKiVmGpzBsRCAUJ+UeU
         MQfj7qP3vbix2/RT0CPEdaWeGvP5dQtEv41/nAUArYqc9AMEI5kwsTqWjMI9GtHeYO76
         66/8RZOA1C7XfWutu+TWfaAdrGd6X66sUz4X6CsTuBf1S6VkX1choGVT+uWq4GFG/1yc
         rnRKTjgIMlXS3Xdz9T8fjnq1sbMm0AYF0jAd4ZAYa8wmoZDcr0XG6OtGifUh/FjQFX5I
         Mgbg==
X-Forwarded-Encrypted: i=1; AL+hErERzng8UjBh6JwNit1ZDgTbbWd3CeMaNew4cOovCMPmAK3N22un9si8ly5OeLMC7D5+RlTQmkc2l3lU+qxF@vger.kernel.org
X-Gm-Message-State: AB4q+uFD1XgxAtYFEdLLRYr8xQ4VqEVLBCchPJZITn7/OXrUr1nhBFrZ
	2upiBhg+vffvPVejo8rI/qTumhf1wUPMWaQh0l9GEFZGqDb7W8C8ez3Nysx8Ns5tSMw=
X-Gm-Gg: AZFdTZcQGUg+zZhTQ9RUxkgam90dIu7UPdSIxUSs2iR52MWImeRLYJMF6s8CEz85RPN
	HWweRUwjDZHcsrPykhiYgylI7WT1JtiJ6qnwohBFJC8Fl/rEW3sE32yM3Y365ljAkigy2yAAC5F
	TSIB+yVfGln5PdIBotSF7x/hINYeoavUzqKa7GwHSWzf5DxZoqI5BYL+1ZWEJflasICBJ0x6dKj
	DpiLcziWdZJNTzZp35GCHyQIQH8p/gwLR1U/V9vLvvePGFHmWzBYUX79X5IG48cgCkRRxxYhURB
	d9aZnDav64SHOtNTjwdi1r8NJxq4UJfwR/sVev+VvCaktYlkQxd5emKzwi6pBkU1RNfoVh/0mJw
	acJH0AIRGJ33LIl0JAlodlNWZP6KSiOtsvXev2/Z1PMfQD0vp0cPXlmWZQWDfcOgt8ERrEIOuC9
	7up1pffALO/ml/Rl/gdeiFCV/7L1+/JnMflTRe+VXOsU+Uvemmg4b55YqTKfCEUeeaS+CekXbGC
	dOv51oNHezIzC7AgarP1RwEUuMhsaOkFxz5KvyK+kmr++xJAjbXG1qAXKdZo9YVe9wx0hulFNkF
	XJi4BM5puHV9jNRRCmcERnIpJ728C+SJA8lLmivag8wfgPEGROVp1rgyMBQXyH459rZBZwSp4Co
	uxHTwbqg+BYrNK0sxpEneYkx9hfYet0mXjqEiXujqrQ44gIy1WPGSmiegESCnvzACPR1pmR18
X-Received: by 2002:a05:701a:69a1:10b0:1b2:48db:23dd with SMTP id a92af1059eb24-1c9b731b8dcmr5995969c88.16.1798051397356;
        Wed, 23 Dec 2026 10:43:17 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm32813336c88.4.2026.12.23.10.43.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:43:16 -0800 (PST)
Message-ID: <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Date: Wed, 23 Dec 2026 11:43:15 -0700
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] io_uring: defer request file release in completion flush
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 10:02 AM, Ruofan Zhu wrote:
> __io_submit_flush_completions() holds ctx->uring_lock and calls
> io_req_put_file(req, true), which can invoke __fput_sync() and block in
> a file's ->release while still holding uring_lock.  For FUSE with
> writeback cache, fuse_release() waits for writeback and the FUSE daemon
> needs uring_lock to process the ring, creating an ABBA deadlock.
> 
> Use deferred fput in the completion flush loop so ->release runs after
> uring_lock is dropped.  Task work still runs before returning to
> userspace.
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> ---
>  io_uring/io_uring.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
> index e04c869..43e2353 100644
> --- a/io_uring/io_uring.c
> +++ b/io_uring/io_uring.c
> @@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>  	bool drain_done = false;
>  
>  	/*
> -	 * Drop the files before the CQEs are posted, so they're released by
> -	 * the time the completions are visible. Not for requests that are
> -	 * requeued or still referenced, those aren't freed below.
> +	 * Drop the request file references before posting CQEs, but use
> +	 * deferred fput here: this runs with uring_lock held and a
> +	 * synchronous __fput_sync can block in ->release (e.g. FUSE
> +	 * writeback) while the FUSE daemon needs uring_lock to make
> +	 * progress.  fput() task work runs before returning to userspace.
> +	 * Not for requests that are requeued or still referenced, those
> +	 * aren't freed below.
>  	 */
>  	__wq_list_for_each(node, &state->compl_reqs) {
>  		struct io_kiocb *req = container_of(node, struct io_kiocb,
>  					    comp_list);
>  
>  		if (!io_req_shared(req))
> -			io_req_put_file(req, true);
> +			io_req_put_file(req, false);
>  	}
>  
>  	__io_cq_lock(ctx);

As far as I can tell, this regresses what aa001b5a2660 fixed. This patch
also doesn't apply to any current tree, fwiw. I think the best way to
make this work is by passing in ctx->clags & IORING_SETUP_SQPOLL,
potentially mirrored in ->int_flags.

And please generate this against for-7.5/io_uring.

-- 
Jens Axboe
