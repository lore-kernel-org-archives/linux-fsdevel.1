Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652037;
	b=Eq8fmFAPWPRlketjIIIckIdckBZT+YaNCGdH9kk9ukZK/ozX8cR+7Nt0XxMUldTziaJz
	 LZVjQoXm/LJGGAkMypPqWE6rGN6LQ8UhBSUsvnymYK50afbMp9SkXgsj13r1aAu9un1jV
	 vHCw7YG1UDYaBoNti/Kk+FRDfN/hDOPE3VN1Z6qk6qnaTi61WfidkDpJ4L0hENj3FvLwV
	 3RPyhG6xYADGIxdA34qunM7rG6Jqzb9kIlVUBzTP9rUgrkS5o/a7hgAs5BQhCDBaproL0
	 ZCsuzzZQcYJsczz1e9+3KWHcj/ujC+keZyEWDh5SMfvNGjkpRqCIWYxEfVcE89AgUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652037;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3xZjaZFyN4JcVrQZIKlPCte+kkXqkC+1inVymlfoTo8=;
	b=oEGd0Ej9Sd81ISLzFr6OJhTK0RRYOaPZSV4pFKLGhivbcXJJGdJUR5/Rwgii4BLmqoun
	 zFK6lVn/bN2K4v5Z22K5rb3AgFQ6LXpyw+IsWMx/qVTUcpIbomzohNPb2/Vt50IHz0ccc
	 1/dc/WXwWj49bgg3BL7XGjm08OxWdo9mJMjsw5GsduNi4esrspyRwuqd4y/eX+Ora+B+/
	 IpFojtF5KDOTqfbMi81LVtO9wdn+lEpFKyuRYkmGegf2rMvPrvfuQoeqpKfo9kUnHjcA5
	 FqqeFO+W5E5WYgYhFDoWdV3GbztzJJRMaf1VaIN8EIcbmDGx5R5IL8DQ4k4/4AuB8fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzDg0T30;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3BB606A683;
	Wed, 30 Dec 2026 17:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzDg0T30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71EF01F000C2;
	Wed, 30 Dec 2026 17:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652037;
	bh=3xZjaZFyN4JcVrQZIKlPCte+kkXqkC+1inVymlfoTo8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MzDg0T30Xbnd7JHqHXy3y0pJ8k1wkzIH9Poeqsf62NbvYD4WF9nqJ6FWTniMo5orE
	 xYia8pWY5wsVUz5+xn/nIEvXC/BO7XJ00l8hHzY99Jh4lPArSYMxxX+1ipIo9adbjB
	 qci8OJCf+naiynu/d3b7gmAlFRqTdUu5NDZlfZ/aLzWyo5Eu2FjrT+qgF7/w/dsheY
	 CHguEb2m8oD5NsCrYOXCzLUtjAR/4tDfgRprTOG08cSQ5rWjNAy9A9sl159Xy7pUwv
	 FXtoLi/o7eaMAZVCC6TwWZCkw3KI7SqXa4XpbrmdlH5nUCU+UuSJafJW8oP+T+MEQr
	 NlL++4GqagHxA==
Date: Wed, 30 Dec 2026 18:33:50 +0100
From: Christian Brauner <brauner@kernel.org>
To: Ng Tian Xun <luckilystar08@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, axboe@kernel.dk, 
	viro@zeniv.linux.org.uk, jack@suse.cz, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: Re: [PATCH] eventfd: Preserve batched vectored writes
Message-ID: <20261230-unentbehrlich-salbe-endrunde-a4f6a727b116@brauner>
References: <20261222033709.28786-1-luckilystar08@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222033709.28786-1-luckilystar08@gmail.com>

On Tue, Dec 22, 2026 at 11:37:09AM +0800, Ng Tian Xun wrote:
> From: Ng Tian Xun <tianxun.ng@bytedance.com>
> 
> Before the write_iter conversion, writev() submitted each iovec
> separately to eventfd_write(). Two eight-byte entries therefore
> updated the counter twice. The iter callback instead requires eight
> bytes across the entire vector, rejecting previously valid batches
> before changing the counter. For example, entries of 2 and 3 now
> return -EINVAL instead of writing 16 bytes and leaving a counter of 5.
> 
> For larger userspace vectors, process complete eight-byte segments
> and return any progress if a later segment fails. Skip empty segments
> after a complete write, as the VFS fallback did. Keep support for a
> single eight-byte value split across segments and retain NOWAIT
> handling. Revert the iterator only for the value that was not written.
> 
> Add selftests for complete and partial batches and for a split value.
> The patched kernel passes both tests on x86-64 and arm64. The stock
> kernel fails the batch test, and the pre-conversion control fails
> the split test.
> 
> Fixes: 6f4eb6962bef ("eventfd: convert write to write_iter")
> Signed-off-by: Ng Tian Xun <tianxun.ng@bytedance.com>
> ---

Sashiko complained but please also resend and split semantic changes
from selftests.

Thanks!
