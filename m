Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277943;
	b=TXVmwCX8RgdGUA9W9N1IBV4hthQubypa0F02zA224TpNK2kAtsOK+U8/O0gPzniKfH0m
	 s+ii/sLB8jzkzfVx27sEk2cLnTYvYIRrVun+fgl20WyXUqmlbJeKayT/zm2DINX0gxpDG
	 JJBnsnPt0wJJ4/lRI7LRBaXlfE2A4BoF9+MM5M1ieEXrjdl3mH/qSCjdZN/5QTtS41Tzo
	 CV68oTVf7lI6aeC9ybcMu2POeUyFXTs+zeGmiz3eh7Kch2Or9NskvCOx1VrwoEoQh0lsX
	 9PNTNP0is1nOrPCYkJo57O440lG3TrQcr7bbaVmA4x0MIx7uThfNNHpNAk5Ct8K9ooQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d+7BTnT1PuqsxTW9T84tNX14xB3xdCr1yIn+LV6Mc+c=;
	b=WTmhYGCEjdn2ZDkhpLcek0sE8ykSVQ0i9MUSuikOWZTVz38B3jIUvJ3etfEdQGxo6GwQ
	 lSX19PVE6RtZru8czMftuY1xL0+Mf2SfCXfImB8VAZf1Mq5HPDKfBtOGhIDUUb1XLi5aA
	 Rg5GPudNSrJw23uO7U1AsB/BNpSt4nzm8MlBK9qEvRb4phUu4hgiFjGSMOItYaR/i35ke
	 swSdc8Y94Ai/5dWhlQYmqljnQ0plyNii4+zXnyLk6kbXco7MVDS5d4j8FRXMRGPtcDa8g
	 G4r0RNEF+1cU1TZ3yapPdnoaXsLmEHFOnRYrAq9OFaf4aE+SG/BvGPPatcAMTxS3gaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DrcPQA0a;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A564E606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 19:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A564E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DrcPQA0a
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1852000a91.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 11:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797277942; x=1797882742; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+7BTnT1PuqsxTW9T84tNX14xB3xdCr1yIn+LV6Mc+c=;
        b=DrcPQA0a4dExU59z0wcJysoc3hQxQkklk7z1HnsSgPU+mLGJHei5YEiNJs+mcStQVF
         P48gWKZYDam/QZfoLV84NBW3hW3V9L+Jy66nARThet4mYF4c7KFg+IRqHsIHtGfqte6g
         a6sKe4RD2Q8w0F9wVBAbkY8AKhsGMdrCOXAJUY5tRoEsJxLZKflovxjXVAFFeU3wHWiX
         VkfGum0GwD9I9B5xgUpJy5HyhVvq0ND06HzLDNbNsnfIMVG+8I/+p4/DJhFaodb+/9C8
         iNkNpqnVaTn+5qMOa1EB4dJfWNV1c8z7jaqCd4iPGkGGyYACneNhelTrKrF/fnXz1AKO
         Uj5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277942; x=1797882742;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+7BTnT1PuqsxTW9T84tNX14xB3xdCr1yIn+LV6Mc+c=;
        b=q57irobvqy3Y1qNp5bqRcHDtCZueYnUmgLq7G2Hj9oH9Dap1c2/ytLfwx0ABI6SAcB
         2e59r6feox6U9XxUpNtb+dmMFIwVSKnwyHRZ1GKmZZjOpyUhcj+BqxumZO79Yk3EAAZC
         QyhyGw7GQ3zJrj9QhGjOU/p6q8OfaZIdXcfqLIn20wbZK9r2DM3CGvYj4s716gGZkChI
         RFsk6mPiFdgy++V1LNcwSDoR2LpBzzRS6MbFucUUbw4V+exJEEjSQWRcyNkf0J2YFYxC
         v6Ng8bpUW0H7i+qdlbmwK2uiKie0sjyXX7w33pju3s6JWdmakut6sid158m/DyBwkaP6
         I1rg==
X-Forwarded-Encrypted: i=1; AL+hErE1s6InxFU+TkF3XqgP4TmYb0NMPysFIZsHub1PummYh0GMeYmRWWJmAMEw4zg9XIs55jwJq807SvV1ICGs@vger.kernel.org
X-Gm-Message-State: AB4q+uGdwNX2/IQCujiFKM+45OM8z8kKQYwH5pFQ2Lqn5379rQ6BZNwS
	NZiKQ1JLc0pvttvfBFeC6HJ81POJz40hoGUxpJuyXd1ddwL+EjFlruL/mKDSRDaBRUU=
