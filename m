Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529823;
	b=DU4aokH7i3uI2KZb4sjR6EDU63yEULgBbXtAf2jH0f21GI0P4gHjuEFO7QiBG/1IzWFz
	 ifJni9UvdN8lLtF3g6yEtvdaaEiSzPK0RQmY3+571kAy1fugbzlgu1qw9qFS+toGbNmqH
	 B5ViqY3+bkKx8SDnmAIXtPK83OBdqu0buOIdKf7qu1NOFLjTS3DJYCaCdBkvX3Hr1FWT7
	 n3KHWMs48NQzR2pQM4if0nwC7Br7ZDIN2/T9NahAKVsxf2RlQrwFwjA5Lv5CQflw4HsYO
	 1Kp5Nh/X7yT+To4SFDg7qw5bmyWLM1aoJqw21kD+qFWvcZhc3ZGB1jm8AU6Y74Atxtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RrtLuZ6BDHVzQktfjatattjqPjngt+5bnyuCCfGGTXc=;
	b=ePSDbC5qh4on0doF+ZkazD0z/Mvgr2rZzGI7VOlLfN3qg1j4EhRECN7UXE0ztj8DrM07
	 OC9gZXkVjOv/hNWGCktNVhglysGVYvhcPTpLMP0/iw/CS9gSz9cDRUUrqWmCMS6alUFkW
	 rCy5mtryZkRUcbyn4Egs1DyyHaBm4d5d4T6SFt3a83TW4Hh1sPH1jODV0n8fEKFX3Ck26
	 yPxKJNG4S3Glz5H37T7RWW1FweL8RLOmz17d0hDqkbI7iS3eW1YBy4/Wzekf67jvvVANc
	 JVW6MKZ+T0kHrJIL4XLoTg47MRl/M6bwmyqUI0aXT7GHP8rLSEjvdmyfJijmhUMdWpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4LPDWuI;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1075606A32C
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 17:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1075606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4LPDWuI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso10089285e9.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529821; x=1798134621; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RrtLuZ6BDHVzQktfjatattjqPjngt+5bnyuCCfGGTXc=;
        b=E4LPDWuIiCJ04udW/pCLDp+t2cr4PNd/BFSy+PZ5yo1E8kTJKx9yOLpLw8xA+ISWjr
         PUmXK4+Earwj4O+RP4UXtz4U8sBcP1RCOc/W0Sw3bp6d83ikAE6Ue5uGapR+2clxv73m
         jZpFwH2VaXbKS+ZbpC2ryuzx9vQdEjmNzx2yfMVea0aNx7sHsuVe17HoA0iNiOLdkRNo
         FcqJ/9iBnbyvF/gczoNhFl8ZfYiCwuDNpizx6EZUkEiek68xxq24tVQfb+9ZPjDqOMUr
         h5fVs4qNt7jSIbfDwkTfJh2ypm6go9AH+zSUPH0z+L/h7Vh4L3mD0v8Mvz56RtgU2NMa
         bh6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529821; x=1798134621;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RrtLuZ6BDHVzQktfjatattjqPjngt+5bnyuCCfGGTXc=;
        b=SeZAXlwygR/lLZIQ4q2kfTPKBY24gL8rB/1Iw4w8ncsdU+0S5aVIoS/prRI7O4hwlm
         yy2FFhyv3J+F2B8M3RJvMJ+rrXzdHxgsKH5jEAu5oTRqmZcJKi/tTZuB9WUmt6FvftWd
         2s6bVX5J9KL/siwbMoq52vIpiBUxrjyNMaHaofjDAWPxwG8paikVaOmxp3G47YwqPrXu
         BxTe0jVs/H4wekAVcN7ThANOXGRObuMJ1ukw+0EpkBcPiM812Z515mD8GBLo9kP2DfhL
         8FA2+sOLyZ1xlt0FxLC+wP1ZMlxx6eCAZwOVeJaqGTP2YuUx+g/56lCjUIPg2X38A2dK
         q9kw==
X-Forwarded-Encrypted: i=1; AL+hErEJ6N8+KfPwk8tmbIWWQsaLR8b3a7YeTb+AWfGj/zStguhTBtJVb/zoh93xp38u9aL8sg5PIongrUPBqrJz@vger.kernel.org
X-Gm-Message-State: AB4q+uG63QaY5X8LXc07yK92b67sdhNTtujjcP+mM2r6iEy/9LibGdkh
	6ACgGanlHAVZNNR3wwktaFV4fPD26mHQEGOM8eft9JgWxn/qLCYKfmkZ
