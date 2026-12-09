Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=165.227.176.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796579;
	b=HLwdlVGFpyAorF430U3W2Mz95tEcyRELOscmz7j1eF82KyMmX/ZRDJHVHRnx7OYQIQrv
	 0jvdsv/l/Dvu4yF5iUF5p7UeqcZ99hFj228/l0hIqzLL8SuKC1RYavTjOU/kUDc8aiKY6
	 w8iZ4CcGetVthvlCJjX4QUv2M6Q5xObQNJSWCoMgDKj92UBEIGYRbzBJOT98aVyrIJtqX
	 YfCWhW8XBN+WULbkwmvRz3Z2sleO3T6/4PMWb5V42MPkNsNCl4D9WQ/COqzmBhWtqGgMB
	 XjWxf8DNItotksjC6DbR7WI2YoiaECAxjzOX5NvYeJfvOftTcfhljyU30R1dvwz2unA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796579;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=tiRQdB/hbVReKRaycMFP11inKltK9dGKf+AmJf8PVBw=;
	b=iYIzgkxmChv44O06hJD6HzcPnW7Jvz7MNiScakKA7UtR11ihcdqNRCpLOUoZ66H1Lg2K
	 EN2hBDc6hm/MOicguDLewBabQZsvlOBRXaeJWQAoaaL1l7u5E/8yk3Y0FRi1M3NJwdG2t
	 1nA9sTNvcx1p7BZI/V/WEZ++t1TfKvSmSBt/c2cX6TcZCp2LbE5Ce6g/dJH5mu6qkq1Hq
	 bqtDBjeB0+ARl1RTmof20GBg25pAAE+HLfCGKwdgakeFwl8K+JMrByZTgijVhdEjKihdJ
	 PHMTFoHiSoen0r134qn98F61mRRnQs1aEXlqaJX729Zid4WkQ4lqilc/DUHd3r9vZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=buserror.net;
	spf=pass smtp.mailfrom=buserror.net;
	dkim=pass header.d=buserror.net header.i=@buserror.net header.a=rsa-sha256 header.s=rsa_sel header.b=d0vOhNp+;
	arc=none smtp.remote-ip=165.227.176.147
Received: from baldur.buserror.net (baldur.buserror.net [165.227.176.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D819F606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 06:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D819F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=buserror.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buserror.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buserror.net header.i=@buserror.net header.a=rsa-sha256 header.s=rsa_sel header.b=d0vOhNp+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=buserror.net; s=rsa_sel; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Reply-To:Content-ID:Content-Description;
	bh=tiRQdB/hbVReKRaycMFP11inKltK9dGKf+AmJf8PVBw=; b=d0vOhNp+cvSdJLOFd85o6WJAyY
	0tb8ZUaYLXOIR0AbsPbkOMCQNpmg/DAo6DhLgWRvnxdqk46gXEI8DaP/l+QhAAltkNWApUKqKbt8p
	nCIXIFdJ1gtonB/Yrgx5RovCoghzJ6H7kARNDj31OrWVBE7Tb1JaipduXneTgbYOboa8OcRtRS97x
	bkbo0Vako+Pvpq+CNMZsup/713/wxGuwlBojQYCb0fm5M1oMuEypr6vjecuVAhJHa2bM/ozPl7Qzv
	9YDwIaG70h0x86l8+TrIUV7Wk3uvVLXfTmpBd3shEG2sSLQ2woe2RKY8v/6JFRK65xUCnSuooICF6
	SdtT0a6g==;
Received: from 71-34-16-191.mpls.qwest.net ([71.34.16.191] helo=[192.168.0.8])
	by baldur.buserror.net with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <oss@buserror.net>)
	id 1xbAit-00000002azs-0ySY;
	Wed, 09 Dec 2026 00:00:15 -0600
Message-ID: <20ee81ba-d265-4ef3-8ad7-0d6b5c861276@buserror.net>
Date: Wed, 9 Dec 2026 00:00:11 -0600
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v3 04/10] powerpc: kvm: allow flexible PAGE_OFFSET
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Arnd Bergmann <arnd@kernel.org>,
 linux-mm@kvack.org
