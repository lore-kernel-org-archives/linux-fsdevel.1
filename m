Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805608;
	b=tn5LXIxFuXTkIXVoRrIHPzWDuJSYZwymXfR30bJD/yyT3iizwqDOFHhdNs/dvd2AyL5V
	 1t5wP96Qc79+mCF0tmX7nN2EOPVyWwig5J9/PhxF63NrlsUpTyCO45vaKSAiGTXq5OHK1
	 QQ/XN+3XETwziGDQ7+QMViD96sLehzUMrLEnGP7YPKGPOYo3zyd1YmJa/Q5bw3UIVhmZw
	 JaZrwHaURKdxoBZB/fzjiMpsz7y/WClrn0KHGNLV5HWUrd7XeaPeaVBMR3c/bl5tJQltO
	 smvlI2VEdU5dtybySyn7BhJopIW7bet6jMNsrWTqT/w8daDTBBzBJc4itlnvhh2bg9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID;
	bh=6bhUMg77/hjQcmUrEh9zfdHXNRVsXnCcaaNtb3UL+3Y=;
	b=NrKF1Xzm2pY43mUgjbPJeYstHTyZrEUkB7w1ZHFAyj5edHIiDzE1PeiJTg/PVLMmsB4Q
	 nL4jjuuOC82kDcg2RjI3miPNK1XRMLfLkC3RWxGDn0YmmFr3GVpephQPI6rS1veSoK0W2
	 aP3/ZCHRkrDf8bw448//pqFmFAwvOc+hd/2Sm70oBN2kfLVKTBn6wuOlEqOuUfix9kQMJ
	 URmR1fuTkj3UepSHXkQzpzlQdujk2rrd6gLG0peKV2e0wrtYv05KZzVmbeAltc4fZK2A+
	 axZDcAU3zz7Q6lQ8wXZLrmpAR0GkK6imyJQEDl9NFKQ/5IkXWQKA92ih/cleXnkOeVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3OjLFrH;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED15606A31F
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 12:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3OjLFrH
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so3744746a12.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 04:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798805607; x=1799410407; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6bhUMg77/hjQcmUrEh9zfdHXNRVsXnCcaaNtb3UL+3Y=;
        b=e3OjLFrHALRPQ/vhod9a2GFzHFrrqXfrWaGSXuhaI9BxM01DliNo2WpMt70O+iZTZ/
         YNoW7VbV+8KU0z4MotPGKs9NFunwx9HwcVGYfFQS5Rli53tYqkGwvL0PpaTLb3bHokLt
         DvdmGfeUS96i/qR2T2iK7wNaqq35c01XPzKg+AjhMEgtRneMfeFuWYTY/FRgR8/xt44I
         AsIxYqv+yZxo65rTtKXsjgYGvij4w9RQ6xFVTwzir38MQIDDqxH+usPiUkXDWso3E1FX
         86jI1fQYorQIRZsks+dnAot7QpYEyQxJRGO080uiv1IFNm6MiDb02ZX4ElVkTLOqM8NU
         QYSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798805607; x=1799410407;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6bhUMg77/hjQcmUrEh9zfdHXNRVsXnCcaaNtb3UL+3Y=;
        b=JSJ+RG3r0MflZo3N4hrgyNYIfsLjUpLtHwO9pAtQVPorSc1PEoxZ1T8akzMNB5fc0F
         w+CIkpgwOEjYS2EnKJWBYoEtZKqTClAyaCX3UqA8lHYqdOy4NDG/MhC/cyPLBMHEYsY9
         JafBKNC5HxJGDkVugfywK+h2BR9GXIpZgFAdU4EejsOQeBoJtU36Qp6RomCgwVxDHVM/
         5VcoIDH3YQVCxclWf7X6tbkjGFcOxgxBQFKsykTRLnzLtsT2H/BvVm3EszikBERrXRrv
         opouOiy2c/MydqConpvbZxVjinHGj/CbTIJUB2rgjNRUqBUTBnaDxeYksQyXbx/o2it1
         4HQQ==
X-Forwarded-Encrypted: i=1; AL+hErH9M5JpZg/N0Z00QX3hkpUfYauOrJEHlvq9qR6/iY5Dl3HtCm78acBAdj1+vEbSwR4A1sfWEo9kpBuv96LT@vger.kernel.org
X-Gm-Message-State: AB4q+uErHmGpViURxT16wnU1M7jvyK9JgkrpRwroqcwOJmz6iV3ba/qe
	Ky6iUNcBm16Ti+nWy8/+765ChedPJKq5SH+lm8x1UDU2bCJdIKTHKleg
