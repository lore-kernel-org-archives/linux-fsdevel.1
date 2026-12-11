Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981459;
	b=l+fHsGRJyIk2VrBR9FhUfiKx9l0rFeUzsMIzHI5+f8PMRy0nDmDhRJBg8LfFES8Fg43q
	 QCVFXI7q4PWCGDAKcb+vLpEe/p9+/CkgKVfNH6q7t3TYZX2uac9F+YIUaLqGT7Uo9rtwV
	 9yxzfie2PKjVaCqergu/6ZwJcv8s10uUvkhlTmx4VFhWqiYyyB8TNVqpZA7+IhyCCtM5Z
	 psYOk9THvS45IyRWXHKoqpfJWflnrDC9lAr0AVoWHyvMJDRQerc/0/p2G79qC+PUUsJVm
	 4AFwvHMk2mJ5gCtT1fydIrbzSg0D4K7Nx96KdVEQSFtKdwFAF8D0AQL0BeKSFxqTSJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981459;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=2G49E+qArgAomK8t0Jhww0+c2TLNuNkszHwSTHuxzWk=;
	b=4iIHtkPQj/z3aPcKVJ841y/fnFS8W5MIhT+aaIXuTHExE8qeNKkYiKemPs07Xw0edXnL
	 xny7ktSu+2RHHOb5DEb6Ndq7mDHyyLet8or9BrVn22JYux7cxiFlObA6C63aViTr7wH/5
	 USa4lIwK4+NzpOmfxj71pDHnNe6c4RzJ4oX4lODt6Wk3vgbjNgpNNBXmbBQZmMgavqyjb
	 SZW75+Ei7Q53/Xz56YVW5TTgv5v6DSVNWNKdhogypAkdBlTegj2esnCDqFCVp5eiirkHZ
	 rXxcE3i+sFm/2gRhuyezr8s1vvkH9TC2lCkMfvoruwN0l/DdA3P0HzCzXnC/1Sq2S/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=h8HV2USv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Ll1hmkU4;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD3B606A336;
	Fri, 11 Dec 2026 09:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD3B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=h8HV2USv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Ll1hmkU4
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796981456;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2G49E+qArgAomK8t0Jhww0+c2TLNuNkszHwSTHuxzWk=;
	b=h8HV2USvmSK7XmwB/BirgY5v29LFxhjd1zWXt9wsEF1gH2mhX8LnyR7iTv//deSD1VLzfE
	/n1UtypglsWMOcoFksVkOhsz6MEpqMon5NuVvoOEnvxJ+qNxcvhAYBreV0zPCPhDl8O5A2
	9W7d4XNm4haBN/0EeB1tw3sbTEL0tSaMNaKDfqEH3M72NSig57Jzzl9XcAxy/r7fX9h97h
	hYeBRg/ysPkMJ6HtnCNBQtwyAPXqKKt0RoZeJrSVgjmzWWX4rEP1YgIwtRt0hh0gdQHpJQ
	kLOMOqWXPpaj2dBq1k+GAf+VD5sBcWb3W9kHHreGDv3oBIKhGPenWhzdL7QGvw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796981456;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2G49E+qArgAomK8t0Jhww0+c2TLNuNkszHwSTHuxzWk=;
	b=Ll1hmkU4tT7OQjMntJAWor9p8cCktVW8VRIqgamdaT8DQfd/j1Mxw+8bd7YSb/ZB1iLAgA
	75d75LbSbqz3PZBg==
To: Randy Dunlap <rdunlap@infradead.org>, Chris Down <chris@chrisdown.name>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Petr Mladek
 <pmladek@suse.com>, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
In-Reply-To: <6acc98a8-c73e-4a76-923f-8f6dc4a7bbe9@infradead.org>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <871p7pzbn8.fsf@jogness.linutronix.de>
 <6acc98a8-c73e-4a76-923f-8f6dc4a7bbe9@infradead.org>
Date: Fri, 11 Dec 2026 10:36:56 +0106
Message-ID: <87o6asw4dr.fsf@jogness.linutronix.de>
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

On 2026-12-10, Randy Dunlap <rdunlap@infradead.org> wrote:
>>>    > cat /proc/consoles
>>> -  tty0                 -WU (ECp)       4:7
>>> -  ttyS0                -W- (Ep)        4:64
>>> +  ttyS0                -W- (EC N  a)    4:64
>> 
>> What example are you using where CON_PRINTBUFFER (p) is no longer set?

I am fine with the removal of 'p' in the ttyS0 example.

Reviewed-by: John Ogness <john.ogness@linutronix.de>

(more below...)

>>> +  tty0                 -WU (E   p  )    4:1
>>>  
>>>  The columns are:
>>>  
>>> @@ -1685,6 +1685,7 @@ The columns are:
>>>  | flags              | * E = it is enabled                                   |
>>>  |                    | * C = it is preferred console                         |
>>>  |                    | * B = it is primary boot console                      |
>>> +|                    | * N = it is an nbcon console                          |
>>>  |                    | * p = it is used for printk buffer                    |
>> 
>> And this description of p is pretty bad. It should be something like:
>> 
>>    |                    | * p = it is replays printk backlog on registration
>
>                                   it is used to replay ...
> or
>                                   it replays ...

I would appreciate it if you could also fix this.

    "it replays printk backlog on registration"

looks good to me.

John