Cc: Andreas Larsson <andreas@gaisler.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>,
 Jason Gunthorpe <jgg@nvidia.com>, Linus Walleij <linusw@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Lucas Stach <l.stach@pengutronix.de>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Malin Jonsson <malin.jonsson@est.tech>, Matthew Wilcox
 <willy@infradead.org>, Michael Ellerman <mpe@ellerman.id.au>,
 Michal Simek <monstr@monstr.eu>, Mike Rapoport <rppt@kernel.org>,
 Nicholas Piggin <npiggin@gmail.com>, Nishanth Menon <nm@ti.com>,
 Richard Weinberger <richard@nod.at>, Russell King <linux@armlinux.org.uk>,
 Thomas Gleixner <tglx@linutronix.de>, linux-arm-kernel@lists.infradead.org,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, x86@kernel.org
References: <20261116124832.662455-1-arnd@kernel.org>
 <20261116124832.662455-5-arnd@kernel.org>
 <afebfaf5-f3ee-4234-875d-e5ebf1ee64fd@kernel.org>
 <83495d02-4e09-40f0-94fe-e57a1e73d1a3@app.fastmail.com>
 <14e28b99-12dc-4000-a704-8b46cfeb3c0f@kernel.org>
Content-Language: en-US
From: Crystal Wood <oss@buserror.net>
In-Reply-To: <14e28b99-12dc-4000-a704-8b46cfeb3c0f@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 71.34.16.191
X-SA-Exim-Rcpt-To: chleroy@kernel.org, arnd@arndb.de, arnd@kernel.org, linux-mm@kvack.org, andreas@gaisler.com, akpm@linux-foundation.org, dave.hansen@linux.intel.com, david@kernel.org, hpa@zytor.com, mingo@redhat.com, jgg@nvidia.com, linusw@kernel.org, ljs@kernel.org, l.stach@pengutronix.de, maddy@linux.ibm.com, malin.jonsson@est.tech, willy@infradead.org, mpe@ellerman.id.au, monstr@monstr.eu, rppt@kernel.org, npiggin@gmail.com, nm@ti.com, richard@nod.at, linux@armlinux.org.uk, tglx@linutronix.de, linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, x86@kernel.org
X-SA-Exim-Mail-From: oss@buserror.net
X-SA-Exim-Scanned: No (on baldur.buserror.net); SAEximRunCond expanded to false

On 11/17/26 9:11 AM, Christophe Leroy (CS GROUP) wrote:
> 
> 
> Le 16/11/2026 à 23:54, Arnd Bergmann a écrit :
>> On Mon, Nov 16, 2026, at 14:38, Christophe Leroy (CS GROUP) wrote:
>>> Le 16/11/2026 à 13:48, Arnd Bergmann a écrit :
>>>> @@ -115,7 +115,8 @@ static u32 get_host_mas0(unsigned long eaddr)
>>>>        mtspr(SPRN_MAS6, 0);
>>>>        mas4 = mfspr(SPRN_MAS4);
>>>>        mtspr(SPRN_MAS4, mas4 & ~MAS4_TLBSEL_MASK);
>>>> -    asm volatile("tlbsx 0, %0" : : "b" (eaddr & ~CONFIG_PAGE_OFFSET));
>>>> +    asm volatile("tlbsx 0, %0" :
>>>> +        : "b" (eaddr & (rounddown_pow_of_two(PAGE_OFFSET)-1)));
>>>
>>> I think this is not valid.
>>>
>>> With PAGE_OFFSET equal to 0xc0000000,
>>>
>>> Before:
>>>
>>> eaddr & 0x3fffffff
>>>
>>> Now:
>>>
>>> eaddr & (0x80000000 - 1) = eaddr & 0x7fffffff
>>
>> I'm probably still misunderstanding the intention of this code then,
>> my reading of the comment was that both 0x3fffffff and 0x7fffffff
>> would be valid choices here as both are below PAGE_OFFSET and
>> large enough to alias the correct set.
>>
>> What are the actual requirements for the mask?

I think the patch is fine (though I haven't tested it).  We just want a
user address with the right set.

> I'm also struggling to understand this so I might be wrong. My 
> understanding at the moment is that here we are looking for the physical 
> address matching that effective addr in order to find the 1:1 MMU 
> mapping. The particularity of booke is that you cannot turn off the MMU, 
> so to simulate MMU off you have to have a MMU translation to translate 
> logical address 0 to physical address 0.
> 
> Therefore IIUC the correct calculation should be (eaddr - PAGE_OFFSET)

Besides the issue that Arnd pointed out, eaddr isn't a kernel address.
It could be any guest address.

> I guess we need some feedback from Scott Cristal Wood, but I have not 
> seen this person recently on the lists.

I'm just "Crystal Wood" now.

-Crystal
