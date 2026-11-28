Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795894837;
	b=u8J+bqOkF5vLd6Kve1JMyVrjqyDc8brWKLR2XSlO58tW6U0mUOOuW0EsbYltkgmgmFwY
	 myuXEPrV/j3kotvRRVTyAogmAt5oiD+V0sdPfd5ExDsxNGEfXpYnkY28tLY//L0LQzlG9
	 bJOjDFqu7CZC6Xalt/WAq/DJoGCot3ePtezWtoOO3OOltwhcUnsrUM30awZKQKs5kResE
	 1CZoTjyqxUfgmD1zk2RLPVkHaa1ZcAbuQzd3mBSvARrbjKORw2izNw5UV/zbI01doRdWI
	 Axthoopd0x1r+rwTP6grdwP4xwkFFjer81tO8MFyUnbngO5RrGkZBMHqpgzvT18vClw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795894837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
	b=ulFnkBT/6h0PXRkVtaNbAw4Wi68z2ABiskHy5DggTP/Bccx6qa5vPCALWjistjOPHPgq
	 0TCTKLSA7pm8GerF1R5H+nI6sXH42VzzbG5T4Xuh3rddQo+1MRt85VTmlhag4C7L2KL3z
	 QDvXCsl74Nln77yaY9dbXpsMeR+aLqltA1AnW+LhrbB7bMq8g2WV2EZE3OtqH8baBmsPZ
	 yYnS7Co7CKxtBC5Z3fv99vVpImpqQl+dwJJUBFWb8wVz6x1EOgzzgzew+ameXMsy1vb/T
	 MGN8pzsnID3wrwtk0Qp14Mrg4g96N1RNA6OUa0FEPHiI4RwM1gJ9TcsDzyr+r4+Hoeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.cmu.edu;
	spf=pass smtp.mailfrom=andrew.cmu.edu;
	dkim=pass header.d=cs.cmu.edu header.i=@cs.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=KlZJx0UR;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EA6606A321
	for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 19:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EA6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.cmu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrew.cmu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cs.cmu.edu header.i=@cs.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=KlZJx0UR
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d2f5f1e26so99530581cf.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 11:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.cmu.edu; s=google-2021; t=1795894834; x=1796499634; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
        b=KlZJx0UR7UGzsSH/+ATOcP/6I5FS+rIrMLoDva3ynKfPnJUvEOJFyJ1/UdISA12tTu
         8dVNpprMqPoGRT39tjfsgzQ7yWL6swgQ4NsF6YRNEi/lSo6coPxetRZhysasbZFFeu+V
         UntrAr7rG4hB+amvLjV987Ek3RveDGQTW5ZC0WQNL5tsm4VYQ4ZKInqJijyXDD4ml7Z/
         kDnBGsB6lHV0ijt7uXOBuMVJSX+bqAXa11tGGQdXjzDTr09nfZ5URPwSWez4rYgxtA02
         Clh1eLIAYIaAzujwbL+gj9oIcEbRDPrTtEnzb88cVbmL4erbM+wOafmxdtmBY4n4BSRK
         gMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795894834; x=1796499634;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
        b=j5bD3ouOGCsPq+amLg5D69hstBE88JsMLxv7/wMDIL7O9gMUi7XadYFRGF2zfZVdGx
         eRTKWn3GM3byn0iPC752PV3DTpcBARl++MbJmJWIRuqMrhqu9av/8UiYQGMGOwE3r/OO
         xMN/RzIXWcdl7KCqYX/0nQ4Tda2OD9o4cfZmiaBYBqB1ILgl96Qr/GfpE8a+ujRKVTdK
         qBsd7whdM9kT4Rx8+EbBGd4rah0rdM4tlgYwMCEnD4hK5+Skl9WAn5qqZsUFr8ICzDwz
         KYiFLNGGoi+NfwJY7flQtxZ/ZWU6//y6T6luoz3DQzEpMBGd449Dggcp1I3ILH66edyT
         Hw2w==
X-Forwarded-Encrypted: i=1; AL+hErGTf/9veRdMUcJJWM562bbHQMMXCHW/eCqZf262LfR+cciF+FKl8mmoEjZkqV51Xdzj8fZbyXsvrcEhpDMK@vger.kernel.org
X-Gm-Message-State: APuU4Z+ytw0uda4zFF1+7Dt5B/YNDcaSFYmINqLTefHY95K3xRNhK4vb
	6AuhaINpJ+/E6OL1k/13qOpq+NSEQDej5z37cntJt6G1+CuKgcJB7nrWWKvFfTZfeQ==
