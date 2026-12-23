Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051486;
	b=y8rMB5lBrAjyV8g/N4kQ05U0wWvsIoh2u8p5zi/tdU1u37wFZ9zEgNkNJywDygIBLZjz
	 f2Xy1XkA1qGuaTfA88BHMaJLTm3RgOmBWH5tBSwmqj5umRcueMrLKyTm5AcuvomT3JHa7
	 7TDC0SjXqZBgLkIJEvjhk6nb/kYfnPAuTY/IOQVjfqyjdxXu5zMq2ak4vefM8jtCy0kB2
	 Nm4s9JjC8h+qc4n3HVDXgb3yJezKnL9JzcLhyYZroTdDXR2Okne+le+9eMJoaBLQNnfUk
	 6JsaROjaA9azIxIh9h1P6A2WPAqrY+3J9qK/M5ZdloYGxEN37VAR9xx0plTthbP6ULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
	b=aoWPt8XTtCvtuXgldsG3OLjjQrXoQ/O6f8eMluqH3UwD/o5ilB4cVqiuntYqvAP409DH
	 mWPWdFtCqHdXbDF7vpYp+Uc+HIi8k7G3OvyK8vJz/UM7381bh3xEfpdmNIV7pzqP7/1G8
	 ubXEOKy92jBnnyIzPWHl4zdWXUxwNHtzSoyZuaQUIG0w++hBikpQqUGS03kQVu7aDOnD3
	 haKSKr5ldURfOpL3SlHkfWRnPnnXdDspbVyNrpFAKu8wKSckPGio7bkXoA1H0+atm5JKP
	 P6dCgnH7PWJdIWBpyi/8zbNr4mwZY6Xe3AVfs5I1NGOHNhakvw3F1Z6eEYmX9jXoKlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UVas2gLj;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF12F606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 18:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF12F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UVas2gLj
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3009462c88.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 10:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798051485; x=1798656285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
        b=UVas2gLjHl9Rbeiq6M4vbjjuEXkopO9fxgZx1CSsxABCLNswyHlkaAAhCk9JNxHg6D
         Wdh91miGeEdoXI8UgxbCoKaDaLnLB7REBN1Np3tJQua4SlVSKGcF3j5avQwgFNrCbIPZ
         6Yvqqxxv20N++qIH94Z2LW/evCtsl4pj3isGQizLYQdhulQB327UvkVvBYYJDSCc4bP6
         JDNG5gBUIYx2PlMEZ2pYP7ftb1Uc6QfRGDksFWFysCcQz8X+S/zl3+W19gVeTPQUnl1C
         W1xhAoXlE8len+UsEWb5jUkdKoE35vdptNRxkMeBnikevdur7iAKv2oT/PmHyl0BBX0h
         /mrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051485; x=1798656285;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
        b=MF9ffppfSURXLYWRfSumIEIELw98V/4hH4ZiRaWM5oXEKSAXk5PusZ06ItsfcLI8ps
         xLfKtghFWhiFpnV+a0GQ+2O5x0ISZyETHL2YcwOXe65KEJTgN0jyzY8ExHetH6Txpzx4
         UC/iMMm5H+M48P30gF3rpY3eWwsPDtXs4hI3A5SW7vKvajBSmwoXjlIF70csp5EAPnch
         eYMPdAVLqLVF+XsYOM/z8qJM8ba+d7F9M5hGVbl6jQt/lU2eW0UY72P+VmQBDvMCj7gr
         rG/PMbnqBKBCgKZs+L9xFoGx50gvVDhEq9QJbzCa8PD/HeUJDk6bzV80wOPB7zja4dyy
         LCKw==
X-Forwarded-Encrypted: i=1; AL+hErEwt9eNtVtZQi/HigH/d7dx6x7jSCJAFXxT5NoTdBN85bm/q8ejn8p67m+LkB8G+83YWNhiaLo+ElUpX08q@vger.kernel.org
X-Gm-Message-State: AB4q+uGESWi05RjVJg+N98ZTg//GDkJ+6KS4FGTWThPCVUzhWM5+cJxG
	WzJzUN3Iia2Q9hOVqllkoUYrgI8+6+XoEIeSI1/uWpZLT0VI59AgbhIW2CrGeLP01TA=
