Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810967;
	b=XufHze6Za1RpU3uhBBcsfLCD6upNKIC3XNFMA4jYikJGdxLBi8hJxm7HdSM3Hby8Ykmv
	 TerHlZdO4gXyM9JHIL8aqz+tXbgsEkELcNkRVWCNiUKWw1/g7W5IKqMlYafSOwZ/jGK4T
	 Yy8GAjvFSVelWgPpSeVDDgRGvAVf7p8jv3oh7YJ/PmekVo4yy0xZT08LI3mbGlpYYP6V/
	 y/VmqcTgMMFbLyw+TtESt6AFAxQQ/S6wlTlhMrzNMFC8x/wy3mCdmIIrm8P7XLBTzPSgZ
	 mI/FCaA6L7uJCqr/ey47itR5RzVYCyO8BuvWUKnDps0IFgrA3IfKd+0e41PK++e6WIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rni092F1AZnhctCKmPLGk+ZVwURPXVdgXRoY73GKtwg=;
	b=MF24uMt1aHe9s0MJyqEW44+6embcsk5ixUKsLNuwtSMs4J0R3qxS27ACLZJdbAu1n/2S
	 8JPZStxYneZ4wxeLFIJIOsrBZsLdZ6AVcEQm1oMTAGHodkpZgLZlRrmQaac2cL7+QupLw
	 9TAJPKQCUDJWneIAhYiuC7BfgvpT4OgtLkBfwIbT/CSD0KO7CaSs+YKzOueVVRUMwRhBZ
	 7SZYeW4oCxM5UekM4uJlCmucVPU4P6OjzROAwcQ9oxtgw8xPF4Gft5QsDxve1UGDo+bIX
	 OLw25lNgIhAXYKh8uqRevnCLasFrSwDlktE2Ywz/IaRHF320AK+1ZTtGva569up3RZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=av+bcvwl;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD14A606A33C
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 10:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD14A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=av+bcvwl
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so5227005e9.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 02:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796810965; x=1797415765; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rni092F1AZnhctCKmPLGk+ZVwURPXVdgXRoY73GKtwg=;
        b=av+bcvwlQ2hyZwwWlkfq+CZvx2LMqh0/NcIc9CCpIxtyWktl5emQOWEsUiTMccyDcR
         Bdadx6FjkfKUqBUbc2VuKrLkzMKA9xCL/gSvhQE168z823im6tnNX/yRWbnh75APEv3i
         jq5CDbdgSLLdxL0myGQ31e5TgpBAx/c3aT+os6JIJ+Z2GyIYZVO80UgUYEXrG5q+W7mm
         BEh77XC2QkW+49z7hz67AuVgVeUukF1QWQeI+YeLPoUOham7Q2ICSacocakxSdU71K5V
         Nn/BOc4n2pIV6CdlzUQNd6f0ErigK1ay0MQUfDzhMy8xkGyzjWSc3xu87T3CHnUU+3V/
         rBiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810965; x=1797415765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rni092F1AZnhctCKmPLGk+ZVwURPXVdgXRoY73GKtwg=;
        b=k8tYqKMY6jeN15yPnW5+oHJZKBa7sputpWrTZaw6Kv/nlARziFsKg4jjIlozf8PavX
         Am9THjn2xu71IsjOcHrXNbYoyOgU/rWm7YgarXlU+FJPuS/g+WL3VApvoLzWxNmKCjHx
         0v8+1EdTwTKbIObvvKTkvaL+PyuIsgnhsSYliOIZMbrqPwrB5FLBiPjda9HmDHXE0/5w
         n7iTZg5MPkD+SK5+z14yHwvSRBLaUbrUmwNggRZ1No0p49p7f151JYZ8cUHupAWeTPL6
         2aUEhm9CAZer4efBgIdDmy+88NpXiMgEcAlQjWwQqTN9pR3AUlt/2fA3V6OyOHRT1C+H
         vn8g==
X-Forwarded-Encrypted: i=1; AL+hErGCzpIOCGGgEKPRYFU2OR7ZjI8jVQ2nkxQcuofN42yz+jNwhBUh7fFoNxKwPiKPCEC6/i24MtNAzw3GxabZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8FRiUVCHak2a+sWbwAN0dhPuR7QTHjAp5FtiaDWqlWXOVK4TAl
	JRKcqpHvXD1ZjvDlaHp7qVEL2B7233rIr/1xbIED+hD0npLdkViJt4dNBKCD5/2VWYE=
X-Gm-Gg: AZFdTZc771TfBtGYQa2rbk1AG7h+SfMYlis7GoRnrUz/yn24i391+bWCJkYRA3ENtVc
	HVs+sJlVocJII+ikSbTYOTq4HNvhAxZwgcfhqFtpX+ZD+g8NE6DW3Y7lDhGWw/LYYILb4g0xJo9
	k4YzGJjZ0d/h03kOuqBc6jzUpMwk4IAhVGOkss5KBlhHRNjXVC1Fx2l16ivg5tBLfYWgLpOVmsj
	5ipRQaxlpj+okoxtTdEjZvcR38yBsT2BLZVdftH3oUPdj+mldZGqu5cjQQ3hU9EnNXZ5QVfCcXo
	nki7PVGd5jsm+vQXdae6tRvCVKhInB5C5tBmOyZDvsFsG2zDcJspiiOQYHoSCPf5PvAIoFY3xYn
	FH6HuNgd7AfKCfyu0HAj2fb+x/F56cqqYdpodPYr4ir/aoH7GxlAuwQ+Mz89S2WmKpW5rcHmvzA
	lMVoooSH9tgZlmMoc1MfgnzV/NKEe0pVBQRNXSr7i7FbmRHaxmoDHZOqO8dMeQaYtZuONOK66Ir
	y7P+zsOFDfp3p5RAB5v36m5kdh8Q7NfHX90bDtsTERBlCvW9kGyc8PSCxv1VbwPv7qkKzN3GpUX
	mGc4Ia7UWtZTImrhM4OG
