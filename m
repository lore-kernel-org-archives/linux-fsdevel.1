Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441325;
	b=JmMQRU5ZJEZ1uIRTC+hOKeeYQhSL8XambQGFg+fGxbAHDUGAYkE5xYSh14rm8ijkaTuY
	 iyAkh6BWYyQcklGIr8xOZzDi093hi1JyiDEWty6HPuqD6mhK66Q5vtXgkR4XMxj3uufJe
	 ShX7xb+IOOiTtXGG76AqeMKcdXmvtj90JcQ7bkj6LsYcQ300n7DP3W1VWNfVgqdZQCnJc
	 6yLE1osmRKMDAEvAAAw8WZoP1885WAA3wY0Aq7MI9vFRGVchatOB3c23wqzdfQzHY63rx
	 MwlCS0X+43HRilV7I9iPgnF7cI08vibDyDM4VAaH4KbNAnH4biIaRHcUOFUfvn149gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441325;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=U0TNDRm7n7wE1meoxTjE3CaIWffwgeT6HlHRy91Z2eA=;
	b=opVmm4M8/v7NFqAlDjXyncPlWMTYs9GaQADHxWQ33tJ6hKqUg6j4Lwr2C7F6MdJpvWIF
	 NOUNd+eKvux6NsVgJkwIDpcZjKip53vVnDIlMUN1GXAsTynEBwo1kLL5GQwyc4aPh74qi
	 nqgifndGsMBbsgQKd1cWHPHnHOG5vDZLLdJeOCK9P0Hbxo0kYKStqu0HvROIgD8WIEQgq
	 OaN9Bpsa+0M4pFitxIf1nQ4ygeQ0s5UZtponkqYN3n1TbdhcZBxK2gCPGQ0leKRogv0Bu
	 dHWi28ITKm/dNUnEcE0Wf326eg8vpfcvI+AnRgztO8qEudVuSw9s49D0GuFc82PcJ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=btuuKNfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E440A606A31F;
	Mon, 28 Dec 2026 07:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=btuuKNfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696A91F000D9;
	Mon, 28 Dec 2026 07:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798441324;
	bh=U0TNDRm7n7wE1meoxTjE3CaIWffwgeT6HlHRy91Z2eA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=btuuKNfhdi5OF99K+hf/GGwbtRrLDGgZBhwCnusBNUVTj2G8fPiYNztwfoPJb9o5t
	 IoxE4jsxDKxKScs9P/kZLHPy8QTfgydvKS/XuE7bRBu65xeEq22iNUJP/zblYNeDnH
	 nvIDM0arEVZI41qvYRy4+OpYP/w4UVZzxGcmqddc=
Date: Sun, 27 Dec 2026 23:02:03 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: willy@infradead.org, nickolai@csail.mit.edu,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xarray: clear the parent slot before freeing the node
Message-Id: <20261227230203.c305e09df7eeb349dfe45552@linux-foundation.org>
In-Reply-To: <20261228063013.1878730-1-malhyuk97@gmail.com>
References: <20261228060024.1838944-1-malhyuk97@gmail.com>
	<20261228063013.1878730-1-malhyuk97@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 15:30:13 +0900 "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com> wrote:

> Hi Andrew,
> 
> Thank you for writing the test and for the detailed testing on 2/2.
> 
> I read the test in 1/2 and ran it on a79543c10b20 (gcc, with the ASAN
> and UBSAN flags of the suite). I added one printf for the counter:
> 
>   without the fix:     2 linked frees, check_free_unlinked() fails
>   leaf half only:      1, fails
>   root half only:      1, fails
>   with the fix:        0, all tests pass (SHIFT=3 and SHIFT=6)
> 
> For 1/2 and 2/2:
> 
> Tested-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

Thanks.  Me too ;)

Where I ran out of gas was in figuring out the worst-case
userspace-visible runtime effects, which I always want to know when
recommending a cc:stable.

Trusty Sidekick tells me

: This can cause a kernel crash or cause an XArray lookup to return an
: entry belonging to an unrelated XArray, which the caller may then
: interpret as an object of the wrong type.
: 
: A kernel oops has been demonstrated while reading /proc/net/dev
: concurrently with network device removal, using artificial delays and
: controlled reuse of the freed node.  The frequency of occurrence
: under normal workloads is unknown.

Which is rather a no-brainer, even though it's super-hard to hit. 
I'll paste in the above and add the cc:stable.
