Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977410;
	b=Hs7rPjL6aj9DbWNR2p5r/nuMO2AiAu7FzAxFgrtpkWHxlcT5PP12BdqUQ+CXD7L4hHxY
	 h/WD8c4x6PDRRHzmoF3k6B11Y5yEGsbbMsmhxUN9n4U/6wVjVibCh18sh1761agOOqO44
	 o1nfrTpypkgpY8Eh/vXmatdMZcOzcL0Bg2FYOGAvAIyb2ihp0ebI15aSN9ZbWMwVk95mP
	 DWYpw77g0/Om3Qxcjo0gWEACPdiJGmiaJNIXr7EmnSXR8v/IfEMR2tqtfXhS3ynHoMqlr
	 nzU58X+0geL6lne5DPcSmpBcnURW1cAGHqvVV/n523X3lbOgoTiBEWP3a+cbmpuqNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977410;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3nMlKHjdaYfW19Bb93OwI7g7NCOoOKFMqRmFGszopd8=;
	b=hZApO8xDMdmxRBzStlLITmcc0EaCyFwDmuZ8/9z00RDFIcKLrdw9ObL9GUPFCVxX+u/z
	 /7gF73whb85FMCnH3mwAID8OCUZuRRSTPZwWZaU2Ub0sKAAYD8qslKod0cLz6onD6F4Iy
	 ZuYUx/dmDj03qk7SaleDka4uOS1uKax9kejDIUD9ptt2enE+lNlOB7CT2kxLBrFAVXV6O
	 F0or3HGLb08nwq9dt+QDJ7C5C93UbmA/6Rn887fgNFiFUA3q6LjeNfCtnjz+Z6dCo1s+Y
	 zxjJylt07jaAHqCGrw9PMmgfw2QpCTvS2Vu34ETnqRGiSwOIf6JNPXDNVy6YPQTHl+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PXV5CVcX;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VTOeCNg+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625D5606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 08:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PXV5CVcX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VTOeCNg+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796977409;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3nMlKHjdaYfW19Bb93OwI7g7NCOoOKFMqRmFGszopd8=;
	b=PXV5CVcXni25kSph9LfTZhJvTH1dTYgCEaor4g766cT58961UnGH8rGjbZpCPL0K+pikQE
	VBUo2ied4moJ8qYkpNq0toZ3ES+MA4TTLq8w0ZYCCaSP/f/Yd0+Qrik44RBWenxZChEBL+
	pGjSaRStL+FxfPTp6dh9EP1k/z7q9iU=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-22-kd8laP0sOnC0Z6PklCfPSA-1; Fri, 11 Dec 2026 08:23:27 +0000
X-MC-Unique: kd8laP0sOnC0Z6PklCfPSA-1
X-Mimecast-MFC-AGG-ID: kd8laP0sOnC0Z6PklCfPSA_1796977406
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc283439f9so5189725e9.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 00:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796977406; x=1797582206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3nMlKHjdaYfW19Bb93OwI7g7NCOoOKFMqRmFGszopd8=;
        b=VTOeCNg+1edWvscXJiq6X8ZHgi6dt/eRRPBTbHofNb8BGYoNa/XsinCm2rPIoAP3OO
         X5SIFLEijEWYYJpSPkbCwlxNdikWeIT4q/72P5I2BrJsnrp4dIcoQxlyipHCWuiQZ5zy
         s5HOcZz+RDCjvam/BddB5S7p2dr52N2LZ9GJ81PrqUAfEI5pY8NmrTwYy3DRzuygJc5F
         RLUWfrXL279cpyTNHTwawcYwknA4OW7hckcQRLKlBhIUB5Dcw9mw18q1blZ4vMCjrFcX
         NfOqhXViDsf6QPkmj7H8xj8hrhMApw5WEP9dD7Wc+YADCQUo5+nasNDXJh/5/HqAnlW3
         fwKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977406; x=1797582206;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nMlKHjdaYfW19Bb93OwI7g7NCOoOKFMqRmFGszopd8=;
        b=kJ0PHF4aZ6MBEuNYDkLiadC2uwIhWJfgv395GODK2ixH1vxAZaDsAX49gnI1djYxt3
         BoeEaiS0z3Wo3oGrqR02ObQ0AvxNWZzzB4wgA/iHo3fVXlqK692hnBnDlTuMMChYhrT/
         GxHMJuaEuHiX5btUYmKu6G0z7/1oCrdOFnW5mQoSMavYsAZ0iDppYJeMi+jN9s2Kdzzm
         MPbLXDOX0EcBfZLbZIA4yJtOFlGnlT+2g0oM6f5tHv99CrEa3Mm8zsV/wWKfVCHIvnZm
         Qa5bObGgmNW2RHfGXlB2isv+DdWyOsEbfOuk5IMEYacvmPUNd2Yydb6B4t9dVO2pRDWH
         +0mA==
