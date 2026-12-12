Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097216;
	b=fvX6s9hpbPQI/lF2g76hMnZLpfFaLjwsPQhXRS8Wj7U2TejQ2HkUkNEEeWkFMPc5vARF
	 kgqVdu61q4/Ubr3FKs8hkC6AYB4nON9UNZE4QlF4NvoNVX5tGj+3LIwJFhmrvspj8Jijt
	 CLueHDtscmttqNXDln1F7iwQVINiyvvzOadOiiOk40VPIM31MAFglr8J0MAZTWuF8Sna0
	 GN2GI+ITliTtO3XcxeFqQWPfl1yUiO32vO2QLujMFq9F7V/nS1ZKiKpL0wW9yOjS0JIys
	 3dV3SxxVbygHGiArFNG7PwkKp14QymVE/x9yofhDDkQfmAZU08RaRwb8nWfxBcrd1BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097216;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=2/etqHdZPyxHD1jU+zmfqKtRajqhUgNEVFyugSq1RGE=;
	b=gBqRREQyxE8+fDT+phCpesQFi1QvZS36ONLVIafvuIk6CK/ndoRy1qzNj/iSok3e2i9z
	 RaV5kTBFaldhOn/ajRIdGfzgmzXElh1sxUF7O5f4c1urNxNjuHkD3O5xz+/oCE8WOZLIo
	 ncDw+8SOQFJlrsTdvJvOkn5lVfDERquX8K2W0hgxdD8gmDu0C1Xu1lT7y+02j3IktczPd
	 7m7J8J4KOv1cClZR5hXhOz1BZsTvyCZ0m72Lptxign1FxoKutam78r9d+1cIpmRPnWMll
	 LvTO99OAVXaK5mvtcK2wDwmnakD/2l5S10jaqhtCBrBBumhG0kP8ns/nefCMHkhM7sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=K7jFIbVO;
	arc=none smtp.remote-ip=104.207.68.14
Received: from out-93wp-a14.jellyfish.systems (out-93wp-a14.jellyfish.systems [104.207.68.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BDE606A31D
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 17:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7BDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=K7jFIbVO
Received: from [10.18.116.108] (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmtxK6zqpz8sWP;
	Sat, 12 Dec 2026 17:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797097192;
	bh=2/etqHdZPyxHD1jU+zmfqKtRajqhUgNEVFyugSq1RGE=;
	h=From:To:Cc:Subject:Date:From;
	b=K7jFIbVONVXAIExl0uWFW3osWWMDkeu5CT+3dUJun94OpUodo7C880nWhYAnYF49f
	 lzxgLZ9q7pVtu5jCneAhAegFZ1hJVE80PKPS8XPCbZjETr8lAEIyF6aACsK5uGE7RO
	 jYtCE/mAf7tohafLSEGxoAyRP1lVp+L+DoVw2kDLZNGYOpwns0ZFaV4yYWrA29wjCh
	 Dgh9CNvqpJQtfS/FEqLDwJ6e6+/KVCCdHKaU3EolTSTVhxWSiTjq4oqfOziOAqhwX3
	 Y9YvJwEx0VyWzBBn1N3t1WpOCAsc0wJd0bX3UrFQpaJsSAyIJWEegh1EBIllt4m7vc
	 8f3Wx7P4Hm3rQ==
From: Tianyi Chen <hi@tychen.cc>
To: Kiryl Shutsemau <kas@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
    linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
    linux-mm@kvack.org, hi@tychen.cc
Subject: iomap: testing XFS writeback with one mapped page per folio
Date: Sun, 13 Dec 2026 02:39:31 +0900
Message-ID: <179709717144.803298.3583276321057894681@tychen.cc>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

Hi Kiryl,

I tried a variation on your XFS test [1]. Even when I mapped just
the 4 KiB page I was going to touch, a one-byte store still led to
256 KiB of writeback per folio.

On v7.4-rc6 (x86-64, 4 KiB XFS blocks), I overwrote one byte in
each of 224 folios and called fdatasync(). The file data written
was the same across three boots:

    pwrite()                         896 KiB
    MAP_SHARED, one 56 MiB VMA        56 MiB
    MAP_SHARED, 224 x 4 KiB VMAs      56 MiB

I warmed each file with sequential reads (256 KiB readahead) and
checked that all 224 folios were order 6. Both mmap cases used
MADV_NOHUGEPAGE. I matched block_rq_complete events to the file's
extents with FIEMAP.

With per-page ->page_mkwrite() [2], would you expect both mmap
cases to get down to 896 KiB, or only the one where the adjacent
pages can't be mapped writable?

Thanks,
Tianyi

[1] https://lore.kernel.org/r/20260903182943.662461-1-kirill@shutemov.name/
[2] https://lore.kernel.org/r/auCqlqe97AMeqKHY@thinkstation/
