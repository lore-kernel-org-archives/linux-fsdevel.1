Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184427;
	b=G9zyM9cWJG6qly0g2TRwgBpHIfNvh+NoBRC3sJaXMgYSvSAzn6TGBRF3WqIS9h6hDJ5A
	 JmDl3FlM3T1gCesL85XXi2hsro1O4am7+5JubRrVK3pfJEh0kt+3/rb+d0wK7n6Z8NTcL
	 MnlpeO4rrDi8vQEx9pEkGpBxHY09Kv9eWX5VrZT0DceCOczzZmJwvvbHhavOCZUjd/WK1
	 YPh6OeoCJboD/a1kOPLlkSs4oliO82CrGWkYiC17QIj+UIxp1+M+gwKqQj2b3D+UmZZW5
	 oJs3XGZoE4FV8vK2yWW+uHeYQKW4TYHFisgNQyGbtGnLi7p8DgD4ZktLkfqzimNsJcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
	b=W9CslZiWKKKZMWoloIEZ0teWsZXSpo++37n3xxZxh8N+kCSNCXeFI1SS2gAhzkTKe84d
	 /dFvdNw+1kpyW6OvIy2YVo5Y2ZffkElMIraN8ehet1ksbVg9lJb6duu/mNXeDCWdj32Tt
	 V8y4j7zvhyMzPPpc3yKSjf7GSbE+yj67+8BXVygpvmIqQvLfQt3WQHS1159xioyGZo8BN
	 WvaMRsjwgsLV7/SrBvHkD4wZj9UnSG6R+ksMQBB4kJcUehB/j8zQ2V6d9mMjG23CE21Sf
	 yHZM0gNa22UKOzmEItqJZ5xWiffnWk9Y6g7fL3gDK3rHgT3aBqncCScnpIJ9abByETQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09580606A325
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 04:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09580606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a070781f63so6006103b3a.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 20:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184426; x=1796789226; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=XHjqw7LS97Jf6ow0mBEQacQDjPFfNoOCJ1DEpKaIWdZbjptrkLaKjWCTLMQRA6Jiqs
         GvhGHMRibNLz1l0tN7yeme5B8HFYdRuK+jl2EbPwbrz/9ighFcY6vD3UJJbsrBpFy5Xj
         JYGb99XVJs5sWaN9K/4NLt7RPuZlvBRyo+6jrJ6NzWDnxCdqx1DG9hAeASSv1Aay/KRa
         mIxOkOb/fOjTSDgn05YvOJoyN7aaNAyBTysiP66wOY1biU/D2c8lPSMygyxYmKQzWDEK
         kFrwoTILFkjwzLVCdNaDLPKOyyQjBh7JC0HjxQHHb3qwz/eO/ZWm1rD5Li7BlrS4z6pE
         ngtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184426; x=1796789226;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=KmrMuDpNdzi4grXL+YEI01W9I0NGPtuWcaABdgLtDUQA/lk43VLk58DGgkQ3mhSOTe
         ZD2jyAEr1GnQAfVUVUDulWVjPsTQQb/xkM4zQONVgoWpdoQX1WtQGnueez3SP5kuPFNr
         3Ue0s39KDyuz2ekMOy3mSGlw93GzZEpHjB5xEfoY2DdUZfEXgB336IHwOkAB8b5J4rEA
         2qI5zGwPeYXfHRyV9x6gjDLAuCPlSuWBoYKgzg37QnLIeQw3iBoteP6HwEWEBIRxc6pi
         rLLBXsCVZuHpuAE6qXe0zdKPs8qQ3FU9Pg4vVGQkNZaEZ7UVw87vQC6GYE4fjvCVJUCs
         XcdA==
X-Forwarded-Encrypted: i=1; AL+hErE4iAiT0OfaL/m/5lvKeaIKrJFnuacnyjIAWscyc5f/+MtFiSAKGgQelkJt7UpHA7xFSZw4ywMTK1a1LfcE@vger.kernel.org
X-Gm-Message-State: APuU4Z8RGfqUcKJ/rI95laGHN//5/zhRH452WRsdxbycyuDS0TmQxcET
	AVecjZCB8sPyPi2sNFsbuh3dBLBY2jo+ZLhADEz0Jp80iiPtPSuCqocEw3co0p3E
X-Gm-Gg: AZFdTZcDno64QCcdbtRwcfP18a8ouWhI7ui79iOuaE2NTgPNvwxf2AW0lNDCzMPUjcM
	HaggQpTIQjjsRisocBmEeamvkb3XeraiNr4Rcx/eE481apUS+n2WrPqVrHMXQ19WkD1e8Zyn2Oq
	8N9k5QqAJONpszCGuJyMTKsSXeh4q5od2SMbLs3ZZqyRrT1Bi9/9U55fQFFECPMuWNJtYp1DER6
	gHrGt3T25r0VmHfMou2peA2h6dHgyXK0dlU0EciOzkKOvonjA5Oo7Sg8MtB0puVCJZEKf4zxTAY
	mV3oRiuPN53blc2XNIGafVHeKA4COZYjjbnJxPr6pYdsUp380Kr6o5WjkgxsdeKOmiAgBB/h1iA
	TG/p7R7jocni4N20fqnM4s0SGJIMu8cIrHWTy04P319krBlLtGybA7zPLxDH1G70OjvL2YlrwqW
	c3XUAZK7PIvCy0SXnJ3ss7tOeJ0dcwrz1MKbG4jz+5JbTuY+8yzr16y+Z+b1der6MWdCFCvp1C5
	PDtQW7KuGELGYR3zQcjSAzXRmdW/OGrwxzAKeNixXMOhwPeSSXh/tJ1yGwYR3mxXwmjqC7mpDyN
	ImECFGzuQJMYqTCxO5jpXreU61nLC/P8HChIB//2TNe5J9QuBFsbpwJhGHmpebX9dMAOPcin3we
	ukNZEUoJOWaCtqyKSVjOUfVMQCipsvEbh/wTaENr0EcCa20TAAa99ZQE=
X-Received: by 2002:a05:6a00:10c4:b0:886:3bd6:fe65 with SMTP id d2e1a72fcca58-8c87b9d0526mr41994300b3a.19.1796184426014;
        Tue, 01 Dec 2026 20:07:06 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm20735054b3a.14.2026.12.01.20.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:07:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:07:04 +0000
Message-Id: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>, "Jens Axboe"
 <axboe@kernel.dk>, "David Hildenbrand" <david@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris Zankel"
 <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh Nguyen"
 <dinguyen@kernel.org>, "Simon Schuster"
 <schuster.simon@siemens-energy.com>, "David Sterba" <dsterba@suse.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "KP Singh" <kpsingh@kernel.org>,
 "Matt Bobrowski" <matt@bobrowski.net>, "Peter Zijlstra"
 <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-mm@kvack.org>, <linux-arch@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <io-uring@vger.kernel.org>
In-Reply-To: <20261202023920.595207-7-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com> <20261202023920.595207-7-jthoughton@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
> +	/*
> +	 * Tracing programs may run in any context, including kernel threads
> +	 * and exiting tasks, which have no user memory to read. That's not a
> +	 * kernel bug, so fail before the user copy helpers warn about it.
> +	 */
> +	if (unlikely(!current->mm))
> +		ret = -EFAULT;
> +	else
> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);

The nofault helpers exist for callers that run in any context.
v1 had the check inside the helpers. That was the right place.
Nack to v2.

pw-bot: cr
