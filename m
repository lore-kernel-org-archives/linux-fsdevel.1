Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175793;
	b=YpsSPBPJwHJ8wDnxvXY4/9jFAwLeVQFDSmCYlUMA2ni+t76mLo2cfiuLYRihYVZ3RBCg
	 yMDspu/LRP6zU5PQcbBsncJwn67Nm/di9vTYS09jOWst/5S89o51CqFe0On7kRe0+sm6z
	 +CtoAoVRn2U9UEnazt3d6RcfkzeZRuJKN2uw4QsqxOovwVa72hfqlk5BI2WD+rlnSpzc1
	 C2JbMA13/JdjHibPEi4zoOxRaKE2RkvbMuuqVidEWrgCPEgDXHaBpfx59kLfEv0ArL5W1
	 VzpMnTeVI1Jc1tH4JcV/n3YzxcrKxyZNdzB9oPuiXIEbGvgjrcB298tJGc+Ms1jeC5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175793;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zwngex7tNsLbAf2I3CuE9ZOU8rbQaC0sGITlu77T5k8=;
	b=lIAPB3P24rOWRZYwWKi7NxNoIUV9TY+0ftzppHWhPtJBwBqmQ0E06QkwtHkT61fp/m4E
	 IgK0pLSZeD5SiDVqKiK5EKgKtZ4LPfCv9igy8LxErEydkcRwKYJmYKlz3sBZHG8QgwJ4J
	 c/FMsX7w8yHVZhQF76VW0m6FykNYHL/aZVOjE9AL5Vl4E/dFeujID76u8doKXpBemHoeN
	 xOcN+7m9MpqxHIr2yK63LZRFvwduS2pxFRMTQj2+fYPfdS8RJhsLLp6RyzMK9VRwJdzcs
	 i0kNFHQwbXRIr3mb/z3MWG4J2R3PAv6j0dUgultd3z/NcnD1LJQTi20ECbz3kw50Pdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=QLQgUEKw;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFA8606A31A;
	Wed,  2 Dec 2026 01:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=QLQgUEKw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=zwngex7tNsLbAf2I3CuE9ZOU8rbQaC0sGITlu77T5k8=; b=QLQgUE
	KwQSnPPb8J+oB7CvtCJLVGN6FiS1zAUFgdeW//utjWTNAAM0dLHVUlVAcglE/8pS6Y7TvAns6HIzf
	Gw1vVwytyE7cS3FsdtRva5OE3Buk938BWfaZ1nTzFZJo6LmF/4dWqACLWY7FCsye/9xZxeIpjC6fc
	FvRR+pm4lLu+XcShCpj7mmcz0+Tyhh2HOGbyJ5Hdr5N6GeLqmSS3GQUnaN1Q0aG805J+3BvXThsoF
	oN2p85ZTYAiJNX+KW0Mk01e3rmDfTzbKgtJqEYrsM6xmgZP7ZxPqxekdF5hoR+d14JrgLPi1tuq/k
	WeZuj7BhbLLUSHymjg97lOQjOm0Q==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYZML-00000001jC8-2fnx;
	Wed, 02 Dec 2026 01:42:13 +0000
Message-ID: <c4d5915a76f96a9f68613510e4647e93f10e1b8f.camel@surriel.com>
Subject: Re: [PATCH 1/2] exec: randomize the argument block's offset within
 its page
From: Rik van Riel <riel@surriel.com>
To: Brian Witte <brianwitte@mailfence.com>, Kees Cook <kees@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner	
 <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Lorenzo Stoakes
 <ljs@kernel.org>,  Jann Horn <jannh@google.com>, Helge Deller
 <deller@gmx.de>, Justin Stitt <justinstitt@google.com>,  Daniel Micay
 <danielmicay@gmail.com>, Shuah Khan <shuah@kernel.org>,
 linux-fsdevel@vger.kernel.org, 	linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, 	linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 20:42:13 -0500
In-Reply-To: <20261023015345.1594514-2-brianwitte@mailfence.com>
References: <20261023015345.1594514-1-brianwitte@mailfence.com>
	 <20261023015345.1594514-2-brianwitte@mailfence.com>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-10-23 at 03:54 +0200, Brian Witte wrote:
> bprm->p starts one word below STACK_TOP_MAX, and setup_arg_pages()
> moves the stack only by whole pages, so the argv, envp and execfn
> strings sit at the same offset within their page on every exec. Three
> execs on x86_64 put argv[0] at 0x7ffeee30af9f, 0x7ffdf3709f9f and
> 0x7ffc871e0f9f.
>=20
> Lower bprm->p by a random amount under a page before the strings are
> copied: about 12 bits of entropy with 4K pages and 16 with 64K.
> bprm->argmin is derived from bprm->p, so the argument size limit is
> unchanged, but up to a page of RLIMIT_STACK is used.
>=20
> ADDR_NO_RANDOMIZE disables the offset; PF_RANDOMIZE cannot be used,
> since load_elf_binary() sets it after the strings are copied.
> PER_CLEAR_ON_SETID also clears the flag for set-id execs only after
> the
> copy, and moving the strings then would mean copying them all. So
> bprm_fill_uid()'s set-id checks are repeated early, without its
>=20
I still had to do a little git archeology to
figure out exactly why that test is that way
in bprm_fill_uid(), but a little digging made
it all clear!

>=20
> Suggested-by: Daniel Micay <danielmicay@gmail.com>
> Link: https://github.com/KSPP/linux/issues/283
> Signed-off-by: Brian Witte <brianwitte@mailfence.com>

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.