X-Gm-Gg: AZFdTZe2nh3n4ADgnAHHuxsJyvB9fcOrLFArC7MdaX9e6Vf5pZ+2kJiZF+sxFefdG47
	obw4yd/DbOjF1M9+T2egh3tn2wJvjKpfReKEb1ZxCU4y+sOLgyd5gVzT+IpbPVmXIDcD7p+Ji4L
	rsRMe0bYotNM1k7rjhj+GxZZSqMeOq5GT7d4xmBNB/QKvUSY+eCqZGs+LQ7Xwx53JaLgFf4z7Tf
	BuJnDAniJoyIGciqcOaWPOuZtMUTbAmGOPzGQO5zBYVhzAfBxmETAmlOmT9y/KlPt8scSuUIeXX
	Jl3mk+ZPBWCf3cM/yi/S4a90mIk44y+J8xsVObn7ESbKa3ZGtp1bk782ZfK+r+C6xcvHRK1pYyb
	3lkezju3pzVcBqFqRV1AAZm8HVQARBgR5W0AZwGhz1ab9YjU/BmltWIW+PlnDZcpDEOhq5DsXK/
	04rCt+0ZqxpVzOjbISQN8a4B44S9DAiaS3yBoryc0JYRprS30FOIYW/QCKjmgtDcw1GfRC8Eo99
	pQ8Hi14cs9ylvXxFIZ0yGc7z5wziC47oHx2tfDT+dqwUv1hRQeTqwmQjrUuRDw/ZNGAIHhyAcPX
	ILXzBfjJK0fRa71+U9rzcB98QlVfc6HIJFogSXmT6BErSqKeqxjZnDLwmrc+f+lBZD9Jkmx/5b8
	V0wCDvvkpAXPYl4DEyPr9agZnQLIgSjVjTIRePMZdTCiXIVA/
X-Received: by 2002:a17:90b:17c2:b0:3b0:9782:8721 with SMTP id 98e67ed59e1d1-3b8ea026046mr5444027a91.36.1797277941961;
        Mon, 14 Dec 2026 11:52:21 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b47d937sm1467627a91.0.2026.12.14.11.52.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:52:21 -0800 (PST)
Message-ID: <a02209af-3e76-4cd3-b1d4-d4ca177c29dc@kernel.dk>
Date: Mon, 14 Dec 2026 12:52:20 -0700
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 RESEND] fs: shorten I/O that would extend past the
 maximum file offset
To: Matteo Croce <technoboy85@gmail.com>, linux-fsdevel@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>
Cc: Paul Eggert <eggert@cs.ucla.edu>, io-uring@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <20261121003356.290201-1-technoboy85@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261121003356.290201-1-technoboy85@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/21/26 6:37 PM, Matteo Croce wrote:
> rw_verify_area() fails with -EINVAL any read or write where
> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> Such a request should not fail: a read should return the bytes that
> are there up to the maximum offset, or 0 at end of file, and a write
> should write what fits and return a short count.

This doesn't appear to be generated against a current tree, please do
that.

> @@ -918,6 +918,7 @@ static int __io_read(struct io_kiocb *req, struct io_br_sel *sel,
[...]
> +	count = rw_clamp_count(READ, req->file, ppos, req->cqe.res);
> +	if (unlikely(count != req->cqe.res)) {
> +		iov_iter_truncate(&io->iter, count);
> +		iov_iter_save_state(&io->iter, &io->iter_state);
> +		req->cqe.res = count;
> +	}

Looks ok to me, write-side too.

> +static inline size_t rw_clamp_count(int read_write, struct file *file,
> +				    const loff_t *ppos, size_t count)
> +{
> +	u64 pos, max = LLONG_MAX;
> +
> +	if (!ppos || unlikely((ssize_t)count < 0))
> +		return count;
> +
> +	pos = *ppos;
> +	if (unlikely(file->f_op->fop_flags & FOP_UNSIGNED_OFFSET))
> +		max = U64_MAX;

Let's please think about inline and out-of-line and the common/fast
case. Check that first, eg pos >=0 and count <= LLONG_MAX - pos, and
avoid the ->f_op load and FOP_UNSIGNED_OFFSET until it's not the
common/fast case.

-- 
Jens Axboe