X-Gm-Gg: AZFdTZfXKa/wS+IRifSj3EBvZUZYngJIfqO6t/xA1YaPrvvv3SwuLmWa53RBJSqkbal
	gHTkpUAPYz7gu/OIaUMsmjBJcCuYNuOGspCIFrONBzvwt+kzTrJb6hGF6Zx8+NrVPSK7YbOxKaf
	K8s8gOieXsJ5HKLF9whG9E2cUyvYpXzMt02uEKXHLha0F1eCtE5Ilb9CyqYLarVvHiVxqpzg+BV
	WtAVLc4E+Mq1wQnhtSuUnXELYs/dumVXE2IiGSNCplp+CNVooAR2FjdlevHcv0+h1okwsXU4ZH0
	nUrTM6LoFUDqfDtqjzT/VKo+K/1n5PcfdfkEPK190pPU1SuaNtVjbVYTsetxf6pQwpNe2hkEntH
	/7MnRnKo33WQGkdDGLSM3v+omP4+XS2mXgBjQZOmFDFMIqC52slqXzuq9j80HEkSit3kjDlJM9K
	jW/vilAVmPmR46nlHILkHFMr3YNbXy+a/c1H8oSijjoJ7nS+hYmrdSU5ph41uLrfcq0UV7vgXdQ
	gIT/3zwq5wFY1yZFcCme1CgsVqPJOAZq2hShbuwXlTgVG5WcgI/6KhJxiKtD+PBdVIv3xOLQ8Cj
	qPpwQhyQbohmPJSQEqACgYfO8eaDfhXqM5arqgsmf3ZO3VAR5NnPK92vJ5nIZtALrELHqKwjOEC
	OApDkIsjQpVYq96BZ0ITVmjQMmRG1x13OAwqJ+EkSwGdeWUg71H5vxmc=
X-Received: by 2002:a05:600c:4410:b0:4bb:7f4a:63eb with SMTP id 5b1f17b1804b1-4bd99002897mr62655385e9.9.1797529820925;
        Thu, 17 Dec 2026 09:50:20 -0800 (PST)
Received: from f (cst-prg-93-56.cust.vodafone.cz. [46.135.93.56])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm9188024f8f.25.2026.12.17.09.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:50:20 -0800 (PST)
Date: Thu, 17 Dec 2026 18:50:11 +0100
From: Mateusz Guzik <mjguzik@gmail.com>
To: Jan Kara <jack@suse.cz>
Cc: Matteo Croce <technoboy85@gmail.com>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, Jens Axboe <axboe@kernel.dk>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
Message-ID: <cqaoez6rlwqbt6emfcywzsclmpqker4a2l65b3c4ebpiklyov4@ibzosp5vg5ds>
References: <20261216165236.49641-1-technoboy85@gmail.com>
 <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>

On Thu, Dec 17, 2026 at 05:49:53PM +0100, Jan Kara wrote:
> On Wed 16-12-26 17:52:36, Matteo Croce wrote:
> > rw_verify_area() fails with -EINVAL any read or write where
> > pos + count would exceed LLONG_MAX, even when pos itself is valid.
> > Such a request should not fail: a read should return the bytes that
> > are there up to the maximum offset, or 0 at end of file, and a write
> > should write what fits and return a short count.
> > 
> > This breaks ordinary programs that read a file up to an end at or near
> > LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
> > the last block, where it should get a short read, and cat fails where
> > it should get end of file:
> > 
> >   $ truncate -s $((2**63 - 1)) hugefile
> >   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
> >   dd: error reading 'hugefile': Invalid argument
> >   1+0 records in
> >   1+0 records out
> >   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
> > 
> >   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
> >   cat: -: Invalid argument
> 
> Err, guys, is there a *real* usecase for this? It's hard to imagine some
> application just for fun accesses a file close to 2^64 boundary, has larger
> length and expects things to work... I understand that theoretically things
> should be working like what you write but IMHO it complicates the code for
> no practical benefit and only opens avenue for bugs where the shortening
> will surprise some other code in the kernel.
> 
> 								Honza

I think maintaing a list of things which are technically bugs but are
not considered an actual problem would be prudent, but I'm not sure if
anywhere in the repo specifically is the right place.
 
Perhaps somewhere under Documentation?

One another thing which immediately comes to mind is the fact that stat
et al can return an inconsistent result vs parallel chmod/chown etc.
