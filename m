Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722251;
	b=fChO7R5kNcTpqszWARmPk67IkUKB8wb+g9R76Rf4knfmNMXKIV1gJc5yKsUUpoZJ+6Gv
	 hkIP68DEBdwUVAKMhkzgQDR9PWcgqXUMGFqLHprhP3ftmOd+ZFiDOi5vOJuzFvM/Qlsed
	 PCc9zUeOZRviO0FvMCMTEZkaswqF9Rh1tF/5JgCNeMiLlkoL4E1uPWDvcqnAU90TkHh8f
	 lBhf3XnEjykChs/Rl61ZG6y/hlzHEjZaKA20R1Mr2HFGAfjP6Jpes2f1ikEuih+x90yfc
	 JvUcjZP0Gs2joz4qQspmWPjuEtTM/u17MSLXIVbb0pJ9sgf76gLeEyvzMclzUjxX15g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
	b=EyuAXE8T8+glZT85uVlrlJeaD3Ex3Ez7jWu4X5APoyVmh4MP1tsDYBD7ygZJFVnmd2j1
	 8fTDnAZ9NwEqdpGXSw9uKFnNNFa4wTbwmk6bYktFPyWFMZQuiBpjG+30FTESoq1wgnK4L
	 sb05vftC+E3IneuPN+zePmyqURs3BGlpf2gDAx75LbPDPqBz3YJGyG+KI3ZnXcCP8J6cZ
	 O00jhGPFDvU9KF9a9AFITTlZSww6+1hBHeoCyV/wmCW9LJy10jb0Gnck9Ki4rY0vS67ET
	 sD4W+V7r5FIXqZ3PAKWqA+5ibUwtA/Q8iS+kEuuKCTGDW+ZCLNC5qWMLSQRRb4yzQwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkCdK4CZ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9F5606A689
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 23:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9F5606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkCdK4CZ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso2501884f8f.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 15:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797722247; x=1798327047; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
        b=bkCdK4CZ2C48TbHgXd90Df9f+Qgof6138MKKFbYFGxeWPXBODkyTjFI/vj5135B5K7
         plEo+VheOwAwNlU2Pkivm60cJGs96AFZM8lKKW2Mx/nBxVjg4cAW0hEPKuTvfopk6Obi
         0sNm0P+ywbmS1RprZ2AiHG8uh2ZUgNQ2b2F84=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797722247; x=1798327047;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
        b=L68Rn04z9k9fbBlnrhkTHIC2lz91v1suwVz2kjcGQMdUeaigWq4/dHc4IRyWG4wuL8
         xUZbvBOLFH6omHA9Bx6aD3/PPcNlmuIGfqP83lo8bzxh2GAyV+dtkelVYQr+3zXzlpUX
         Mec4Af0bCzRpZFxnh5ADM5kAJDJpDO99aNJdCQO6KHnQRtLygAHGsIeIUBr54l+T77vj
         wZZ9zwSnwd1a+8W9wMmdLOFe9ckAAcMubUIo/vIIRRx+VV+iVtmPpJAf6y58qSVmX5V5
         JHjNa+tyL2BGyRNwxY2/Yl4GpsZ3cR/2FoYpGcH0Z81uUdMb0RidWLFkoXlMAdSd1gCA
         HxJQ==
X-Forwarded-Encrypted: i=1; AL+hErFwamzR6C62G5EGBuG9pAJ2SxV2BujnsobPFa5z72eDgcPvfGJdCLxQhIpKbEaN9aiAypJUxBoTal3LNEfy@vger.kernel.org
X-Gm-Message-State: AB4q+uEJEckG0cT/8R7p6dw35wruBfpjj5diMBriGhJy7MdY5qeeMSm7
	pRdzSmdfuH9Et9x/9/VuBg/qc1lGacBHrmP3SHeNNRajKyzO77YAJs7RTehA0ZNnohbH3NLC107
	dVYGeHTao2A==
X-Gm-Gg: AZFdTZePoLCpMl6sX+Y8IX45roszfLHMPhb+mej7XJaey6zBWoCuoVbLWCwju/KNOuY
	pPyltBpjDHdG0UdVpna93CMW4h4PdGs28cUcu541F6OUX/Y64yZhTZ5tPvpPX6XASVAzGzHW80u
	bVA0rZ5uhXy9Mi6VX/JsYfGaGmndnniSNFsygroj8kkIJ4Pti0AGPxmxlva1uI8ZxURC9gUy64C
	rHW0YTipJmvayNhuSl96lHIeo1mFO3dgNNA+/ojtdOJZ/vLB/fUN+pNDnREUMRRAxfCvXkgAy6K
	05bnjJ5nYpZG0p/JQBwyS2U7VjGoMqBrbXGTQLfuYZn21BXlALveq+nb141hdg+M6hXOJA5SjKS
	zvsSwck71XRpAHkRoxu/w7KTfIRUWDHkC71M+VxT9IlDuASNE5Ady1vMMmGMKqw4kwkHCjMFRCe
	TmHh8o52D30GiC9vP8cjCCxbmsLJjhdEWjzm3WQ4KkVcwM28IS2uxJ6ofsidsBVbrhz1KVDzdbx
	HjqXbCkk3TYijnC13o2l4lerrTB+idj4pbPLBfw6mxrOeLJ+ChnDI9OKyz4K4N/4w9u0WMBscJN
	WKiz1B7qAEbP3vhGejmJ6OO70zBgWv3utr9bw02/Jren8rn5fVG1UhAIalPS/zJKBUcHMK5wlNr
	NHPD2KjPCLrM2nCMI8wGc+Hf9lsDYo5UeOtjSM8+zvVKtLArDVNTNj/SKWv4IsLDA0Ko+dHes+O
	oPAo9/xsWd8Eb+gr7P5NBLcP7C/JJF1J0pEdYn5lRY0Hf02qncMCJuvg6jEYqKDmZZfSRV/qEzX
	pVOH/JbQyR+7jI41/afpn0/afbr2HbH6kNE
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr46763225e9.26.1797722246515;
        Sat, 19 Dec 2026 15:17:26 -0800 (PST)
Received: from localhost (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm4631665f8f.21.2026.12.19.15.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:17:25 -0800 (PST)
Date: Sat, 19 Dec 2026 23:17:21 +0000
From: Chris Down <chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Paul Moore <paul@paul-moore.com>,
 audit@vger.kernel.org, Kees Cook <kees@kernel.org>,
 Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH] mm: unify get_cmdline() and /proc/pid/cmdline
In-Reply-To: <CALKnwvE_aZmP0jv60aLU1nU55CWOpM82Z5rftnre3vyV3ro6LQ@mail.gmail.com>
References: <CALKnwvE_aZmP0jv60aLU1nU55CWOpM82Z5rftnre3vyV3ro6LQ@mail.gmail.com>
Message-ID: <aycQgWsj1dBVaqoo@chrisdown.name>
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
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Please ignore this one. I've just moved to gmi [0] as my send agent in Mutt
and it seems that it for whatever reason ends up inserting random line
breaks into the patch for no reason whatsoever... great!

I'm going back to SMTP for now and will resend.

Sorry for the noise.

[0]: https://github.com/gauteh/lieer