X-Gm-Gg: AZFdTZe8hcDcUcbxvCrVnSbR5jkbjZYzb5MVnnP/wbo0HxhKlYbpDnEdeWwPmOudWyb
	nOIHGNRpVfDqVQBQhrt/jALQ5ILp71TW+hAZlig/3lsleGGiW84sKuiTChnTXzHADWu1bq9KDec
	oO0Rq2hdBU4pv4GlpX8UVehfMFb7SWIUqh6XW2hr84ho9Mp/Emi8C8TqpcGEjoN1UySW2/MIHOr
	Ahb1gSo2oSl5J+gZ3gqe8Fc/rPN5IzfycDj5/2A3qUpU+VWrcTdIvzNyD2BoyRqmGXWUInR1C1W
	W9O6U2oHv6Duy7Cw44G3TQ020QoCHMLIGy9XEX+u4bhS5/N/WiYo2a8R32+dsHf6GS5/WqYiTk+
	onaj4mf44i8Bgdif7tvyoae7kL2J6uvYkLS595G43WSlt2k7gchOqFuSH818rkbBSj7pnQSzEI2
	eLl+LSZYuc3fy6ULhaMHL0RjlaL7corPTyEiZpbQB3l1MfsZhwpozAp4/rDP+3OgxQQLAYrJjTu
	84NmSHP2lCqAMDiP8cze3wiD5YY3OG1pDdM+dqErMltbwUVwtCkS/pR9+fCLGxlGShzf5b7CE0C
	FYJCUJ0XCg7Ii7RxMjbnvmNZguhPWi6GcHpsN7r8HPdEuEdFoDo7uvKDm/9yFtTjedl8OFc=
X-Received: by 2002:a05:622a:1b94:b0:55c:4382:7c4e with SMTP id d75a77b69052e-55d76a2685emr533288931cf.16.1795894834381;
        Sat, 28 Nov 2026 11:40:34 -0800 (PST)
Received: from cs.cmu.edu (tempest.elijah.cs.cmu.edu. [128.2.210.10])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm239456721cf.26.2026.11.28.11.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 11:40:33 -0800 (PST)
Date: Sat, 28 Nov 2026 14:40:20 -0500
From: Jan Harkes <jaharkes@cs.cmu.edu>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rheinsberg <david@readahead.eu>,
	Hugh Dickins <hughd@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>,
	Alex Shi <alexs@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Rientjes <rientjes@google.com>,
	Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
	Arnd Bergmann <arnd@arndb.de>,
	Stephen Rothwell <sfr@canb.auug.org.au>,
	Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org,
	Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] coda: never point a file's f_mapping at a
 container's mapping
Message-ID: <20261128194020.lc5sblsbe6pvv5mm@cs.cmu.edu>
Mail-Followup-To: Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rheinsberg <david@readahead.eu>,
	Hugh Dickins <hughd@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>,
	Alex Shi <alexs@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Rientjes <rientjes@google.com>,
	Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
	Arnd Bergmann <arnd@arndb.de>,
	Stephen Rothwell <sfr@canb.auug.org.au>,
	Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org,
	Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
 <20261127124428.f1f66c6244d3e5c2811f56de@linux-foundation.org>
 <20261128010821.irhzl7qcqahz6onx@cs.cmu.edu>
 <20261127222308.a372076fef9e470ea264cbb5@linux-foundation.org>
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
In-Reply-To: <20261127222308.a372076fef9e470ea264cbb5@linux-foundation.org>

On Fri, Nov 27, 2026 at 10:23:08PM -0800, Andrew Morton wrote:
> On Fri, 27 Nov 2026 20:10:13 -0500 Jan Harkes <jaharkes@cs.cmu.edu> wrote:
> > > Yeah, I hit this while getting
> > > tools/testing/selftests/mm/memory-failure.c to work on all Linux
> > > filesystems.
> > 
> > Did you test this without the actual Coda userspace? What was the
> > cache consistency model your userspace was using?
> 
> Couldn't figure out how to get Venus working (I wouldn't know what a
> coda is if it bit me on the foot!) so a mockup thing over tmpfs was
> used in place.
> 
> <tries harder>
> 
> OK, reran with real Venus and a writable file on the server.  The below
> repro makes a writable shared mapping, then opens and maps it again
> while the first mapping is live.  All 300 first mappings succeeded and
> 299 of the 300 second mappings failed with EPERM.  This uses one Coda
> file and doesn't depend on Venus changing containers between opens.
> 
> That one-line-removal fixes this up.

Thank you so much for running that test. Rereading what I wrote, I'm
sorry for my tone and truly appreciate the effort you put in reproducing
the bug.

Now I am really confused as to what the use of file->f_mapping actually
is. I thought I understood how this mmap stuff worked, but clearly I do not.

> I also hit a lockdep splat along the way.  That's also appended along
> with a slop-coded "fix" which I haven't even looked at, sorry.  But it
> did make the splat go away.

Sweet, it may be slop coded but it looks good. It fixes both the lockdep
my moving the upcall copy_to_user outside of the locked region, but it
also corrects an obvious bug in the error handling when copy_to_user fails.

Thank you,

Jan
