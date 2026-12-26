Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248252;
	b=gRQDSiwNIt7BmbEEEql5yAwgLjGMAz+nbS9O6iweh+oSGQdAZ2DVFLq6GLL5RocayTDN
	 yqHpPYnHEj8ze53EPE3FUSwFwl1/gJazBoIgaUfYdNLFCFNTmyvQYyycC3E+nLwdto24/
	 yNDPnVbhPlmrzlmZUN20zsaY1Mnc7nTIHz4m6vq+CTb5GWBbKDZ4/Xvct4QKM3DjZO7ER
	 SsMWdo3YpXAdtXJ6o6Kv/FyYYJKH+vJ3aN6zzFbjgAau4SFzu+flYzdHdSY3JihRbl0io
	 MxMl5lgXEvuEE/lf1tPH8c6UVAxyeNl7ZuogE+VGZ/RLwHcoGI5j/ij2BytotV0ncEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
	b=agp6sKgZqP/hvivEJ3qwlmPcL3TUDCd8Y5/omFADZu2W6rzXDy58z7z5cj5pBv94jLjW
	 dOasHUvLn7bZhVntGrNqysWhd7cj3gjmFlW2i5d1DPbPWJQ4Ix5TSS34AehE4bWVhO4Lt
	 uBOxv8ZLhEikyDhj3Iw0cxSrThTMvNM5Zw9//NndMVLS4QkB2DlI63XLxs+j+R8hLbmEI
	 GFakXLxx+65TkdgzEtz0Tlzpbnq9yA7/IbNL4RySZS0s53Rx07r66Ro5en32Yvn7WVE9W
	 Da8DdsP9BXxa5AuRGRB0XGp+nnYbY7AfJO+uN0yiY2anBJ36N1Zgwrg7lJeRX1izKPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=B3+uMcX7;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB63606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 01:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=B3+uMcX7
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd84544573so26301805e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 17:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798248250; x=1798853050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
        b=B3+uMcX74hheWZEyB98bt5kygiRTvQ/j3x1Zk6oRU5ElZo1HIgiRAvFh3f5xSRT811
         MZVgU8blBHGjaM+XL6lmOHDO4kVmCbIKMuNqAv+47bwaNeTFXJa8m4TbGUqrNcOwoBCV
         KPAdI26Jcv1ftOYMXvZVXhE//YN//aSdymeOcWd+hyMqxejWhQEPv+NeXPU6qS7W7bql
         lvjL/rLI5f3L5vB8IatcQl2FWmMwTw9z3AfUGW/dIO/6OLYa9UKNfC3LaFhezyJDuK2Q
         MP0sc0IjXugbPVVTLoYuVkEUQwBGtvyUHuIg84OmGhUVSdukqAhkykALuJ/Pkxpr2k5Z
         5JPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798248250; x=1798853050;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C4/zaCDkTIdX6E0hWno2R+oUJnmAbtrikrhS/7TmwPQ=;
        b=U+rOHanoHh4TNmoXgDpB7fZbiLLNg6Nn0CQlxnxGG7AvfYKkbczHGg4RheiNA83Gog
         r8S+uXEfYe9bN2bLRtha68vh9/TQm41zZ3O2YqHxTbrLAdS7x3+z2KfSQ2Wau9udb3xa
         qG3FPP+NdxMy23fEY1rUddCHqannLem5JRFUYV3raMKdNV92bFRFzwmNFlXRDO24WDNK
         O6Urr3gY5feZCvmkB5d9fg0rEUbEf2oy/lsjpUmtXC9leGDlvYbuLzQ4urtnEZxwa6FP
         ppLrY9lhy0L8miDexDHIWt6dhkJi+0mCfemeT3f8HW4XnVTpHejiU/u1QVLcqRfTOy1I
         DoaA==
X-Forwarded-Encrypted: i=1; AL+hErFMzMDc0XwJ6dE3dgyTm4mIABfV1DfJRgO8O+0tvDaZIV37UdPotE/eprGR9b17tF6VMZrXwI/lt7SntrQ4@vger.kernel.org
X-Gm-Message-State: AB4q+uEMdfuXulBgualYgJe6Zsh5j4+rvWqgILjFwc4rm5WQVvs1aM1/
	OFCUm/5weMQ5jTBoImt/0Ufn7giHmdm0Q3WdzaKhrBUSFNsd4KmQ8UXRNh23ipn6rGo=
