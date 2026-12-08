Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763349;
	b=O2QlANk2uXXFGA8hoKN5mMbBSKZMbZw2FMUZ3tZWF7pABofBNyEvIuVXbCNxh2i/DND3
	 e7mZRVLBZCsJIh0Q6eLiqgpmP/kjfEstMxairhHzLVxOnkDlz1V/HQg7PDKQojH8R6tMh
	 3ihoC/EfL6RN8TlKVatz9tC54CEe+Ld8fC4JluBp9JPGb++DDgcYuTu1z9jYdprn1dVkY
	 X0BKPMv1SwWtkoJNIuQQdA8nlRI7tzxyVJYMb+WttawNkpo1jA2vE+wTjA0q6vBaHt9zC
	 r89/WgpERNMZcjH0mJ4eNGq+RKp5VGyPdpUZFU/qO58WLf9pg95OURzfy2tBHdcL4GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=rOKaFzJUhm3CNr300i52DIOVz/1ODwF9nP+N8eZJPSY=;
	b=GWQFvYZL3ZmzNsg6Z2pnzc6UVkAbiI9+l7WcwZLlzcO0kPD/uwUnxNlkfUxHIDUB1bBB
	 frHXD+2lD2Q4k01tQS3nsLEU5P+CqDVguqWy4GndTLmQgIhC7matSTUmH5hcxAE80DcB+
	 VFI8zPYUuJUHoM1jTUV4DzfnpaBp+v4VDvbjMMXoPVG5XaPdnCez84ZSMTE6WERd2PgNg
	 ndFzEdIkxmyoyJhm2BDywEcQHWncfyeKyI57LRj7jK8kvNOM8W7khoBO+6zC7Jt2Tz8Zh
	 Fh40z2hfrTKPCGCcG58GtVMJWtDeaGog2XGid7E7r+CtpqOJh4E459n8quEH8ESXDfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qJ2sbFJb;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAEA606A32D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 20:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BAEA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qJ2sbFJb
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4c685c751so2971607b3.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 12:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796763348; x=1797368148; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rOKaFzJUhm3CNr300i52DIOVz/1ODwF9nP+N8eZJPSY=;
        b=qJ2sbFJbsMhem1xGrw3CsVAzm8c4D3Jr731+jNZt9gOITF6cHkMklHi39V17XoEOys
         hyDu+wqo+6k/60qInjfTrMaYXxSLACuH4M8IewU4DMMsVASaIXx7oPj8WwHIzA/tkmB/
         Ci0117E/3VKQuK2J3jA0gKruTvkD+qRcWj9QE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763348; x=1797368148;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOKaFzJUhm3CNr300i52DIOVz/1ODwF9nP+N8eZJPSY=;
        b=I2fXh6XwJbaBMf0BlEVQKiAXDpOprNV8Vi6XLRl3FaGRbOyi8Sy6WBDA8dybPmVILM
         svZ4taCMPCfi+r9KqyP1RjxMoLWTZWM4p8KLykWiVuIqKki47eJD7vDAYcGEp/C0s5Im
         ECACodNLFoZi8i11SElyJHav6yOfOwT0j0C+hz2uAfOPFDASiDQO0nfOD6lk3aLf5BMx
         czaG9msaJ8Dwz7PaIvqVlbcynnkiz946qiW75sTqLHeCh6DJi2QWExsf2nHJT4CwF1Qr
         PtmLU/SJg++19WT/62zBCo3MZhwhGHvoJCF0mTcE15jk6+AHn/xwOKV9LtWuxTx3ii0J
         AN2g==
X-Forwarded-Encrypted: i=1; AL+hErFFfVwWCsIjL/6/hFL/z25rnPqNmymbevDPvnBfkyARz+IrOaBcZcMQZwUEkaZha7MLbbzPY5HANh3d5yBm@vger.kernel.org
X-Gm-Message-State: AB4q+uFV2CA64ksH506f+6orl7hhnNZDgEJRCX8gJnm3E00pbzwS5OX0
	Paq1t8yVQOPCwDiCakRG35GLT5Pw/EkdG5J/SPl8/yL1/4VhlvRdHcC1hzYtaTrns5g=
