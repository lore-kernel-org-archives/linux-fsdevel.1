Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239884;
	b=KEJiKFe1BELcQoLVAE1crecoNykWbzy6J6BG4bUB+YI0vEg9RHe5X4kaTow3c+RkxE/D
	 EAXCLkrBClCz0sLEc5Sn7ef0vCmV5cbYv1+6F8QjR11NIQHXaxwWg2bx68qeE2uHOZq+x
	 gGs9Qy6gl+wPfUypsflApb6W3SztzwnTLAC7vguoL7t30t1l/cd3wEY/44lf/eL+PBeHb
	 iXqlY8lX+suaS5B5kGiTn43PnrPuTUQsbidm6ziRBrDz+XVwLD3/A2vDzGzrpQDDuG/Eu
	 m44FSMCR7RE1JkCMa6X0DyVvIqZfSPNxDaYYvOSFsiUJpm144TvXhYsiGZiCqCe2NhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
	b=JN1JGvCSlnvOPNYeZJd4YAiCBGPCqfYTnit5g35/HcUTB4vHDqGwMKanGa+aYKbkKLri
	 /Vhac7ZsI2PNDZZFR5sDTMmLchX9oTTgc5arV7nT6dXLQZVG9IZGu4cnIk6vsoKin8c30
	 P7jRhe9YzFPnufHj/jvH2oBOwhTecHtR0XH7fPmgobMQuo/3Y13GuL9mKeOtccLZ0Nu1P
	 QDlmqEbCeP2/c08pMqxm/h9VqZ6TPic8xnoZNuMvZ8p8zqM56kNckiF0YIbybhiU0ZFZA
	 ZiZ71umsa/n1DRqeaSIsZzTcqy9M5EoAglgXexSmBYC9VQM0weEP0TKHJD+aL8McE0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aYs4Ytfm;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58429606C808
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 09:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58429606C808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aYs4Ytfm
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2610082f8f.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 01:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797239883; x=1797844683; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
        b=aYs4YtfmXVjJLkBgsB17sq8agnXmkOoXbYyJIu0OqvkJFayX3pthbmoUZdPudxgP1O
         VFYuzIbmub4KMgLghLKbstdJIDjVvQM4DLXH0OJX55ViXKQaQHUZA4Oufan5NoOoZcUu
         IZ1ujmryAMgwTOQHoTWvhJd2/LZoRqzWnCFnkwlthfcryZzWEYgf/GHzoXw+QFqdhDx5
         RX+R12XOqRPBiyKBGwiFkHsQrbYUX2cTrUoZIpMwFU1eUfTbdxP2OEQpY7q2VbUDa97r
         AgnP8DUTyM1Omm/G/Ka32Up0gA3RIcZTgKGCC8FAw2aAkcRvqFrPRA2mmE10Kov42aKN
         o6JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239883; x=1797844683;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
        b=Q3Oxd+K/Xwt2NV2E26Ny/VsrOZSRv5riyvk7IYfA28aJBGkyX0BEDltZvGBCLhA8mS
         cjoJpK80hJwpJ+2Buc+I3/bLDqRr+CJP41ltpmWFw4DwlvGyfDWXVSgAKcll/ETcI88d
         NbbAJBVUrTKOm4rdRdy5fI/o5hLN5o3l0o6QD3ftAj7mPZoh40Xc3I0Dv0VBqAVb35X6
         kLxwZrmAWL0jWkR0eALHnT+7b6RCpZPzaY3y3esJ81mYjP8D6Djoy5rkqq/4V7836TPF
         4Sl2No7Gfzd+josOoaYBc+GUQsqQHlrdM5w2YMQZpMF5/QKW7Xa82HBIvQADjBP2GmMP
         6Cgw==
X-Forwarded-Encrypted: i=1; AL+hErHyA9QBpWwKTqd1aRcBkacDQx4XWOj8qRlOafdjz93yFZ/nqUzuRdciC6SDacpfR8lXMixd90ogNfSTPGH5@vger.kernel.org
X-Gm-Message-State: AB4q+uHRpB1GKhUF2/OR+WfLuHwlAk3JkqIPSVawOHjtdsK8jBxEPooT
	i+uDGal80A37/4mCDkDqpJdtvz6m6tifUzQ8DVQj6wzO2O54LYe8dxVephaoBEhsTOo=
X-Gm-Gg: AZFdTZdEoY16TxubtdO7W0f2BThMx3YPXp8f0MpiPUTPSRk7eubMe+3pZNuDxMySjEN
	vesHbBA+GVuxB9AvYiRer2okNQyZ9/2JqI5E4YH9m+/WdHM1onrMrP3lhznqq8hFyyMtWevGKLR
	kvepKVDZKa2adus+6MeMWwkFng29aIALCEEPjnMlHL060yGRBYqJZHSRIUquKcfM7XB+C2004XI
	//4TTNzUnn4vnGDzGK6PB6WPhC/UNxn2RptU/vVEVDzN9FwpmbCcteDpM7iQwz0+R6eRa58A7Uc
	ivbtES6TH6++j5+vpyU9yfEaWSP+PjvH5XCfij82d2I4ezSvHoX91gd9VH3uNTyjz+Epby57eQi
	XSz85yPZm6nXz6G8ZysbMTdSFBMYb+hRgMqFEtysJELuut+BedY1/aiB4wEqtvhlPg3hkKHMPjI
	XxA9qn/Np/69boIadzQ3G1Uoxsu7mh6jMNSnJZwaKCX90Ezyfv0NzYBfBNgZ+DkXHv4VraNtFzg
	NtdTBN4jB2gpnv+/Pkd4tLVKRsPU6+aDMSMoeYTiK+5YyXhV3SJeyD6Dk/7IDSlO1ErEXDcCiha
	83gs2r+AH5goIxbfH9h/
X-Received: by 2002:a05:6000:299c:20b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4e55aca4cc5mr6672796f8f.49.1797239882529;
        Mon, 14 Dec 2026 01:18:02 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261738sm9121107f8f.52.2026.12.14.01.18.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:18:02 -0800 (PST)
Date: Mon, 14 Dec 2026 10:17:59 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 2/2] docs: filesystems: proc: Clarify the p flag in
 /proc/consoles
Message-ID: <ax-0R3_GTII-Jh9-@pathway>
References: <cover.1797013080.git.chris@chrisdown.name>
 <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>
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
In-Reply-To: <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>

On Fri 2026-12-11 13:34:17, Chris Down wrote:
> The current description doesn't say what CON_PRINTBUFFER does. The flag
> makes a console replay the existing printk backlog when it is
> registered, and register_console() clears it on the preferred console if
> a boot console was already registered, which is why p can be absent.
> Describe the behaviour instead.
> 
> Suggested-by: John Ogness <john.ogness@linutronix.de>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Petr Mladek <pmladek@suse.com>

Best Regards,
Petr
