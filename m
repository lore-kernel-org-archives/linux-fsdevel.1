Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968498;
	b=297BCl9NQGSEiPuVnLlgmhA3bwHUUbyZdjjIXWRG4FZ9vzGes8ku63+b0tDelb3R8qC+
	 FvlcG52nL53biu/i80+8qLu+GR7iF+vTQoOKBZK0viTismLD5zjwSKUvmuy+2Pxzo+Ms6
	 5UWMJgpvWnlru0JRnnl0I08ejBwkhJWNrNfnj8qGa/Lof8Vl26BoQzMVw7qhgYxjVDsp1
	 /H38lKOPW1aqnxz1rf2bbGVH6ipaKX61bV97KElhvkQR3/4iq0f2BQoFbXniT5s4ZJbfb
	 ooRFGzudpshC08PjOVsK/S2dtLgO8+3AX6WbBUtgUHsm+08vgHZnal5Iqc0M3OxYxpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VhwZECB0DE1phxB2IAnCq49xb0RzAQ1KLe+0W7M8Ags=;
	b=qdbQTKhdFT7Cujsx1etMSxDkTgbVfagl8jwfvZcFTvOtWL/TSH9hrBW1fq/qasGiCgYL
	 5Nyex5+fVI1mCnvO+Vj3dJsWMfOqVMoW/OrvzeY2DHxVMgpedQvI4BC4lKFLsTgbsqikK
	 eBGehRIniKbny/XAVSHpZJTlBsz6XgYTh2w5LYCpmAxTdk/H4tOMeftVPskMPKLAIZSyd
	 2WspeHHAZV6/9L345dXWe+vTpuif5bTvzHpcoU8sIcOvBhBO+UCU3mey5eYMRy264srcS
	 pl/Vj4o+BKumTj94g14WhUR/6mKAZvK2x4tsV/cfZmwj3vkgMb5Je3BeyfxPFTrZJOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tALBXtLj;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA3C606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 19:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tALBXtLj
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so2711375eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 11:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797968496; x=1798573296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VhwZECB0DE1phxB2IAnCq49xb0RzAQ1KLe+0W7M8Ags=;
        b=tALBXtLjMtCizwIdnWUcENQgiGKeojfY0M1wY17ei+ooRwwh54lB6VNrP3MbFHzbG3
         FpUSvlBBTI00VG43Ywk7WXLhHzgGG2+FX/j5rcONXMRlr3RqJ/CahjnRZPVhpr2MHRoK
         9jlBAD5JeTW15cuj6V3P6+VBoY5VsAZOU+rPPcBqpv3KoGA1XWqQPhd2uKIkGmFSCAVI
         ZdNLy3D5YnbkiyfyC8oUac4CgQT+D5l+2k2lrbC4oaYx3hh3wWsVW/NipQ4dsBj7SSQg
         VZeUf0lJrDVHHo7YOboQwvdaavW19xyMlfd4L9gWzEHCGxC2fUZS6bx+2cStQ33pqyO8
         opWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797968496; x=1798573296;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VhwZECB0DE1phxB2IAnCq49xb0RzAQ1KLe+0W7M8Ags=;
        b=eiOe6+AZ74PjcyDe74kNXBt1U3bVK+v7NYESo9ETe5yfLKNwTU0TLGGHXRn7j+YRX5
         9aoYn2R6m5BCYS0wcsWQh9Z2VpvfuqtSc9U2Jfqghp+RH1D+NjafFx6apdl5MhEFkt+X
         GpFT5PhWkLojL5FnNS3EEV75mniE1IZnfLCjBeUIZqW1n/f69+vh6K0bu8tASpAjypWX
         FoPIRxS9KX7XQHpKzRcc09XJc6fJ7jRb0KLb0K9Js2fJ12b923WkHI2+99CyISezw6E2
         8h1YMWwUX7YnTsuwcjvZfak+QrV5lnjA7vBpoU947AHqZxVJy/lwagqav6m1skiierlr
         n6qw==
