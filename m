Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.54.11.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001450;
	b=zMnxFLw1cppbIqAc4KRx1Jnzf9qSGllHJ8alolUXrFry2MGPVw2bUFPcC0F23haC845F
	 1Ro82zQ2truI5U07nTMvyuzyV7rIap+s/2aZ1ZULTSx74SvrY0c+3o9kKWAKGCo2Ut1zZ
	 Erl17XwfUEMq0/TOgWYxb2omnSBjNJ401bqTPh70ESvcuhOzKbn9YifdrXlxNw8n6UqL6
	 8f/CaOBTGZF7BHxPUxN2iG69JLghMuCTvU4LsgjTXQJeDxI+eR9L3vjWlhD8ZZRiTDZXt
	 0t1rsXyOcJprfZzdxZFtg93PFKLJ+hw3TVVRia+7XFKTFJ7wAVLUjfKYOcFJO2vVxbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001450;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=DX9Pz0EChdbGQnPcf5Di0GgD9UXLjaEm1itRbGoZGb8=;
	b=5OYrGggaRojeVaUce2jdWQWKorDXgYUauOROJTwdjGLvBn0IWg8pTIOhy6rgOYvY6tZP
	 un2lZTj+WPxjrkpyTxWGCS3VFmgGE3OJuwGTX42yi5uOWHXUlncJhxUu+l2A1kuEbfKNm
	 pU/dYY5i5uQ8gbVmj2UKDAK71o0oU7ehQ+fvxDx6tInBS0GCHk6VaRXbYzcW+kcLsS2XX
	 ho25NuRHHYr8AzjeQvruV+Dn2NZL1VXX0k1hZXNV8MRMSGx13emw45T76s8Xw40jFyJCC
	 2e2JHE7/izQ3m4OxB6/aTeRCK3XKXLVAXgPRd9KRqNkGmfE2XxrM9eO2z5vKxvncyuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inf.ufrgs.br;
	spf=pass smtp.mailfrom=inf.ufrgs.br;
	dkim=pass header.d=inf.ufrgs.br header.i=@inf.ufrgs.br header.a=rsa-sha256 header.s=dkim2026 header.b=ai5svrFS;
	arc=none smtp.remote-ip=143.54.11.23
Received: from smtp.inf.ufrgs.br (smtp.inf.ufrgs.br [143.54.11.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7F3606A325;
	Mon, 30 Nov 2026 01:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inf.ufrgs.br
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inf.ufrgs.br
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=inf.ufrgs.br header.i=@inf.ufrgs.br header.a=rsa-sha256 header.s=dkim2026 header.b=ai5svrFS
Received: from DESKTOP-PJTTJ93.localdomain (unknown [189.6.233.4])
	by smtp.inf.ufrgs.br (Postfix) with ESMTPSA id 551AD12030F;
	Sun, 29 Nov 2026 22:17:26 -0300 (-03)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inf.ufrgs.br;
	s=dkim2026; t=1796001446;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=DX9Pz0EChdbGQnPcf5Di0GgD9UXLjaEm1itRbGoZGb8=;
	b=ai5svrFShj0GOHueVtyFFApspRr71R6ohDxhXzCOH98qtaSVK0Qp/0GdtGxO6UfXuoItIc
	zcYo0qRy2Gc+g3JefOyp3vuDMGK3FXhLNOQdpnxt7VUNzmB8DD148nigw6pw2h87ZcBX8F
	Mtt11p6YvGRBdmsKVAD1bFikLQRefJRQDZPXPysOnp/438+gnfizcB6H3QqJssWrowzFE/
	nLOc+o24CF/CWiyKJ+PNskO5Slrs9WeVf4KFU0LEwHsG3zUAqB4RXbgyF+AnMeKElHjm1H
	htaNhRBgXUQA2jEdTUNbGaomNi2rlPcgz3wrj2PvO3FeV8L2u3eTZkTXZTVREQ==
Date: Sun, 29 Nov 2026 22:17:22 -0300
From: Matheus Alves de Almeida <matheus.aalmeida@inf.ufrgs.br>
To: Christoph Hellwig <hch@lst.de>
Cc: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-fsdevel@vger.kernel.org, brauner@kernel.org, djwong@kernel.org, 
	linux-kernel@vger.kernel.org, Viacheslav Dubeyko <slava@dubeyko.com>
Subject: Re: [RFC PATCH v2 3/8] fat: add iomap direct I/O support
Message-ID: <awzJv9ywOazyCk5w@DESKTOP-PJTTJ93.localdomain>
References: <20261118020150.1023865-1-matheus.aalmeida@inf.ufrgs.br>
 <20261118020150.1023865-4-matheus.aalmeida@inf.ufrgs.br>
 <20261120182947.GA2339@lst.de>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120182947.GA2339@lst.de>

On Fri, Nov 20, 2026 at 07:29:47PM +0100, Christoph Hellwig wrote:
>On Tue, Nov 17, 2026 at 11:01:43PM -0300, Matheus Alves de Almeida wrote:
>> +{
>> +	struct inode *inode = file_inode(iocb->ki_filp);
>> +	ssize_t ret;
>> +
>> +	if ((iocb->ki_flags & IOCB_DIRECT) == 0)
>> +		return generic_file_read_iter(iocb, iter);
>
>Does fat never cause a fallback to buffered I/O?
>

Reads don't need one, as everything below i_size is mapped.
Writes do fall back using direct_write_fallback(), though.

>> +	/* Wait under the inode lock for size updates and partial-block zeroing. */
>
>Overly long line.
>

Will fix, thanks.

>> +	if (iocb->ki_pos + iov_iter_count(iter) > i_size_read(inode) ||
>> +	    !IS_ALIGNED(iocb->ki_pos | iov_iter_alignment(iter),
>> +			i_blocksize(inode)))
>> +		dio_flags |= IOMAP_DIO_FORCE_WAIT;
>
>Explain why the wait is fored please.
>

Extending writes have to finish under the inode lock, because
->end_io() updates i_size without taking any lock. Unaligned writes
ending at or past EOF also need to wait, so iomap's zeroing of the rest
of the EOF block can't race with a later write.

Looking at it again, changing the first check to >= covers both cases,
so I'll drop the alignment check in the next version.

>> +static int fat_dio_write_end_io(struct kiocb *iocb, ssize_t size, int error,
>> +				unsigned int flags)
>> +{
>> +	struct inode *inode = file_inode(iocb->ki_filp);
>> +
>> +	if (error)
>> +		return error;
>> +
>> +	if (size && i_size_read(inode) < iocb->ki_pos + size) {
>> +		i_size_write(inode, iocb->ki_pos + size);
>> +		mark_inode_dirty(inode);
>> +	}
>> +
>> +	return 0;
>
>And just as a I comment on the hfsplus thread, this really should be
>the default in iomap if no need_io is provided.  Please coordinate
>with Slava so that we get this into iomap first and then rebase both
>series on top.
>

This callback is temporary and gets removed later alongside
->mmu_private.

I will drop the use of ->end_io() from this patch and make it fall back
to buffered I/O in the case the callback would handle. 

Thanks,
Matheus
