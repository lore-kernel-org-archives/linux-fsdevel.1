Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785925;
	b=d35paFov+8by7h6qFWes1r8hIlilP8QQ1w6QldbC3vZNfGWaEMf+uzjGSo7DOG7rK7Ok
	 76s4HGEmax+Mpywpp5oMqs+4udn8Wt2kOCpjVaQrzXkcMPF0kCfpZaT3XPIXrt5NRc1DH
	 tNLvF6STsg31tHpp3Bv4sI+N0jYG+I7JYX1rhKgGar+amD7iRkpXBSnSO18LyLay9g3r1
	 NE53seOTRLt6ZDu4Ei0dhaoO8Sps3Ta2udKhKOEtHuLrvDk4+2HFddPBbeQ14Sh4cgqe7
	 uSV+LAqOPzwof6DZ0ootSDuQPto58IGIHYK5R4pagoby1aBdsT102klWpz+CKqUIa8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ayPmKlkUUmnyCo0t+2PkX2ZUZWOt6CrY9QZB6VFOYAQ=;
	b=Q+FqzL2UUUjna0mpJPwzKEJBGPEh0O+v4RXoXOBKyUO7rHv/9ucxZCy7WkUmRyqvKJXR
	 Pi8qq6fumaJMfbG+jHz9/0SoCgHKwCZRyYdrSjXDQNa/SSuX0zc41G+TJHFOXLPLC3jfJ
	 MZHNQbfxBVCAAM93nmiIT1dOksb/aW2ugZhxvt3LBoZk7MlioMT4ucakby2CQlqXYagwd
	 3MVPlX8gKrs7drVP0nGmYWd98Cqv3gmYCy97jHgaUJ1QCAt+4kcYR9lyFGRrUZi2ADrSQ
	 m4riHykeDllGe1AefqwsMlw0qzaGkG/rvwjTLaU1UuzsnbIVAjR7zPtnlGJ+7kg2M1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xM7oQwNz;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8DC606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 03:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA8DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xM7oQwNz
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385d8a00598so483308eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 19:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796785924; x=1797390724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ayPmKlkUUmnyCo0t+2PkX2ZUZWOt6CrY9QZB6VFOYAQ=;
        b=xM7oQwNzdpP/qZXSNlm2jB+c4T0sY7/gbQWbOZLQTUBK7kUj5uh0QudiTTXsksiveY
         9RK8CFnEdOEqQYHz4cToXK8Nf7oxRQFB2rQe6BKUOy3tfLEBTTui90WD1A6jG+nR0kj9
         NIKbiTlOOnaR9qmDPi7TAdyupCAcj7yHnFHsu5l6HZlQWVb0rXbrFbF5W/bCeKV9rF7k
         JsMuIBni40PkBvrZSx4Hlg/x2RUTg/Hv7YwaWkyK28h1vN3P++KuZ6LRE9asifR82Tlh
         sPue53/KizJGCgcDZqUGBORt0FJDbdzzIMtnXPHw7/9ARX7ILZB0GG6JVmyl42BLepa0
         xrgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785924; x=1797390724;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ayPmKlkUUmnyCo0t+2PkX2ZUZWOt6CrY9QZB6VFOYAQ=;
        b=RM/u6AhlvQ97FkhJ96j07IXY0e4siaFOzoiY+97vZANll6FOepovk+Hzq/gwEat76D
         M+Ueb5AOdRfK2XYX+6GxhV/pFN3OprGzoGNcXVhkm070Fg+p0luCc26Q5/qD6DNs5B/g
         t9wvD6eo7obsrWumGnAIqNLL20ITIdziKDqm0oSXY6SbsGdzDdG+4aOoPHsjr34Uyzde
         3C0EBv7NxFChLsz01B/x9+MgZIob2gQ7wBH/WunHAziz10Rln1AwxqPHbO59q6D24Ha4
         1TDsa8p15lylArorTnLtsv+fbYRqkIh3OshZFCZy6v3HK0727ALUZfg+70W93SYjHNd7
         sxqQ==
X-Forwarded-Encrypted: i=1; AL+hErEIz8L1xsT/yFVuo2iqf3OvO6k9Uql2Xwoohe65pvjyEvI84NJDFMETxx4cAAlnGJpfl4n8TaNChf+e7Y61@vger.kernel.org
X-Gm-Message-State: AB4q+uHghq5WBp5Z9neZpvoheIgtncY1GdrX0qCG6vlCRE9kQtFvWbeR
	VbE6Ii3Lb4e8yZ+D9T2OiVtR2NGM2CgdKRGWV2Q+xKoHDO4tDo/Fr47o+meNSuYD65QxxfgixCX
	wLiL2TQU=