X-Received: by 2002:a05:600c:3b04:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc0ed410f9mr42454135e9.15.1796810964906;
        Wed, 09 Dec 2026 02:09:24 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6bedsm5684853f8f.1.2026.12.09.02.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:09:24 -0800 (PST)
Date: Wed, 9 Dec 2026 11:09:22 +0100
From: Petr Mladek <pmladek@suse.com>
To: Joel Granados <joel.granados@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Jianlin Shi <shijianlin11@foxmail.com>, akpm@linux-foundation.org,
	vbabka@kernel.org, hannes@cmpxchg.org, surenb@google.com,
	mhocko@suse.com, jackmanb@google.com, ziy@nvidia.com,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>,
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v2 3/4] sysctl: Disallow partial updates for erroneous
 sysctl vectors
Message-ID: <axko0hhhbIgjnLfa@pathway>
References: <20260814-lklm-partial_ctlvec-v2-0-9df50d26e477@kernel.org>
 <20260814-lklm-partial_ctlvec-v2-3-9df50d26e477@kernel.org>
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
In-Reply-To: <20260814-lklm-partial_ctlvec-v2-3-9df50d26e477@kernel.org>

On Fri 2026-08-14 12:41:14, Joel Granados wrote:
> When updating the kernel sysctl vectors there is a chance that not all
> vector elements are updated due to erroneous input. Use a staging
> variable that holds a copy of the vector and commits to the actual
> table->data only when all input is successfully updated.
> 
> The staging is only for vectors; cases where table->data points to a
> variable should not be staged as they will not be updated on input
> error. PROC_VEC_UINT is not included because UINT arrays are not
> allowed.
> 
> Replace first with nr_conv, incremented where first was cleared. first
> is exactly nr_conv == 0, and the counter doubles as the number of
> elements to publish.
> 
> Example of behavior that is being prevented:
> 
>   # echo "4 4 1 7" > /proc/sys/kernel/printk
>   # echo "1 x" > /proc/sys/kernel/printk
>   -bash: echo: write error: Invalid argument
>   # cat /proc/sys/kernel/printk
>   1 4 1 7 <- incorrect
> 
> It should be unchanged ("4 4 1 7") on error.
> 
> --- a/kernel/sysctl.c
> +++ b/kernel/sysctl.c
> @@ -663,22 +683,31 @@ static int apply_conv_on_vec(const union proc_vec_conv conv,
>  			     const size_t buf_nbyte, void *buf,
>  			     size_t *buf_left_final)
>  {
> -	int vec_left, first = 1, err = 0;
> -	size_t buf_left;
> -	char *data, *p;
> +	int vec_left, err = 0;
> +	size_t buf_left, nr_conv = 0;
> +	char *data, *data_stage = NULL, *p;
>  	bool is_unsigned = data_type == PROC_VEC_UINT || data_type == PROC_VEC_ULONG;
>  
> -	data = table->data;
> -	vec_left = table->maxlen / data_size;
>  	buf_left = buf_nbyte;
>  
> +	data = table->data;
>  	if (SYSCTL_USER_TO_KERN(conv_dir)) {
>  		if (buf_left > PAGE_SIZE - 1)
>  			buf_left = PAGE_SIZE - 1;
>  		p = buf;
> +
> +		if (table->maxlen > data_size) {
> +			data_stage = kmemdup(table->data, table->maxlen, GFP_KERNEL);

This prevents serializing the update by a spin_lock.
Have you checked all callers, please?

Honestly, I think that it is a ticking bomb even when all current
callers are safe.


Background:

I am reviewing a patch which wanted to call this code under a mutex,
see https://lore.kernel.org/r/20261127071548.333115-1-xuanqiang.luo@linux.dev

I was curious why a sleeping lock (mutex) was used to serialize update
of two integers, e.g.

		mutex_lock(&console_loglevel_lock);
		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
			saved_console_loglevel = console_loglevel;
		console_loglevel = minimum_console_loglevel;
		mutex_unlock(&console_loglevel_lock);

Xuanqiang Luo explained that it used the lock also when updating
console_loglevel via sysctl and that it might use "kmemdup()".

It suprised me because I was not aware of allocations in the sysctl
interface. IMHO, they are not a good idea.

The sysctl interface is asynchronous by default. I believe that it
creates several problems here and there. And adding a synchronization
is an obvious solution. And limiting the synchronization to a sleeping
lock does not look like a good idea.

Alternative:

An alternative solution might be to process the input in two stages.
1st just try to process the input without updating the give buffer.
2nd process the input once again and update the kernel buffer.


That said:

1. /proc/sys/kernel/printk is used as a motivation for this patch.
   It is a horrible interface. We are going to get rid of it, see
   https://lore.kernel.org/r/7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name

2. We will likely remove "saved_console_loglevel" and won't need
   a synchronization for the /proc/sys/kernel/printk interface
   in the end, see
   https://lore.kernel.org/r/axhNCyVB6UzOxJe9@pathway.suse.cz

Best Regards,
Petr
