Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322861;
	b=H8nMvXKMlPmwunKG97P3MkmrAOWtQ6hxYy4cSvaa3ImQ0D5tZHctgtZMcMG1Xz5OzH2o
	 M7k7kxyKRsHWxW2w8+c8P61xqQ7Zh7IfM4Tv8Uz4pYDxvQF1vmf7vGZ419Ybzth8LfwV7
	 0kiJzylQ1MaAeI+g5Jci2o0H/M5trXlqZ2OIBNFmUV8DBOqvRKPmM372ii/5JmxI9irKC
	 xMrTSHBTo+ftQEK0LstARMPlhTZVxa15IYnrNjDvG7oJ1DbEH6Pi+AYh7jBOVHUnSB/6q
	 ahRewPJEbfWduetDYXG+9g5Y9J2YKrYLDRUqTtpUvDhQfdJg7L8hsK9b+/AOPGuz1Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
	b=vtW+e9sr+RKQPPVwK5xHGajI8OIOhi/RG2QOqEbP8KDvlRSBFBRjj/MftX1F+lgANkRF
	 ozjjHknNGLO8bYV8mkmSyU2Br2+fmBqTDYIO0CH1TY9dHVMzmlgl2A0PwnUZtCeseLekQ
	 lL+dFZgPfZ2tUah9RuKt+ThbNafv4nOvKfoVHhfaNw1/uHdNYy/Fw46HslBBKlXCY/SJS
	 MSKcnNqY1y80PuDhuucTDQVsR4A2+XyaSlO5YFXE6kIoDNMaBpqRmOPC5WPqdiy0dS0QA
	 hXHQRsHWHUspt5WNt1GDBDbwVnOHPMuRUOwa2/pC7EsIC3qLdhE2G0tocaZXa1sl9lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rjk337EW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.132
