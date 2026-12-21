Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880771;
	b=UZADk8S2rhwIs+J3LKnox5893ZNyAYit9oCiCfrblijJzjgSV6x33hlRnwvVT1QEg0Yb
	 ITHAshjWMdlnxLsZchjDCovjPvrEOjz5glkTFlyhN//yLK/Y0nQjkp10k5Nqjte4F2qwS
	 JV2pQMQPHfXPIq6c0MbtlSa5UiexQb7oRTWKfI5v/e1LUKWlTcR7kx4bNTx0CMFDpks4k
	 YaXk4D32Q1Zum/T5D/Pl+e9OnaXr7FJ6z9DIb5ItTZObF//vyzhoVRxG4fd6xLc1wKCr2
	 fSsXP0pRfAub5T9vPzXLJgJMEb5gkFjqaAZXCX2m5s0WTPILZvbPgc9q+ueTKWPwySg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880771;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
	b=BmjHxE0w3cbUM0uN5szuAYud+3/5wtTymkrTL48ffBCKgE5b2dPylYmluIdQF397BLoT
	 sE8byAOaLmYv80qomiR7a9ART9GXEafU5/jxztBHTv/9qv/QgcXsGZ6lPrA404A7ql7yp
	 a9PB81i/iGpZdnQy7F6DtXavpAO5yCH28DUcdSlT+4k7VHHIq7bfSHP9meeL1m8hUwojq
	 CWZ1reKyvjo0BU0N09Quu+1tRGgX9jwA0NRPP5CcYSsDP531UppAjeNyBF1wmpy2GLjNI
	 1PoM2kbBUO7yxcSBvHc6cLfxo5o5DZxsO/aQbatJHAehfbeZz7v9wHzW8PeKIQa4PTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f333r1jT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WL5zOKUV;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C51606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 19:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f333r1jT;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WL5zOKUV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797880770;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
	b=f333r1jTLaZR3nspHrEI91mbB3RRljg2/UlTaPUVAU0doGUPT9mfxRk2vJIm8C6NKcdMfU
	y1nUoivwJ+W2lIL+NIijVo7hhoJR0TvUTTLxeB2kTXSKfPJEN3fweAWDiP6QDAkzmeoANv
	K08HT/SzlF3t6axlhVIR5AiKQOAa+tk=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-647-kfXNbOHtP0SW3R1J0vAfpg-1; Mon, 21 Dec 2026 19:19:28 +0000
X-MC-Unique: kfXNbOHtP0SW3R1J0vAfpg-1
X-Mimecast-MFC-AGG-ID: kfXNbOHtP0SW3R1J0vAfpg_1797880768
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75f10so287663485a.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 11:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797880768; x=1798485568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
        b=WL5zOKUVNEM/V3IsyqXR9YBlvm32oXrzICFe1YJxmCK091PTdUL0fnYTnEF+HJ/HCZ
         cTwatlZOHV4x3dPadpvDFJQ1+qQ9jmyIWvlQvMAzG+rSLAVdsUOsIuGCDqO09ANXXaQi
         vnPX/FKEk9DNlvedWY7UB9ODuHNEsbjoZdAYPgBiWLpAjbIvahh1z2Lqjrm08JREMPXF
         LvZG6lQe6Fv/6DkCXjCm3lKsHPvFxyBibvcIkT5kwzHe1eXK1QdKJanjz3MOuJjjUda0
         s8eFyY6BmoETCFcodF99sA2jqwuMaYflo6T/nm68ozB9tnYjodmUYoW6YKYVqOgKKVG2
         Ldlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797880768; x=1798485568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
        b=CZm54gGUTixwTmOlvQn9+dWsyXKM8o8B6WFAd4drDzEPyg1hdeKgdcR0nnnMByzAVO
         VGZzx9yDV0MfaVgOq8M4Kzj8AECU4YJq/+B4BChGRKN068xZeSXhwkRghL6QkJnsKsGs
         8IOpTio5YYLetmydL7F+D7sz6Sf54Iw6PzmbCu/83GlBlkeCTrF9+1ZBkssabpzjv3Kx
         MDqHORrm2o5bdtE21sd457egUcsUjlHBjCdvWvKZIusMChMBi2W6HuInyEZRC0oMFcis
         0rlwB9LKK1y8UZzo9vBtzk2vB9lRK/zTUeI7sIVbmB5e/AUoa7rTiJgIAR71cH5fu2Kp
         5WPw==