X-Gm-Gg: AZFdTZeSOEKTN5Oap1ldKTKADEyoJYGT/d3OjAJjKIj+H4NSwfQmswYasVGVPuXSBK8
	RYCkNx4wQLRRAW2NRnoRPQgZenLjzOYvKrw7t6lQs2fRxFJI2dgWz83FwTA8tOO3g366G/4Ijwl
	2elAbvmxg1m2PNk+mRTVAqGe2pWtebb7/sm7tqywyQ43Eowb/PoJ++m6qnBDoYqSG0HOJ+C5Rbo
	eYxP0lPhYtEwfHGi5zeauNIdtZOMiTf2xpHkMHhkcM+jsSp0aJolAhmiubLUtwwfbRBjY/JoCkO
	Pr/jrEaU6tMUYOk7i67H6rwvygyAp2nQUE74hUw0Gn+z57kuTcy8r6XLro7fOKPYzLyqZe1r3kb
	r83j1SIfems/hwzHPcIhinYMS8pZjeid1NkEP5RLsYMWzGGP9HGO2xQVCb4QVoJ4X8gprV11plc
	IrA5l/xzgBwTk29v4pK9d404zPr2etGDrIoFdrDacgpMj7NEC0xq4y8Q4azdn30qNH1akaFAu4b
	13eZFEWL6SBw/S/mvVksP7Qj2fTtml5vVQPoLZTHoU+LGu7Ch4J16AGpHuXkvhMqhdAwFz1BDfk
	HRM0v4Av0d7JncfAFzmFUUAuQ3CzlUV7XnDRPZDvABqQqFTp0DZD5qSlMwItKZmfSDkNwZZpL6d
	y6qLGz+TmQOlPsIDhrcgUhELwRTiEatD+ay6JGL32IPiiR7EcSYFMaoDK64Co6VEyGYv2jzZQ0m
	O3hg/imn9vbcOATlLIflwMWMUPname+otsCD8Nn/irBKpnnbfhdj5m5SdgLP7ZeQJRIPjDn12An
	Y+c4Vtv8mzjgukUlN36lpBH2dAKO7Hxwp03teOZ
X-Received: by 2002:a05:690c:dc8:b0:8b0:a957:80d4 with SMTP id 00721157ae682-8b735a974b6mr2154437b3.20.1796763348410;
        Tue, 08 Dec 2026 12:55:48 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm1078207b3.36.2026.12.08.12.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:55:47 -0800 (PST)
Date: Tue, 08 Dec 2026 15:55:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
 senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: consoles: Stop repeating the last console when the
 list changes between reads
In-Reply-To: <axgt7TJnJyaQZnia@ashevche-desk.local>
References: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
 <axe8fqVW2WhYbG2V@ashevche-desk.local> <axgodAGroPsmHVpK@chrisdown.name>
 <axgt7TJnJyaQZnia@ashevche-desk.local>
Message-ID: <axhu0ddLI5b_Xtn3@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Andy Shevchenko writes:
>I refer to this case 00ee22c28915 ("PM / wakeup: Use seq_open() to show wakeup
>stats"). Yes, I see that here we use procfs and it has some differences, but
>the question still stands: Are we sure the same condition may not happen here?

Aha, so your concern is that with seq_read_iter() allocation under
fragmentation could be very slow right?

If so yes, it does look like that is possible. Ok then, in v2 I will keep
the seq_operations so a read only ever needs one page. Although we should
avoid how they did it there, since that brings back the same problem :-)

I guess I will have c_start() find its place again from the last console it
showed rather than counting entries from the head of the list.

Thanks!

Chris
