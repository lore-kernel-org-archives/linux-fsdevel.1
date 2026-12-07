Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671694;
	b=NBZSIB1dKFJxOEwE9YVl6aiElIHS5VfbP+l0xctd/Ij6WxVm/79wMR+KloDcpEVJ0kme
	 S1uKlwYL3vNm14wt1qoI4ZJhlVv/ys/omavnvrah48exgZlaz/dHXnyfWEL2GwEOcK/TQ
	 f1QsWQfi3NWW3YQV/n29QqhTsOSe4JbZk5CVGvmuTgV7ulCPh5u48wG8SMbHoM9GamRch
	 gEfvu/qBDpW1yQbiXYrvIjP/Iv8NuUG2RHBqKwLWgH9jd675iqHqqGDIJclQ8o5KuCY+m
	 fPmKhj4vK+gtPbB9WavK5Qr9SuROq42MR0TvZ8KB5mwq1p2BkHgQQQoQgqlDh9KjvCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671694;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=YWc5kMCZr7riceojqSej1O+VnAwyzu8u+/lowlzC1e8=;
	b=KOpTtD0e8y99p3uj9SnqOH9au3vdhNyDZm6/DM7e9xNhMsNCjVTGQzNOMpjHh9/ajTB1
	 D1eGYkIVE4CNbBzCajX/40drEJXa/L7130u8ktmVGdiHlfM/41S2YifASOUF2TC2YmKTb
	 I3WDV2bEIoMhSbOS+AyBczl9ixeiLicWXpJH2y0KGFWVKvjhqVaq5IowMhNZtJ7rXPw4w
	 fOg/biM5Q+qI72ALvJA6dfnR5t+qsTPH6/yVin6U2oo6w7WLor3aEO5j6Ir1bZKIh3kk8
	 8j0oMX8/hf8ZOKhlSnmoVNEIg6lrIKYUVdFMViP44TFqT2ba2u8KV1oYL6CmprMP4YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailfence.com;
	spf=pass smtp.mailfrom=mailfence.com;
	dkim=pass header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=ox6p8XzI;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1085606A31D;
	Mon,  7 Dec 2026 19:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1085606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailfence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailfence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=ox6p8XzI
Received: from ichabod.co-bxl (ichabod.co-bxl [10.2.0.36])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 547B62791;
	Mon,  7 Dec 2026 20:28:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796671683;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:References:In-Reply-To:Message-ID:Cc:To:From:Date;
	bh=YWc5kMCZr7riceojqSej1O+VnAwyzu8u+/lowlzC1e8=;
	b=ox6p8XzIOW9g71xW9Yly7P/+9KhdZiDiuk8gdMS6Y6/jKtYAj7o4fkYjONtFip/z
	rY6cvT5d0ci8Ql710GOhojupr8ANKV04e4QxZ8ERlkgksGDZzfNKrVSqG5+09+kHdBW
	DTAKzSQ1uxMD87nVGfIsVM1Ib59zvf62e3JLJqN7WsfUqOotdSq5BjxoE8QPBzXOXmb
	9sPLKx6T00APpJpbcmTVxyHEpCQYClJNcl9OUl7raQ2nACCiX41Exy/qNC2Rgkqu0LH
	n9YhrWfBytFeVw93iQMCzNP1WU18aSNoViPOjNckC3o0cjGtncKfUFvm20L7vovXlSP
	pOYOpnipNw==
Date: Mon, 7 Dec 2026 20:28:03 +0100 (CET)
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
Message-ID: <1797780298.17208.1796671683193@ichabod.co-bxl>
In-Reply-To: <c4d5915a76f96a9f68613510e4647e93f10e1b8f.camel@surriel.com>
References: <20261023015345.1594514-1-brianwitte@mailfence.com> <20261023015345.1594514-2-brianwitte@mailfence.com> <c4d5915a76f96a9f68613510e4647e93f10e1b8f.camel@surriel.com>
Subject: Re: [PATCH 1/2] exec: randomize the argument block's offset within
 its page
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
> I still had to do a little git archeology to
> figure out exactly why that test is that way
> in bprm_fill_uid(), but a little digging made
> it all clear!

Thanks for the review. I'll add a comment in v2 on why setgid only
counts when group-exec is set, to save the next reader the
archeology.

While rereading this, I also noticed that a set-id script gets the
random offset under ADDR_NO_RANDOMIZE, although the kernel ignores a
script's set-id bits and so keeps its stack fixed. That only adds
randomness, so I'll describe it in the commit message rather than
add a check.

Brian