X-Gm-Gg: AZFdTZfS3NDRDxgGEWWbLUsXgcM3S6MLgAL76kHup0NoeDMglPPwHjFlwfCekw8Req6
	V7mXUmEKNEXYnbPwW5LbuQ9CMd3uvB5Yi18JXmILMcJmULf0bNTgDXdngCzaezJbxYzu/Fp+aqc
	9wsStMY+w0UoYBaqyvFl6Y/PVZmZ9cyuQGn8R651V31QeCbPqBpyL42DfWIsHONDjWz0WXpmDTC
	JltOjCHrBijjEWqabNN5eT8gamMWjCLPCkfWoVeWCs54bHh1QpA6CWPNdiiB3hVzPrYeo7bVa9e
	d7buIPMATuP80AskwD/4V1bJXdsnjjFmF+Wx6Uct95e4F6z5CZG2NeUlunmOO+Jf/5x6S7QBtcZ
	B+Oq178rCzf8ArgM/V/WN2Ms47s8tsHWrXRN8UF5Xl0HFoDXUOXvNeGDz+zmRbuo4meG2IEAJNo
	OVU5+h2X+o+zhxrUpLQeBXCz7qHK0wG/hrhSwasEON94I6EmuXAkly9XYUlQTTBfwVq6W8CxTex
	f9u9vDlmdv2nG+43+4WWezYooVGze/s2JBhCdd02/2/XOL4YAjTzXl7CFsbgMrpbQH867CilMH8
	MQKK5zfWoveZWGyKCZhFAjZc7FtaA1esGzkl59zN8N9pwkmlBuV7
X-Received: by 2002:a05:6a21:8286:b0:425:6231:4bab with SMTP id adf61e73a8af0-430daed86bemr29730179637.7.1798805607071;
        Fri, 01 Jan 2027 04:13:27 -0800 (PST)
Received: from [172.25.0.2] ([112.10.199.210])
        by smtp.googlemail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm10892143a12.28.2027.01.01.04.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:13:26 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: Chi Zhiling <chizhiling@163.com>
Cc: linkinjeon@kernel.org, sj1557.seo@samsung.com, yuezhang.mo@sony.com,
 exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, hch@lst.de,
 preichl@redhat.com
Subject: Re: [PATCH] exfat: support FIEMAP for regular files
In-Reply-To: <c352b51c-6572-4157-8f71-72c8137728b1@163.com>
References: <20261231010318.257832-1-xqjun0315@gmail.com>
 <ba81c951-8da6-4fa7-b1af-1b096fabe7a1@163.com>
 <c352b51c-6572-4157-8f71-72c8137728b1@163.com>
Date: Fri, 01 Jan 2027 12:13:20 +0000
Message-ID: <179880560033.951534.6783026256117838143@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

Hi Chi,

> When the VDL is not block-aligned, we could simply return byte-granular
> mappings and set the FIEMAP_EXTENT_NOT_ALIGNED flag.

Thanks for the suggestion. I tried this and confirmed that v1 loses
the boundary. With a 4 KiB block size and a valid data length of 4097
bytes in an 8 MiB preallocated file, v1 reported the first 8192 bytes
as written.

The prototype now returns [0, 4097) as mapped and [4097, 8388608) as
unwritten. Both extents have FIEMAP_EXTENT_NOT_ALIGNED. In this
contiguous file the second physical offset is exactly 4097 bytes past
the first. I also checked a fragmented file and queries starting on
either side of the split, including resuming at the VDL with room for
only one extent.

I think FIEMAP is still useful here: SEEK_HOLE tells us where valid
data ends, but not where the preallocated tail is on disk or whether
it is fragmented. FIEMAP can report both without treating the tail as
a hole.

To keep using iomap_fiemap(), I split the mapping at the VDL in exFAT
and set NOT_ALIGNED in iomap_to_fiemap() when any of the exported
offsets or the length is not block aligned. This would also flag such
mappings from other iomap users. Does that division of work make sense
to you, or would you prefer an explicit filesystem opt-in?

Thanks,
Qijun
