Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072797;
	b=gsVeyOkz98EFgGlw8j90J/07bitojYaBGAEbpNf8I2qobiIj+v3YMaxmwvvSwhPoA63P
	 m5Zqq11KbpWK3I3lkgJBFD17et+YbQ8EIWm6uEJJo4lpfITiPna0xYPoK3HiIRkbdIYs4
	 0mdXm5NRavg1djCkSdDKpuSTNzDhae7W89U2rQCWM2Wl8V2A7TwGnKS5DKVqjPuCGjrtR
	 fM+XNTrfz/iXWHkGYiR5muFedQ4DIzb2cD+/Eo+R9xFspSD/u5XIXpIrOVyin7UPBz3kN
	 L6wMOrnN/N7neLWqVGZcYOgOpGcGqM4crrngb0SB+xoWYoyw3MvNOyNXjREidgj6YcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072797;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:X-Envelope-From;
	bh=V2ctxBAxGu5wS6vLn7QpG3ORLh97W96Aeo448uPT924=;
	b=m5G77aoRVQbnVeFeqz7j56ifaQdt1U1lYBeHCWWCUG0bmZQ4mvWXBJeIYCG/RYq/v/Aw
	 rQXZNsfkstlUZARoN7X6ANYsUak4ZoY0MkkYUTZS/b6uZmzWEsCBUz9ZYfGTkUJVrwo68
	 d1VWw0wl07BUmGeF8DcK05ep+SWzYew0o2UqYvogvhRf2rQyJt1nsMTh7thRqtaycKx2I
	 xC3O2Kp58W0phv8wJkufgePB8LzM79LjXCgotlKs7/DmSaJ/4eW5FTNlCP3GsWpegDnrH
	 oB7qdqeDVFao69++SKpoU9lGI44WZB0s4XsBaUZJQq2wraKvThtNNVCB4O3ZBO3kyHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=nXOZ7l+Q;
	arc=none smtp.remote-ip=198.54.127.128
Received: from out-2z4y-a128.jellyfish.systems (out-2z4y-a128.jellyfish.systems [198.54.127.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28454606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 10:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28454606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=nXOZ7l+Q
Received: from [10.18.116.108] (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmjvk0mPjz8sWQ;
	Sat, 12 Dec 2026 10:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797072772;
	bh=V2ctxBAxGu5wS6vLn7QpG3ORLh97W96Aeo448uPT924=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=nXOZ7l+Qgheo5DQQT2zMZmJtXHsB5oXTFkSh1c3njSIGIXxeSIpyxkkriCLMRE3oX
	 vPDhmSqKEhBx+0/ixn4jdRlGIgQmTTX9JqMI7w8SoK00AHdWHIKvzR+PazxiotpLld
	 130A/iJR88V4caUStxDHzPC88WAdXwfAX7510FNZ8cgjX6Fx9jndjlUa9wZb2FtIwB
	 zZ6O45s1pPFQubnkAJEHMBs6VzjV+Lulm+mKOlK3BwR2Lj3QReWTo8bRVuO8f/wXLp
	 3NelWP7YKjTomXxCsH3BPSvD+Gj27PfJ2bFyv8r/PQFPrkxTf1orUJXFgoE00HGH2r
	 OmC1MOuCGltLg==
From: Tianyi Chen <hi@tychen.cc>
To: Tal Zussman <tz2294@columbia.edu>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
    Andrew Morton <akpm@linux-foundation.org>, Jens Axboe <axboe@kernel.dk>,
    linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] mm/filemap: only drop dropbehind folios on uncached reads
In-Reply-To: <20261120-filemap-dropbehind-read-v1-1-a373ac3fd993@columbia.edu>
References: <20261120-filemap-dropbehind-read-v1-1-a373ac3fd993@columbia.edu>
Date: Sat, 12 Dec 2026 19:52:47 +0900
Message-ID: <179707276744.690681.11401831144770021602@tychen.cc>
X-Envelope-From: hi@tychen.cc
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

Hi Tal,

I reran my reproducer on v7.4-rc6 with ext4. A plain pread() of
the first page prefetched past the 64 KiB RWF_DONTCACHE read
evicted it in all five runs without the patch and kept it cached
in all five with the patch.

With RWF_DONTCACHE on the second read too, the page was still
dropped on both kernels. I didn't test concurrent writes or writeback.

Tested-by: Tianyi Chen <hi@tychen.cc>

Thanks,
Tianyi