X-Forwarded-Encrypted: i=1; AL+hErH8xuea2405GQKtgOY/f1MnPF5M8xZk6b+juJVMZFiL7jCI3N7mbIZedWc4BS952EVdggBblfOj4VV5OGrQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFq5ottGdu8/68I3eAhWLkWTlTteSuVOkHMoN87dRP5dW+Cz5AT
	Tk4h6g+zpzXFUvdlNs2fr7U4GpmJU+vI81mu+x2Qs+8TNeM0sRsDmlka+zrpBRzHnjmRckU6iln
	9LCRTKkkXOrQECkMzAn9yY57rOGuoYze9rV0P36Ygsk66jpu6aUkznWpkPr6aJhpWOUM=
X-Gm-Gg: AZFdTZcga+XsR6NYbZI4pl3c36dznCNQIQLNWU9yQU6L9sEna9BlM3IM7LMAOasAnXr
	zfPO/btd+lO7WrOyxl3YPgYdsSp0RLNaiGiSG9xNlthaZGSiad6G4tX4lhSAl3Q5RFCAVbz1CY+
	KODRgHawjBgGtn0aPLYd3RkHSmWfRKrumLDni/ltRisFfAcNDS9tcASz2kheGmDKBr51VHj1aHt
	M3hVZBmFPnYhjowstGhBJqhI+JUAB8O3z5Fs5aqitSuqjKho9gMXPXBXWHAYZcfowbgHqpHo1Lb
	5rQCdqkDbAPbTgQeXhHHdkgz6voMJ0yf5hGiu70hcMOWW3gAjhjHQ9uxU9zEKhBtTpNU1oWhdg8
	v5Pdqq+Rb4YOHmdf2pbd7i8csgpPpPOML8lusvm8jwoPyw3va5CEFrzTxqQmPr3BZlWKeVentTd
	M8lQniheGXIGq6
X-Received: by 2002:a05:620a:440c:b0:94c:b08a:29ec with SMTP id af79cd13be357-951d99afd7emr1490566085a.11.1797880767726;
        Mon, 21 Dec 2026 11:19:27 -0800 (PST)
X-Received: by 2002:a05:620a:440c:b0:94c:b08a:29ec with SMTP id af79cd13be357-951d99afd7emr1490559485a.11.1797880767084;
        Mon, 21 Dec 2026 11:19:27 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([2607:fea8:9625:7700:a169:39fb:dc89:866])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm631090785a.32.2026.12.21.11.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:19:26 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: Ryan Roberts <ryan.roberts@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@redhat.com>,
	Dave Chinner <david@fromorbit.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Kalesh Singh <kaleshsingh@google.com>,
	Zi Yan <ziy@nvidia.com>,
	Jirka Hladky <jhladky@redhat.com>,
	Nico Pache <npache@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH v4 1/5] mm/readahead: Honour new_order in page_cache_ra_order()
Date: Mon, 21 Dec 2026 14:19:24 -0500
Message-ID: <20261221191924.2189682-1-luyang@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fab67b6d-59b5-496b-a25a-5da62f2f41dd@arm.com>
References: <fab67b6d-59b5-496b-a25a-5da62f2f41dd@arm.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 05/05/2025 14:00, Ryan Roberts wrote:
> On 05/05/2025 11:09, Anshuman Khandual wrote:
>> I guess performance wise this will be worse than earlier ?
>
> Maybe, maybe not. If higer order always gave better performance then we
> would always surely use the highest order? Order-0 is a bit easier to
> allocate than order-2. So if the file actually isn't being accessed
> sequentially, allocating order-0 for the cold cache case might actually
> be better over all?

Testing the pread_t100k and unmap_rt128k libmicro benchmarks reveals a
regression of 10-37% on x86_64, across five host types. Both tests
re-access the same region (under 128KB) and never reach a readahead
marker, so the page cache stays in order-0 folios.

pread_t100k, 1 thread, usecs/op (lower is better)
unmap_rt128k, 1 thread, usecs/op (lower is better)
good is the parent commit, bad is this commit

Host                    Subtest       good    bad     delta
----------------------  ------------  ------  ------  ------
AMD EPYC3 Milan-X       pread_t100k   1338    1840    +37.5%
AMD EPYC5 Turin         pread_t100k   1338    1840    +37.5%
Intel Xeon 8351N        pread_t100k   4025    4765    +18.4%
Intel Sapphire Rapids   pread_t100k   3587    4206    +17.3%
AMD EPYC3 Milan-X       unmap_rt128k  5411    6618    +22.3%
Intel 2S Xeon           unmap_rt128k  9632    10622   +10.3%

Note that these are microbenchmarks of a very specific situation, so
they amplify per-op overhead and likely overstate the impact on real
workloads.

Luke Yang
Red Hat
