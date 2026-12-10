Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918509;
	b=xQuUM5xTB4TvLW2hI6rS894vH0e3QhdZq4i3cdpNkmfc2mCf1cEb3AdXF/gxHnqJVAbp
	 V8PU3dUMwDQsSTIleeqDhcrngNLtE4N77mFpp20Sa4jFSqC6BK3Zeie/T5VfJzNbQ/q10
	 mmUfVDaka/4q9YOd3sbBOzSfbue4GW7pREjYyhGt6h3MJYxzdq6a3fjtIFEZQbyZFMRnh
	 xvBGIah/1AClsOEyFUKGTIs07ystKlPZ6at1unm6TWyhmxQjyHPXLCqG8qP6Wr5ZFGEUk
	 /MX1v6TOzeNqXrW6TOKm/beMTCyxxhx6aHPPr2N3XegJkiUeKIooQYIZe9pWr+osDTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
	b=H+s7TT+ykEFDQJijw4lA58TZf71JxBuzEfpFVhLrYTkREomg6sj4NX4gdj87KqV72EHN
	 EoRDJc97Sq/2jEJgk2ThVWL32zsuJJNceYOlTFnRvCj+trtL1IG/00V8fPNvfCPP+BV4N
	 pqQQdDoXmhbGtIAcok7b/kPnirY70LRcSsTgDR3RErZl32+Y3sWL1dKc0AASwHd0cABH4
	 z4Is49QME4R+WNhhESyarl6uYow74FwKNlr42jv3qNyhjLAeVH+c31jGQnagNRmGKLC8H
	 ytYQOke4vz2zJZPDJHkjv/kMddC6lQXpDr0n+5J7N0xdUUc0/A+eroILfuk9tFstT1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N4GT8mOp;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FFF606A31D
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 16:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N4GT8mOp
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1610670f8f.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 08:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796918507; x=1797523307; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
        b=N4GT8mOpIdFhJ2yboeU+zHVr5hhXFDEdEI+aZk2YYGOikYZL9JwOewEZkJBKTHFako
         jW8dMhBnmV7iuQvp/IgaqLmYBnsVLdbVGReq5GMSOZKH1jqigJBjRUEKFQxa3H3P3IO4
         CLgClBI3CCuPVec4YABRpE/L5A2VeHkbrPzr/uwfBmkkjAx8+rZK8Cfb4+Sx13BrDF9z
         xmzA0TEGUOFOt8cd1ZIMR7U9lhxJIxZVRzc3rvr/22yL8J85U0lLXbZrjL3cxXAhvq3R
         MD/eiDzeVS+MHM3krw6ckxN8m3lOD10d+4HovLxMe6sUlLFQKZbfDdHT/9TfQ7tnjD0x
         4u9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918507; x=1797523307;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsyL1Es411xQBtWrzALaGJ6USL6Kr6aPHZ+rzXxBi5c=;
        b=DKjNk6yZKIDMIGU2/2vqVq/pYcq9WocOUxZnV/2BkKcL/wXRIaMzeWtMbDKfXKrEr1
         tjQ4ZKc14/vf8UciTFDknhk3dixsSXQTJx6KWtptwpzPjlSmb9lXacgVEx4W7zMhNuZs
         ckX4LsZwyvIZ2EMxzeEAPxdTKBczND68z1LJQoHdMx7NW6hXtkFnCHia8QPSS4aWOdCc
         JXGa6oGO5MWySIxVkNkYtT6hj5WIVoqXHqED2jbTZ4F4iLsKa2viRPJx0HqVNqlfVTze
         nAJqc4T4oTxAHXJhx0p+jl+hCGyP8YUtATz8sJCZHSG5FeswtiKdRR9gWfS5K6g3QCD3
         EUag==
X-Forwarded-Encrypted: i=1; AL+hErFSLSKWznXS+O84OhNjjhItDKIX4x83zc3xYp0JjrmG5spjrDSjpT5Ip2sUZvVD82YH/30TFAuqpXVAHDQw@vger.kernel.org
X-Gm-Message-State: AB4q+uHHfP5e1K+hor4IC0AffTb5jVWIUYwTINCDL0w12UcBgCVQ2eh4
	rgVccOO3UC43HG3Ds7BUVupGnoer2YtFO1cPbPkIyDoaBt6E82PZ+9V2sB+l9fNDw58=
