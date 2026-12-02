Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203236;
	b=GYqfEoMbYTMojyln91cNa0PSe7dy8njG4ukpd1Vlq/UzlbNv7YODwNgqet3SYB3Mb2BC
	 N5ehXy8QqbdB0cPJOLccmSLbYMGM1FwjPtsI7nY9iljEZROqv9r0T3k9kGEWY+cY5pm/i
	 f6SPpki7YvzTRBUVzDFmK6CnM8b1RP6OZWGrs4DrpTUpb1+25lQUlJpCATiDwuJFmB3cT
	 qLD8S5XId2C9/x8xtMXj7GThyHNDsstGAJCeRxGvp9mjOToy+VWzp4U5dFJJo4OZ1ESL4
	 DDocl7+i58OSmWcizRwbyKr4eStlBpu2OVyTZrsXrg9zLDlSVuQ6iOTIwJZE3taCWbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203236;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GpBa6qz/Q4KwydSVgLsArbR3s6xQogldhweZQMoJ/y4=;
	b=Na1TgJTN05zs+uvUXalWhKxcPlDbu3vKJ6VctxPLz/Bz3LK9uSg7lItzmWZGtf5FcVOM
	 ouZ8Ce7j47rFJpOFiuw8EUsW4rdLjIax40M9ppZ9iijV4eYPiKK4CVVgjYUjcpYo7bhyn
	 /D2JXORj7JqXL3EjMqerfA75PUKSQsRPXZzJmxJSwN0KMsP8HZZ/jTZwhzydQC+JCPJyA
	 x9xs83sBri/KajNAVxwu+9fyHxP7iill1WZUB8lj09n/Ags97jpCyH1a7eZxsIvxp7Sj+
	 jfeQIsCIgB9/zfnWL54AY9qIfv9E3E2ph0n7DVHq2xSUUTbaQ1M4m+PDa2O0BuHxe5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SVpKDacS;
	arc=none smtp.remote-ip=95.215.58.138
Received: from mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8633606A33C
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 09:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8633606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SVpKDacS
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hDJEFcI0u0IQOsfJ/cCAnAc7tVaES5EXB/lXQfGKTBI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796203233; v=1; x=1796808033;
 b=SVpKDacSBGrkr3IyGU2bkEQr+ymlhnjaqHG78lGRPaKLu0wPPUvZqbVIk+pqe5O4Ix5nLlAv
 Gek1wIVGf469EJ7kKQikoVIgUZmEvl5QAvp4S2/f/sSmhSPNM+Wxx3Ejr1KIEvdpYL/ZRa79RwN
 b+Gk89Jh2UwHa758yzaD9XfE=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 264c7c6c2b7dd311;
	Wed, 02 Dec 2026 09:20:30 +0000
X-Mizu-Trace-ID: 264c7c6c2b7dd311
X-Migadu-Flow: FLOW_OUT
Message-ID: <903f1523-bfa3-4cbd-9b46-9e4f7cd153e4@linux.dev>
Date: Wed, 2 Dec 2026 09:20:26 +0000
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
Subject: Re: [PATCH] iomap: disable I/O polling when direct I/O must wait
To: Christoph Hellwig <hch@lst.de>, Fengnan <changfengnan@bytedance.com>
Cc: Christian Brauner <brauner@kernel.org>,
 "Darrick J . Wong" <djwong@kernel.org>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
 tom.leiming@gmail.com
References: <20261201034922.203226-1-changfengnan@bytedance.com>
 <20261201-dagegen-dorthin-feinschliff-8edb53131611@brauner>
 <0afaa2fd-95d8-4b83-b863-bce2cc267ac4@bytedance.com>
 <84dd8106-5b90-4245-a44c-59375382e54f@bytedance.com>
 <20261202082008.GA5166@lst.de>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261202082008.GA5166@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 08:20, Christoph Hellwig wrote:
>   	bio->bi_end_io = iomap_dio_bio_end_io;
>   
> @@ -368,15 +361,26 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
>   				bdev_dma_alignment(bio->bi_bdev), alignment - 1);
>   	if (unlikely(ret))
>   		goto out_put_bio;
> -	ret = bio->bi_iter.bi_size;
>   
> -	/*
> -	 * An atomic write bio must cover the complete length.  If it doesn't,
> -	 * error out.
> -	 */
> -	if ((op & REQ_ATOMIC) && WARN_ON_ONCE(ret != iomap_length(iter))) {
> -		ret = -EINVAL;
> -		goto out_bio_release_pages;
> +	if (pos == iocb->ki_pos && bio->bi_iter.bi_size == iomap_length(iter)) {
> +		/*
> +		 * Only async bios can be polled, and polling is only supported
> +		 * for single bio per kiocb.
> +		 */
> +		if ((iocb->ki_flags & IOCB_HIPRI) &&
> +		    !dio->wait_for_completion) {
> +			bio->bi_opf |= REQ_POLLED;
> +			WRITE_ONCE(iocb->private, bio);
> +		}
> +	} else {
> +		/*
> +		 * An atomic write bio must cover the complete length.  If it
> +		 * doesn't, error out.
> +		 */
> +		if (WARN_ON_ONCE(op & REQ_ATOMIC)) {
> +			ret = -EINVAL;
> +			goto out_bio_release_pages;
> +		}

Note that we are still hoping to remove this now-duplicated check:

https://lore.kernel.org/linux-fsdevel/20261107-blkdev-atomic-bounce-v1-2-f66344262096@columbia.edu/

Thanks,
John

>   	}