X-Gm-Gg: AZFdTZf/9jDNQ/Bx8B6wQqViUZJ3RcVVXinMFD2jgbZonLzo+qxQQ3hw1lfRlmrwgcX
	E/KmM2zUFPwQHVLyDeg8F5X8hg63IU9xbFlY+IOgbORV1BASXxktqn6BIAZWiruyTp6mOhIokS8
	uukT/hCBl3AmQVOFL9uHfgO4NWfkLOOEq1x7Ua4RzxqHjgBNVWz/ogZCU5x8h88+Ym855NGuJrl
	YUm57YGf7jOGCNkzPOjnsApWBGZa9SHzB7ATp0nEaihPDCgS67HvrAKEnwEIsGy5h/PA8J4PJgb
	S3XuUOsEzDbjjHUNqjeYucRTMaiiUB8svUNmt7IfKkAFxUrFIuMM2YaXrAWu4pYkT89D7r/efLY
	1z477bnhL2B0Z9qLpGGB3NaSK2WHB/kWx0wsi3yoFXHeZ1QAaDjre4mqc3849CbkrrV6HDt10bj
	zzohHpSKVydK1OUt6uOjLmMKVRlSmXArKEIIFZWUca6xlwnjcsLeR39BUF0MHUxtbvryD+RXSbg
	rWtUIolwdz+JYDjFnux5iVOM6Ut7p4Bi6UFHF6KyvjrrrS5wugTTAi80FAK4g9huMvJJwPaCWrK
	3qy6vk0rkMZv1z2iaaJ9D1ntWQlWQtIGBDK+Z+bYCiReDf75JHKcwPjXv06ufgr+jSZUAVqa/MH
	D+eYtz9VPewjAHkCBiqGZoWtFMwyBiJFFEvc7+MSfyWDjjWk=
X-Received: by 2002:a05:7301:5091:b0:386:a93c:a637 with SMTP id 5a478bee46e88-389bc39d46amr1398833eec.34.1796785923925;
        Tue, 08 Dec 2026 19:12:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm2793342eec.13.2026.12.08.19.12.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 19:12:03 -0800 (PST)
Message-ID: <ebb10665-59e8-42bb-9ba2-7a9eba14b385@kernel.dk>
Date: Tue, 8 Dec 2026 20:12:02 -0700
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
Subject: Re: [PATCH RFC v2] io_uring: add support for copy_file_range
To: Henrik Johansson <dahankzter@gmail.com>
Cc: io-uring@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com>
 <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
 <b15a186d-93fc-4eb5-81a0-63b6ad3b35ad@kernel.dk>
 <CAKOF694nj6Gi4kkpQC4oj4c9nJVyaSX7N-g9L7ORwvuR4Xr9cQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAKOF694nj6Gi4kkpQC4oj4c9nJVyaSX7N-g9L7ORwvuR4Xr9cQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 12:07 AM, Henrik Johansson wrote:
> On Mon, Dec 7, 2026 at 10:09?PM Jens Axboe <axboe@kernel.dk> wrote:
>>
>> On 12/7/26 1:56 PM, Henrik Ma Johansson via B4 Relay wrote:
>>> +int io_copy_file_range(struct io_kiocb *req, unsigned int issue_flags)
>>> +{
>>> +     struct io_splice *sp = io_kiocb_to_cmd(req, struct io_splice);
>>> +     struct file *out = sp->file_out;
>>> +     loff_t pos_in, pos_out;
>>> +     struct file *in;
>>> +     ssize_t ret;
>>> +
>>> +     WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
>>> +
>>> +     in = io_splice_get_file(req, issue_flags);
>>> +     if (!in) {
>>> +             ret = -EBADF;
>>> +             goto done;
>>> +     }
>>> +
>>> +     pos_in = (sp->off_in == -1) ? in->f_pos : sp->off_in;
>>> +     pos_out = (sp->off_out == -1) ? out->f_pos : sp->off_out;
>>> +
>>> +     ret = vfs_copy_file_range(in, pos_in, out, pos_out, sp->len, 0);
>>> +
>>> +     if (ret > 0) {
>>> +             if (sp->off_in == -1)
>>> +                     in->f_pos = pos_in + ret;
>>> +             if (sp->off_out == -1)
>>> +                     out->f_pos = pos_out + ret;
>>> +     }
>>
>> Let's please _not_ touch f_pos at all, it doesn't make any sense for an
>> async API. Both conceptually, but also because it can race with other
>> users/writers of it.
>>
>> And then the usual complaint on requiring io-wq to perform this, but
>> probably not a huge issue for something like this where you'd presumably
>> do larger copies.
>>
>> --
>> Jens Axboe
> Makes sense, I'll drop the f_pos handling completely and reject negative
> offsets with -EINVAL in prep.
> 
> Before I send a v3 (dropping RFC?), I wanted to ask you about the two
> small questions from the cover letter:
>     - failing IOSQE_IO_LINK on short copies (like splice/rw) vs errors only

Yes, there's HARDLINK to not do that, and links need to rely on full
completion to not break the chain.

>     - keeping audit_skip = 1

Looks correct, don't see other calls doing the audit call.

-- 
Jens Axboe