X-Gm-Gg: AZFdTZcNV02X+0SuH+aRK0ESTtUF2U+6h7z+q3fFm5BLkFwcBiaIuR3akqR+oRxlegi
	59YyW5ZJL0CQJV6emdbDNezlfYGKx4eOWUdZGkP7PMD3wDGPUdG3I2Y6yjMAhMNKM2jtai6wHPk
	CHGjSbY6NAN0kaHkfjEabR+yzbH4ToS9U58J8OtLpRjyCiHyWsj8JdE31vvqqCwBGd2VYec7idT
	RlXS8It72ku84R6w3UPaP9M0D2XbOa52LkG0x0phrCVvIhB1WofDXan5EjDCsKN/DHTcuBM7cIq
	yxw2ahcpxbiJCQb4jsxJIb+yvSH7n9BpacQ+Ixzn5FB8LSfQx6houR07fwLs98A7gHdrFXZ+HUa
	1DEYmhv4vMcv/mLH91jNpl3/XE61PhbD3GibeJnT8Yf7ZobugskuYR00a0flh9E9lAJHjeCoom/
	OA5unvSoYijQWtdBsKd13TMmiRn71BztPF2gvCaj/2FVBlcslxoLg8q6i1r4ZM6tFAf78z3oUgF
	NeF9Bts8wTumNhCm44dxfqOHasEkoaj22QZ2qZ9fKx9+NcoWCUPUBB2neRRh69Vvg76vWGZ+D8X
	F+qpuLybD7wjGMr+ksrs
X-Received: by 2002:a5d:558e:0:b0:4a7:150e:cfe5 with SMTP id ffacd0b85a97d-4e04a82ce95mr8813657f8f.42.1796918507182;
        Thu, 10 Dec 2026 08:01:47 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm14040213f8f.42.2026.12.10.08.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:01:46 -0800 (PST)
Date: Thu, 10 Dec 2026 17:01:44 +0100
From: Petr Mladek <pmladek@suse.com>
To: John Ogness <john.ogness@linutronix.de>
Cc: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
Message-ID: <axrM6F6kueIpBHzl@pathway>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <871p7pzbn8.fsf@jogness.linutronix.de>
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
In-Reply-To: <871p7pzbn8.fsf@jogness.linutronix.de>

On Thu 2026-12-10 11:19:31, John Ogness wrote:
> On 2026-12-09, Chris Down <chris@chrisdown.name> wrote:
> > Since commit c83a20662dd0 ("proc: Add nbcon support for
> > /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> > console, but the table in proc.rst was never updated. Let's do so.
> >
> > --- a/Documentation/filesystems/proc.rst
> > +++ b/Documentation/filesystems/proc.rst
> > @@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
> >  /dev/console, you may simply look into the file /proc/consoles::
> >  
> >    > cat /proc/consoles
> > -  tty0                 -WU (ECp)       4:7
> > -  ttyS0                -W- (Ep)        4:64
> > +  ttyS0                -W- (EC N  a)    4:64
> 
> What example are you using where CON_PRINTBUFFER (p) is no longer set?

Great catch!

I have just seen it on my system with the command line:

nosplash earlycon=uart8250,io,0x3f8,115200 console=tty0 console=ttyS0,115200

It happens when there was a boot console registered:

void register_console(struct console *newcon)
{
[...]
	/*
	 * If we have a bootconsole, and are switching to a real console,
	 * don't print everything out again, since when the boot console, and
	 * the real console are the same physical device, it's annoying to
	 * see the beginning boot messages twice
	 */
	if (bootcon_registered &&
	    ((newcon->flags & (CON_CONSDEV | CON_BOOT)) == CON_CONSDEV)) {
		newcon->flags &= ~CON_PRINTBUFFER;
	}
[...]
}

Would you prefer to add the 'p' into the example, please?
Or is the patch OK after all?

> > +  tty0                 -WU (E   p  )    4:1
> >  

Best Regards,
Petr