X-Forwarded-Encrypted: i=1; AL+hErHS4Sw5NYbrUrk0AqQ//Lz5poY6JJGVQR++O0eYtafqYZHU9Mn1ae0KDN6FD5O+X8AvhrE381kVaC0abN/U@vger.kernel.org
X-Gm-Message-State: AB4q+uGaXoPYpSsA3QX2wOYAtUQOoGA+ixY5rXhRZGyRBZhTZ6kKQ23b
	n776OKDEHUJ8qqXrg+wnTzwlad5hMtJTQaCLKGFe3Wnfgj39trl42mewWpbXeVxItGk=
X-Gm-Gg: AZFdTZd3pY7ybyKLJS3v+8uvvO9C0WNmEafM7yQCw+8G0TtGUaDirkgpy+D9rumbjGk
	VeCc5/EQhmkx/73W9Btf4i+a/P+9DkX77NMBBio5vZ+VbiW+Mb5SyqXxb8hEcS9CTzOVVeYA/iL
	6lGBNE0HYE018X2zDaBy2Yqjh1oD67nm71c4t4/3J9WYoMbRqlJtf2RiLQBfHY/y1onBDuOvobE
	0qj6+1DuWnSkFOtEoptiB6O3K0/b7RSX3zwEQFO/lVUZxsSxrq+UbSaZycn0J/OnqBR9c0Fcjgc
	bKr7X8JYjKMYCz9fJuzNm6ME6HAJeMXIjtYnpQ1coIzEoILnUbK+VfsSnxDOuT9w5pcuf5jeGBX
	ZOvxFuDY1zYx4lS12Xn8zhYdjEzUbeIKX4fR8eICHJL1D754rfO37+hTRDA0ZDE8sY5TuG7U7HH
	IA3woc6kffBgZ15lOAG7484zOALKHpQYBOmLi9IO5QvYfsvioPOUGj1NK51O+6Til1S6dxzrKtG
	vDWQv3gHbwGlE6fatNa8KvBEl+zbVPyzZ8DickBCIRkA455AMMmAGm5Vgc3oIaRZp6op6Y9Futa
	LgzDiG9WXLw+0nvHjHKOeEUICVZA+Vq0shxTMAsluP8IUoEqmq7jgfWfs79gx72fcsvZEZP1W8o
	iIgCWXU8fKaaj+27yezmWkR27wcqD+AK7ju6C5grpLe5A4EQTPrYvEvGlc2mc3dlgFIbyXvjYYe
	fUvRApwuo8
X-Received: by 2002:a05:693c:2281:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38b181eb94bmr4253876eec.1.1797968496213;
        Tue, 22 Dec 2026 11:41:36 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm3822015eec.29.2026.12.22.11.41.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:41:35 -0800 (PST)
Message-ID: <71b76ad8-4d00-40d9-8bc7-b24fe99fbe15@kernel.dk>
Date: Tue, 22 Dec 2026 12:41:34 -0700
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
Subject: Re: [PATCH] eventfd: Preserve batched vectored writes
To: Ng Tian Xun <luckilystar08@gmail.com>, linux-fsdevel@vger.kernel.org
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz,
 shuah@kernel.org, linux-kselftest@vger.kernel.org,
 Ng Tian Xun <tianxun.ng@bytedance.com>
References: <20261222033709.28786-1-luckilystar08@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261222033709.28786-1-luckilystar08@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 8:37 PM, Ng Tian Xun wrote:
> From: Ng Tian Xun <tianxun.ng@bytedance.com>
> 
> Before the write_iter conversion, writev() submitted each iovec
> separately to eventfd_write(). Two eight-byte entries therefore
> updated the counter twice. The iter callback instead requires eight
> bytes across the entire vector, rejecting previously valid batches
> before changing the counter. For example, entries of 2 and 3 now
> return -EINVAL instead of writing 16 bytes and leaving a counter of 5.
> 
> For larger userspace vectors, process complete eight-byte segments
> and return any progress if a later segment fails. Skip empty segments
> after a complete write, as the VFS fallback did. Keep support for a
> single eight-byte value split across segments and retain NOWAIT
> handling. Revert the iterator only for the value that was not written.
> 
> Add selftests for complete and partial batches and for a split value.
> The patched kernel passes both tests on x86-64 and arm64. The stock
> kernel fails the batch test, and the pre-conversion control fails
> the split test.

Looks good to me:

Reviewed-by: Jens Axboe <axboe@kernel.dk>

-- 
Jens Axboe