X-Gm-Gg: AZFdTZftOkB4o9ZrvQgxJ3G3xukIcP6CO44/wuvSAN2E1hXMpbkBrHbjn++yziEObJo
	N5iL0hdJ9TP8vreGbrcMhNiWTgVCANbQL/YAjL4uDn4vMtUz0iMbFZFbx9sX0LJ4t1RTBwwN8DD
	c0xyUUxIHtA4JpT1YXtCoZcbfmsEwbS2S8tN3IVK9x3rdqa2sC0AvlMyokG9R05pLIzKGcxtKWO
	EaTAmynf+I5iI0FvlDIjB0gUXANU8UhK6GvEn+bJ/0Vm6NKBY0J4C1W2tRffQcn26KNDOWSh/Or
	V9U7lqZkkE+OwX8qEYm88OqFcb0CjAAxmOwgSyuyP843UquNqjVo1Lm55g8p+ymVSVGi/CrK8OZ
	2Ic5BwxG8rjZSVFheLC8UxGJ9HY26wAQOcVCr6zM1NUOF7Uz9qtVzdjRGKYVUI29I+PUCenLjPZ
	ZPFNRyiZ9TBKcLB5/70ku5vEISl0aoechPKAzto6Oul+HCwmeXOe4YF9fbhDkSG8zJ/4nOzgM2X
	fD5Y117C1GY2u0l2QEHOlveLO8UQf6fHn6H/Q6ZD4ASL7pOSwUArp2f2SNYrIfiEdHpAhoMcjHF
	P62evd53NNtLiu6qh87KhsNGpxOkCanvxRMn40Yh7fpbWOwIYaJ7FpIx53n3lECT6Nk56kC4m0D
	MvXMYfBm1zbNukgRveKBiZ9+G0MRVO5Gi2RGg3DuxodoxyrSv9E6vLp3vgZFSC9odKfzWF2uj6x
	ta+/Hz71Gb7KV59BHzlfcW4a4kDw==
X-Received: by 2002:a05:600c:3b8b:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bdcf8913cdmr198171125e9.5.1798248249995;
        Fri, 25 Dec 2026 17:24:09 -0800 (PST)
Received: from ?IPV6:2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c? ([2409:8a20:4ac5:d50:d72d:8be3:4778:2a6c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm17714248a91.1.2026.12.25.17.24.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 17:24:09 -0800 (PST)
Message-ID: <69879eb5-ab69-407f-a128-a84eea71c4d8@clyso.com>
Date: Sat, 26 Dec 2026 02:24:02 +0100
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
Subject: Re: [PATCH 06/11] cachefiles: record on disk that the backing file
 got a hole
To: Markus Elfring <Markus.Elfring@web.de>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, netfs@lists.linux.dev,
 Christian Brauner <brauner@kernel.org>, David Howells <dhowells@redhat.com>,
 Paulo Alcantara <pc@manguebit.org>
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org
References: <20261225-cachefiles-state-v1-6-583240f65562@clyso.com>
 <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <473962f2-2ce4-4fc2-9487-55206e9d8edc@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for your feedback so quickly.

On 12/25/26 3:10 PM, Markus Elfring wrote:
> …
>> +++ b/fs/cachefiles/xattr.c
> …
>> @@ -264,14 +265,20 @@ void cachefiles_prepare_to_write(struct fscache_cookie *cookie)
> …
>>   	_enter("c=%08x", object->cookie->debug_id);
>>   
>> +	/* Don't let cachefiles_note_hole() replace the marker. */
>> +	nofs_flags = memalloc_nofs_save();
>> +	mutex_lock(&object->size_lock);
>>   	if (!test_bit(CACHEFILES_OBJECT_USING_TMPFILE, &object->flags)) {
> …
>>   	}
>> +	mutex_unlock(&object->size_lock);
>> +	memalloc_nofs_restore(nofs_flags);
>> +}
> …
> 
> Would you become interested to apply a macro call like “scoped_guard(mutex, &object->size_lock)”?
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253
> 

I'd rather keep it as it is.  cachefiles_prepare_to_write() has a single
exit, so there is no unlock path that a guard would save, and the
memalloc_nofs_save()/memalloc_nofs_restore() pair around the mutex stays
open-coded either way.  fs/cachefiles and fs/netfs don't use guard() or
scoped_guard() anywhere today, and the other four users of size_lock
take it with mutex_lock()/mutex_unlock(); a fix that is meant for stable
shouldn't be the place to start a different style.

What do you think ?

Thanks,
Xiubo



> Regards,
> Markus

