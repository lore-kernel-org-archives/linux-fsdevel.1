Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277874;
	b=VkXamuU+IUBIhvBRSmu8alfjj7F9sAlM1aASOJ2L07QbGyf1T2FACo7evZlzpKHy/i5u
	 Rl9dzY/ZMLeb3qFZtLgSzabaSuncM2ozLpRWiK/igZOk+Yz5E8Dg4101FXuNQjgY/wO0M
	 KzUkom3YHxSop6eFTpUnXej9hb/FwwA3AwAG8rz2yXk/UUkWlA45Su31HYBSUb62+c5E4
	 IAjJlewAGaA3NHNxSkT2Bh4GCdpvwPjAE3G6j+8L6657Emv9m/dYGBjIzqDKiJJltwYmF
	 OT5B/ZSv3yJmIyGMq2lf8i0mrex/4s5VYv3UNugArbS8bJYAz6YYtCw5Cuu3Z/jQWpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8IxMCVkWaBPScR0jdHCBoUc0qMVw701qFy178hN0qcY=;
	b=3EuK19iwY57/kexYREvoIItIdApj7jhklWnOWhNHuVAke6TMXtewXLbBJnlHOubzWLFT
	 0e6EroQbddIjFkg0rgpAWJIXdhUV2/5HN6xAhQHdElQDWiqE+KUgiQW8sEy6nVqHaiKdR
	 o1YTR/+cONU2LMnCms0PJHXoD2unrmM+b/Hkk18JwWxxwe1MfyDC40osiL6DoD3eB+SDP
	 YKBcHan6bofb70KxDW8CcT0FXuRsz6G+A8pBcYNgVrspAIcm7apwrUTBWqZc9g4GiuETU
	 rOgYCh4HmAftTuDwt/wXviHUxer0/M/adMlCGcnwiXQYNjxnj2WL/LBJ+NucB3cZOVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ma1Tguqm;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E47606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 19:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ma1Tguqm
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2165385eec.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 11:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797277873; x=1797882673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8IxMCVkWaBPScR0jdHCBoUc0qMVw701qFy178hN0qcY=;
        b=Ma1TguqmOYrFao5cSgCmN29QGO7YK+mh5hfhl0gN/3e0R5bQ6S4RYRu2u1vHi4SWyW
         VPcbUfhIJWI7cCKwmcow8KfOHn4k0T3jYZAF6LaKN3Rc825BfMMeqXBQWplGTytRj9pa
         xKGpFPab4fXv9GB+TIU4DYpGmLKJ8ULteKIjRazC/C/1yTpxuemmlAB6ep3Pm0dBPJL6
         V9sz3IbQbWzaRP3UL7TTfR3qJu12ARJ1ZUOumHdhrrztb1IYpb0/kK1LZsE0p9/wijxu
         ScnG/ikLEkiE+1cmGjhzryuwTKcYweqDxnVJtOXkGNW/f3SklErl9k99ZV/KyAN5O/vK
         056g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277873; x=1797882673;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8IxMCVkWaBPScR0jdHCBoUc0qMVw701qFy178hN0qcY=;
        b=z4uel2JY481rISDx/L0wWhoqAbWdff4u7KZfb3xYVwJ0DZu++L4AweRCUM5jWtv/IY
         v+dwVrjE/Vwm/rkma7nROKZFNLaAJUc3w7GjxGbJcpWnOEwa34nm5wHoYL9XTxi9d9cQ
         vmjsUZvFRSXGXQYw3BIXnDtDFCJoNyRnBaW3s8NfO+dpU9/Gce3jY9Xigf6P74u9Y8SV
         MPEGhyuxE0jepAogxPOqn8BaTgYZVSmYK8iKiigECypH7b8D27p8xSa3o6W1wR6P1rTB
         ZYD4OgGBzUmlzp6wAWH2tsAdhJJ938cSuryoC7bXO4OGfi8Gyw9XgLj0hHQV2bsA076S
         T1yA==
X-Forwarded-Encrypted: i=1; AL+hErHUmnQ7f8gL0SEuqpFunn25DLlISVKiUzlhgaKR/u9NCgDUqDVdSKIGr4nNOvHANR1e+SMSc6rqYMQrPn0q@vger.kernel.org
X-Gm-Message-State: AB4q+uHR2uQ2w1m0iovdE+dyYppyEav1S1alTuvv/1QxXELCAlGeb6fM
	OVBw3xFMnEm17fw6qjk0TamfyLMCbe9+DDht0p2padhjhPDeV0VFQz2Ze2wW1FVzQPc=
X-Gm-Gg: AZFdTZftcw68BZ9XU2ELwXZJNKMVx5ZJL+ODt4cjrFYux+Gj+4RBOyvp6U+yRGp/4CM
	VB+Ha2YvVnR4G8mKVqSQO9I4OrpKJNnvRxVcwpriWMeQ4ogHxyF6hMqjiZpxioPZqWFfFV7FmeQ
	n3vwh/w6eQNklvnJPfNahrMqC2IkCc9DURSLsj15+ErrDrQzsYO1kwoMPO0EzlYDOuZdyO80dM7
	mVoYp9L9qL9Gjb8DdGcubG1pPkj+ms+ozjQ4OimbOmFc48CtnUIBKgobT1C6fJy5ciuw91voEd1
	2LlU9iT/8DEn8LgdN/HYPCMx4YlVxA4af6Fm5ECe8TQlnk4I+qsnaOuqT5arPQp0g6l1p0d0ngW
	KjdCGE7HAyzq4HsM3+412AzS/y1oWPgiiTzCGermPzNihI/sMR+OOgZh9eILQ4LAPEdRYrDgCSi
	vFKSxvi7NC8UM6n/grhp9BkQ6hu9CVt1oQpWDVjDPaSr5Y7rKCfl3PZd96w3E3t2dIsVmK4ccOi
	h6m2epQPESbq5j/XWeYyi1PlXR5v+Hrqc429wrMXdnrLEQFX/cZ2vD/Z4mKJ1FOQSRq/u587alx
	SqMifdOqwfG056B1yoKxKzFkDhfDsXYWxjHWpgA3CzoH4gPw9BJ3FayCAHnIvzKUAmdB9/FTmxG
	ahWYkZpjFA9mbserkeFU1ZamCYl5BUq3O/zdx4SwA2mf6qzVGxbSj//gGYe5vlgFLWrq1aQ==
X-Received: by 2002:a05:7300:a199:b0:386:b801:cd06 with SMTP id 5a478bee46e88-389f6485776mr9814184eec.40.1797277872846;
        Mon, 14 Dec 2026 11:51:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm27002286eec.21.2026.12.14.11.51.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:51:12 -0800 (PST)
Message-ID: <919bd240-7eb2-4a46-a561-107ec0016cef@kernel.dk>
Date: Mon, 14 Dec 2026 12:51:10 -0700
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
Subject: Re: [PATCH v2 RESEND] fs: shorten I/O that would extend past the
 maximum file offset
To: Matteo Croce <technoboy85@gmail.com>, linux-fsdevel@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>
Cc: Paul Eggert <eggert@cs.ucla.edu>, io-uring@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <20261121003356.290201-1-technoboy85@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261121003356.290201-1-technoboy85@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/21/26 6:37 PM, Matteo Croce wrote:
> rw_verify_area() fails with -EINVAL any read or write where
> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> Such a request should not fail: a read should return the bytes that
> are there up to the maximum offset, or 0 at end of file, and a write
> should write what fits and return a short count.

This doesn't appear to be generated against a current tree, please do
that.



-- 
Jens Axboe