X-Forwarded-Encrypted: i=1; AL+hErGeJTNO2W1dIVWeFj5XrBWxn74pIkiXxQVJfQofaLEIFSkIcGSQ/6UoeGFR5vYGZbpxlx+nF4fHLJ9ATInK@vger.kernel.org
X-Gm-Message-State: APuU4Z83Q1un/moMMSPvNR7UAsgs+b5zJHtIJ2b7N+XE4CY4uEU8QdrA
	MPirnics4o+ocS07Q8jsSUXUyXV3uQKJ9VNgKQdgbxGgXhuTu5x8ZGeevA4tQc/Akg7t6ROetaL
	3QbesYKqQI/zPGvIeJ70inSV3TKqF30/4IqyP99LkxV0pTRJaaj2HV1ySN5wIbef84Zy7NeIz0k
	8=
X-Gm-Gg: AZFdTZcgFO8c1Ug5GqLhe4diHL5LHYqsyRDNNZvozhEdfp0RUpdr7Iurri+ZXA+b/DI
	9c9C7XcJmvuYJF154vEvksUABQlJcjHmQXsBsVNPMPHQd+FPcA4t/KdiI66/x6kthAGNBseLD5I
	fYWYtuhDD/TUp7pj/wC1rqVxW3M/fZh48eue6S1+N9rpa8mJUUgNNw/qAXOUSLbv88ND8ayzVWh
	5zs9VeyoQS8yU0vhH9xB5vjW4Ul+KHPQiamTbkk4ZL/N5x/UokXGLimQxLYAQS1aG0CfIPsf0S1
	O6p88OebXsF0TvBhbUh6rSm6ZJ01iuZ4pSyFQfAU+S+Mmo5WRpGl3aJDbdRiV7gpqTtgxpyUt9C
	ZxPGSkSrYD8F+bJlYg/w3rcq/J6YJrmfTIkCw3k1fQQsW2faESSBh1qGspM2yQ2DXyUYrfpNtdx
	fF1sUa/RgbPuaiYYnHmMQnTCeeIctQ3R0EoChRKVy2hPny
X-Received: by 2002:a05:600c:6995:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bc27a472ecmr33179135e9.28.1796977406136;
        Fri, 11 Dec 2026 00:23:26 -0800 (PST)
X-Received: by 2002:a05:600c:6995:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bc27a472ecmr33178735e9.28.1796977405737;
        Fri, 11 Dec 2026 00:23:25 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm51618715e9.5.2026.12.11.00.23.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:23:25 -0800 (PST)
Message-ID: <456e2daa-cd0b-414c-8a86-e35afaabfba2@redhat.com>
Date: Fri, 11 Dec 2026 09:23:24 +0100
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
Subject: Re: [PATCH] splice: clamp an over-reported sendmsg result in
 splice_to_socket()
To: Christian Brauner <brauner@kernel.org>,
 Willem de Bruijn <willemb@google.com>
Cc: Jan Kara <jack@suse.cz>, David Howells <dhowells@redhat.com>,
 Jakub Kicinski <kuba@kernel.org>, Cheng Yongkang <teel4res@gmail.com>,
 Alexander Viro <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org,
 netdev@vger.kernel.org, Kyuwon Cho <kyuwon.cho@skku.edu>
References: <179607207060.562302.2730435649142138817@skku.edu>
 <20261211-aberwitz-strophen-bauwagen-d2a7d93e4a33@brauner>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261211-aberwitz-strophen-bauwagen-d2a7d93e4a33@brauner>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Adding Willem.

On 12/11/26 00:57, Christian Brauner wrote:
> On Fri, 04 Dec 2026 01:38:13 +0900, Kyuwon Cho wrote:
>> splice_to_socket() hands sock_sendmsg() a bvec iterator of len - remain
>> bytes from the pipe and then releases pipe buffers for as many bytes as
>> sock_sendmsg() reports. A packet socket with a TX ring sends the frames
>> of its ring instead of the iterator and returns their size, which can
>> be more than it was given. The loop then walks past the buffers it
>> handed over and releases an empty pipe buffer:
>>
>> [...]
> 
> Applied to the vfs.fixes branch of the vfs/vfs.git tree.
> Patches in the vfs.fixes branch should appear in linux-next soon.
> 
> Please report any outstanding bugs that were missed during review in a
> new review to the original patch series allowing us to drop it.
> 
> It's encouraged to provide Acked-bys and Reviewed-bys even though the
> patch has now been applied. If possible patch trailers will be updated.
> 
> Note that commit hashes shown below are subject to change due to rebase,
> trailer updates or similar. If in doubt, please check the listed branch.
> 
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
> branch: vfs.fixes
> 
> [1/1] splice: clamp an over-reported sendmsg result in splice_to_socket()
>        https://git.kernel.org/vfs/vfs/c/ee1c900b48c5