Received: from mail-oo2-f4.google.com (mail-oo2-f4.google.com [74.125.231.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16215606A33A
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 08:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16215606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rjk337EW
Received: by mail-oo2-f4.google.com with SMTP id 006d021491bc7-70399d7f076so203726eaf.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 00:21:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322859; cv=none;
        d=google.com; s=arc-20260327;
        b=hX+ZKNX3tq2VtV8zOLCBq0u7rS13UPEG2ekQPMJrESLeBBElbK3/oglb084H6MQHS3
         FfT/tf5FE9rtJ9MNlP5xS/bIwdNn36fHYvzTW47oqxjgLet2I/7vBvxEHlerNYeKz/hL
         BkTI9iNQ3xBY5SnY0+BI/9bB/8+eRbCwo+/AXprfHyFI9/NE9EUqpJ42uixJcQkYDQpp
         JtxYUNwX7joxX2LDzmcuJZaJIZFyz7AR/BrkKwKRRr35y9iqGEewc4kNZk/IQetucLUd
         0JRRa4oT5pUKFzOTUhgPA9vMrCyb6IWCiw4tkxKGo8Pw6vOrfG7oFy5FSSh7i8M9A3Di
         Ty9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
        fh=lNwUx2KrUOwp7RDgdCMO+K391W9Ib7FfbxuOEwcMoTo=;
        b=d/p8t9VQl1PhQsklGcqJ3jKKCPv3rK/0VfF4iXNhgac7jX4ypUhYTNIFy1ykrxbE4d
         xUysO5yjNOlr93yCV+sW6LbX8N8F5M7xQCAGC9A3LjiC8HcHKgdQY9D0ReWBt8yJtJgF
         q3lQDnp39bfVQd8w06x5KUsVix8LjN+K6ya48koshNfrnAtJYWBch/aXQfx9Fnr9texb
         66S+wXL9ZBRJcTU9VaQ15DuBqqnfmQ2/PLCLweNhibZi9HXbqjOjOXl48Hk69XwpZAAr
         IOuZLuagK2a+JMN7a1qRWX5fGyVVlYhSJX4KFd5XgP85Gy+vzUUQ1wHTVKXGgM9yBA9g
         KJEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322859; x=1797927659; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
        b=Rjk337EW2gtR8UMgHKJTYWEwFaDmwrphpZsoKwTpVixelQY0Vmhah6rbNn54HiEvTj
         DPlOJU1LtO/bu56ay8l4+HhrtoNsosOFFTRYOg6wfZbnls7jIL4Lv9hU9Qt2c/K9vZlv
         MatXknHne4e+vLhUNZa/wDoW+L4yYW5fNboSKM3cR6zH4dBzoamerzvjb9b3q1Tuga8C
         2ZsCBdbKJSfdX2Ad6t3yDQsF7QyIZXyBfxWtRA6qKz3LNPonontZbsUGqVFZeiJhEzcL
         YazO3S0V0G1ClrssIk+pNOLfJ5inVtSsnfgxRnHpHW1uL6FRLJ/eNF0WlI8W8fPT/UiR
         VWbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322859; x=1797927659;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JzEMMrITfKg3gHHa+GxbIFonynLi58NSlER3ufSVOpY=;
        b=JpAGQnaGEOWl79MOU14JKm+xzYZ0uwKccq7DjxcnCOoJtmAtkgDiSlWplDyw6Hb499
         lwlY+UJLfgDNDIjHL/uUuxgDczaQ25btJmmB3katonT6iVK2SH5pwsqXZd/1EOf9MQ4e
         TsMtcBAlavPs9HyLEPhkK/F6+X2OvJnlPB9ab+qP+/xUnAeQ3wJIB6S7q4AXAxQS63Le
         slC56RYBk0uVpE/P1Z9SMuFvCIwkxIeB7ld83VKqOTLBtKE1Y/EIs5G2xO6sxSXWzpBN
         tbgs9ItPCw/LwjWPVr0KWpAQYvSqjsynJG0Gr27XYyyVmIVnua+K9obVQ3YPOY7lVnId
         Tn3A==
X-Forwarded-Encrypted: i=1; AL+hErH+Nh2zJCyjyGo1dkLiK3iwHmu/66XCppJmMbdOQdbxkFRltmseD/DoSq35c89CGdXPhqROeiGwXY5duCli@vger.kernel.org
X-Gm-Message-State: APuU4Z9oti0aSWyayIipUhIOvxgrwG2xWuJtjFS32CZoMQeB1XXs6XxH
	rs0SvZTbzQTam1g0Bxj8r59RmYhFw3dZWs0g2ej3rKP89eWfV4Z5B97toVV3OxT4h5K9RQgF5XZ
	XI/Zdr9asYFZMAwYYylqWnPKzk18pxCSZoHWqwhkBNg==
X-Gm-Gg: AZFdTZeSiZzM3Yt1Hp6E1xrrmCI8o+zSB0ZhgDf6YEUIX4WiMvECfL2saEMVPrR6IOr
	SvHmh66V3Q7aPPIKP/sprEDa2UuGQuYaRWFBPiF0veVjfqsPxgnWddHfRMFfmnm7tFRF2YpgoUR
	biTEhyiLw/C1jJWv7KFtk7vB/zjAGA/gXLHeySh7gkZPuzOJLXDZUhnXoA2jkeSTJB3lc+BpuAN
	a0sea1sUC7x+7zcnOpSm3E69mcpII1rU1DE6soH351tNlql4xWA3gBChjROMPjfsIwP7L1lhpv0
	j6F4cBzm6Nx/Id76FLoMYioQmjqvt8nSAEreXkjYf+YVo6yypvUPHfZrV0JAcg2S9QfJa1/1nU/
	IebmCTnJPIhGy8PeSdXJE/OkzDjI/JWioqB2Ly7nfu/cmf5jVSUr9M44S5/sE+2lQCNMgJ5tB3G
	UIGfMLIAvl+qZkdrHgQ1r42xvH/7Abj6crMd30lnNHststf3pbbLMO5RTMchrZhGasWFi4vSQuX
	6nBZvmcA8ao0GK8DVNgTyc=
X-Received: by 2002:a05:6820:2915:b0:71a:f794:49cd with SMTP id
 006d021491bc7-71c623d86aamr7748052eaf.65.1797322859397; Tue, 15 Dec 2026
 00:20:59 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210234108.29596-1-dennylin0707@gmail.com>
 <20261210234108.29596-2-dennylin0707@gmail.com> <c24c7682ce79bb8e60810c78e4234304a51720a9.camel@kernel.org>
In-Reply-To: <c24c7682ce79bb8e60810c78e4234304a51720a9.camel@kernel.org>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Tue, 15 Dec 2026 00:20:48 -0800
X-Gm-Features: Aa3M54pAmhdY6DH01EBQ7qUP4JDnxXWps_cpAH-z6yBC_VyRJAYxiRoz_K9vj5U
Message-ID: <CAGEkeHdgbtk=9MnHTBEJgDH9cDyJtzPsy0RQoLJ8DPyrFLWdZg@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] filelock: don't hand out a delegation that was
 just recalled
To: Jeff Layton <jlayton@kernel.org>
Cc: cel@kernel.org, alex.aring@gmail.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, jack@suse.cz, mjguzik@gmail.com, dai.ngo@oracle.com, 
	zhaogongyi@bytedance.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 4:54 AM Jeff Layton <jlayton@kernel.org> wrote:
> The more I think about this, the more I think we need to unify the
> bloom filters. Would you be amenable to lifting the bloom filter code
> out of nfsd and into the filelock code?

Yes, v5 does that:
https://lore.kernel.org/all/20261215081231.96219-1-dennylin0707@gmail.com/

Thanks,
Hungyu