X-Gm-Gg: AZFdTZfsHDxyY4jUIM0gZZZh1DkP3yT1FfyJGnc6RdMPKNa8dhtao5GSUzgsnVaVD3Z
	fn+B/uJPmscxe/nnd8LfM4vQS24RjabJ3fnHVy2knpCcCCw8j9uhSzq18ySXjPi8p7MEx31CK48
	Bgk9TVrg6GeqYk4sCGCresFuEDLPE+LVnShyNrVvVh8giUpisMM9XiYfnbpMKub8fL9INFjTAfx
	9gPsmacqNEI+VUoTBLjU7le9zuM7/qxm6Bvy08B6Jm7LTM/N+3bHEvqSzsc2tbY9zmZqQndMdnZ
	KzHzudwdn0t3WYq953VhT5iL/UESOOKbV1xjMQn7zIY0PmB9UEBeF6B/BLE6cZkKNSTeK3WAQyj
	jxx7vmNWsDirC0rAhnr7A+VdEsexJUXmaMpuVZKZg0kl3FyhQordyXZBZA8zyo9QpRL2rKgBZhe
	NVJeUAxwa6X1GTV0h1TktXSv6xI7oMGxvpNOlYjVH7R37G9LoTqclmElo+e0ShvqdspdzdLkWhz
	nMTfvS57jloyYGqAeL5AhXmDgnU+ibo4tTeMNrdtDWMvkag5X1xuZfw8PxIenOkJKWiBVxQ4b6R
	azUeRdckp3QvCo177HcJ52hP5TQJZGT0CZUmmrsNECr/kyW9E5mS/9dDC7bcbRtM5GZJfNvTyFP
	RWUKo4kN+MCa9Oqp5no0Kfd0aT0A153dXpD7lQVsP9kg2jWewjLnLryh6BSgpIEZGDZzNnx2L
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr8746528eec.7.1798051484771;
        Wed, 23 Dec 2026 10:44:44 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm18299837eec.3.2026.12.23.10.44.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:44:44 -0800 (PST)
Message-ID: <7d3e0b20-f455-4f3b-af16-6d11f85ffcbf@kernel.dk>
Date: Wed, 23 Dec 2026 11:44:43 -0700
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
From: Jens Axboe <axboe@kernel.dk>
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
 <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Content-Language: en-US
In-Reply-To: <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 11:43 AM, Jens Axboe wrote:
> On 12/23/26 10:02 AM, Ruofan Zhu wrote:
>> __io_submit_flush_completions() holds ctx->uring_lock and calls
>> io_req_put_file(req, true), which can invoke __fput_sync() and block in
>> a file's ->release while still holding uring_lock.  For FUSE with
>> writeback cache, fuse_release() waits for writeback and the FUSE daemon
>> needs uring_lock to process the ring, creating an ABBA deadlock.
>>
>> Use deferred fput in the completion flush loop so ->release runs after
>> uring_lock is dropped.  Task work still runs before returning to
>> userspace.
>>
>> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
>> ---
>>  io_uring/io_uring.c | 12 ++++++++----
>>  1 file changed, 8 insertions(+), 4 deletions(-)
>>
>> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
>> index e04c869..43e2353 100644
>> --- a/io_uring/io_uring.c
>> +++ b/io_uring/io_uring.c
>> @@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>>  	bool drain_done = false;
>>  
>>  	/*
>> -	 * Drop the files before the CQEs are posted, so they're released by
>> -	 * the time the completions are visible. Not for requests that are
>> -	 * requeued or still referenced, those aren't freed below.
>> +	 * Drop the request file references before posting CQEs, but use
>> +	 * deferred fput here: this runs with uring_lock held and a
>> +	 * synchronous __fput_sync can block in ->release (e.g. FUSE
>> +	 * writeback) while the FUSE daemon needs uring_lock to make
>> +	 * progress.  fput() task work runs before returning to userspace.
>> +	 * Not for requests that are requeued or still referenced, those
>> +	 * aren't freed below.
>>  	 */
>>  	__wq_list_for_each(node, &state->compl_reqs) {
>>  		struct io_kiocb *req = container_of(node, struct io_kiocb,
>>  					    comp_list);
>>  
>>  		if (!io_req_shared(req))
>> -			io_req_put_file(req, true);
>> +			io_req_put_file(req, false);
>>  	}
>>  
>>  	__io_cq_lock(ctx);
> 
> As far as I can tell, this regresses what aa001b5a2660 fixed. This patch
> also doesn't apply to any current tree, fwiw. I think the best way to
> make this work is by passing in ctx->clags & IORING_SETUP_SQPOLL,
> potentially mirrored in ->int_flags.
> 
> And please generate this against for-7.5/io_uring.

Forgot, and you can't have your email From be a different identity than
your Signed-off-by line. Either have them be consistent, or add a From:
line as the first thing in your patch that is the same as the SOB line.

-- 
Jens Axboe
