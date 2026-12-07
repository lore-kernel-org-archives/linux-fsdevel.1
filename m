Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671738;
	b=DRzWo0SwouybGySmIRY1TG+QFjCPxhrd5VPqMWDLKT7ef4SoFBW+l0dKJ/by8NOE7NY7
	 rVdL5SmhkBqi6yb9dxUR3qIV0Pmqk5wgRI8lZWaUOrtlCrjvnrOElfY+Qq16HcAnJTC6i
	 C1JdPnMLbmbcD1SjCCdw2vdqUSXj9kdJPJl4WaISmngKqUZcl3kNAB9aBmt1Vv9sbwufd
	 Wp6lEKkZeVYjTG0RR3jf+FRpsWSYj8cIGoldpptR3w/JQN4TBnNZuyGtU/4AnkfuzwVO9
	 +mHZtDMDGbckooU8bFtE3zz4wB2+Gqgx7uSacQ1ffinIKuTqCDQfozKDhYI2MJ2hZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671738;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=EQ/OB7qJ4AwNdzlmV1tLj8XuVzCnABXIf1FAzLlH17I=;
	b=5GnyziM+cCJxqucpfy7cBkCOMD21pMvAGrs9aQUcLNgES0A6rcsAcsxp1CircRducSkW
	 0Vop+k2BWZP5FqhHpxBDhNOE+AE49iS5r9HPZCAbrc5ccnmlE6JRJrURLxMyNYuJR8Z7F
	 pjhvP/TSy8q3eFVcJ0sgQmtYW9TUf2aarVERoBKWzHz1HprS0Q8EIHc4iqfAlLWezcYPX
	 Z+gvw2PlxSx4N0GS9gvj5SZr4jopqkb/4AVxlFpoPuRk3xM1H5vS+tCFkrIAaCZUcJuXA
	 QMQLV0nQDjoP95QU8oPtgYWCuEYvlk144Zf/uKR6xQIEfKqngqlhjsv7GL8+TF2fSyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailfence.com;
	spf=pass smtp.mailfrom=mailfence.com;
	dkim=pass header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=eV++dIBY;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A4D606A330;
	Mon,  7 Dec 2026 19:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A4D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailfence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailfence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=eV++dIBY
Received: from ichabod.co-bxl (ichabod.co-bxl [10.2.0.36])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id DAC552680;
	Mon,  7 Dec 2026 20:28:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796671731;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date;
	bh=EQ/OB7qJ4AwNdzlmV1tLj8XuVzCnABXIf1FAzLlH17I=;
	b=eV++dIBYc6pFhfr7fu3Mmf6BS27WwKNGHjT4Wi9WySEJLpIE2adFKJkW4HsApWG0
	mya+YtSn/LVWn9TgC2IannPe6ZTPDGSvboGFT2Z32VNwh6Bp/k1hfr+Ses+dX+4GhYr
	YMdnSvhoMmSRG0LxKfXVT1XKN0LbEwm7R6FvZo72kvmtZTVvq+/BBdIyD+UmDvbefjC
	Le2GvBpgSvm9hQuzhT+E8vPd8LCZJCUltS84aAd4CLCSMAFhQdBWh0q9s3E3xhaubS3
	qRPiTQpD9xUa4jCiTS4ol7lha7LWttjXxOTKIqI/Q8a78RPIeZKIT6+FeU/y0EmgLSa
	ylc7Rq8g+w==
Date: Mon, 7 Dec 2026 20:28:51 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Rik van Riel <riel@surriel.com>, Kees Cook <kees@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	Lorenzo Stoakes <ljs@kernel.org>, Jann Horn <jannh@google.com>,
	Helge Deller <deller@gmx.de>, Justin Stitt <justinstitt@google.com>,
	Daniel Micay <danielmicay@gmail.com>, Shuah Khan <shuah@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Message-ID: <1622425111.17247.1796671731488@ichabod.co-bxl>
In-Reply-To: <04f31f21e9fe537a1c0ef9c637186fec803b2b2c.camel@surriel.com>
References: <20261023015345.1594514-1-brianwitte@mailfence.com> <20261023015345.1594514-3-brianwitte@mailfence.com> <04f31f21e9fe537a1c0ef9c637186fec803b2b2c.camel@surriel.com>
Subject: Re: [PATCH 2/2] selftests/exec: test the argument block's in-page
 offset
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: ContactOffice Mail

On Wed, 2026-12-02, Rik van Riel wrote:
> Can you re-send the series with this test
> replaced with a generic address randomization
> test?

Thanks for the review. Yes, I'll do that in v2. The helper will
report where its executable, ld.so and heap were mapped, and the full
address of argv[0]. The test will check each of these separately,
with the argument block's page and its in-page offset as two checks.
The helper will be built as PIE, and the heap check will skip unless
randomize_va_space is 2.

I'd like to keep the set-id, no_new_privs and user namespace cases,
since they cover the checks patch 1 repeats from bprm_fill_uid().

> Also, if someone runs all tests on a kernel
> without address randomization enabled, should
> the test return an error, or should it just
> skip?

Skip. When randomize_va_space is 0, the cases that expect
randomization already skip, and the ones that expect fixed addresses
still run. v1 would wrongly fail if it inherited ADDR_NO_RANDOMIZE,
though, e.g. under setarch -R. In v2 the child will clear the flag
before each exec.

Brian
