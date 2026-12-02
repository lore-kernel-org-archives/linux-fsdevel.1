Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196010;
	b=MbC6WN6KLFh1egqt0so9/ggNkNF3k1iL+w2GDDZz07F6FoagtuR7QwB0to178g59/dr7
	 1RV4EknsNkbyTeP2hc845NsrSKx0dZ+BPDQ94XNChX8SHrmMCRwvQ00Rgtjmwppklr+hn
	 x3r/mFiBK88PTKAh5l1K2x9FojV9XP/7UFBYJJcDncboCf3WmpusKMFdbV3dsgxECD0JO
	 mNISbDBJB+2rDXWrGErAvIKHNg8wl0ClV7R6RmaXroLC/cn3TaQL80g0Jnv/rl8hVtGAF
	 e7m+WspRIWxKzWquCD37hyUmwsjHla/5hvRtDCa8crLBPILzvpkmoz/9xulbh6goS6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196010;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6uX0v97b6Fgu5FF0hKOCXSeJjjlqqVLmVE3LBXoCV2s=;
	b=Me9B27nrDr0NryvxGQ2SIcyxjAuJWPQhyrGc5WLigEfj4bTRv8g//wmgCJuJ246m0kzq
	 VJsPpGp1nXGpjG7Qfj3wNJVZTc7ZUH9lG/4jCZ1PfcnlmmwDbhznUWAQCbGgkO89Fb8Nq
	 geu62CWAl/ip2eEd7iRUpmXwmZFkTQyUTlUBpqLBVIxUkLQikE9NisUWRPo2KY47tb3R1
	 2+8mNDKHh33+Y4TZm6BcCMcTCoRd2vpLza5WxyxXx/CBkx99/cAnja/ODdDptzH48My+r
	 fnyBVCC6OzOHwi4T4cyVN9BVpcL4LQ1pv6qhCCrnzwTss9mualdyoGoEXzq5CoWl4OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G7XvB2n/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D74606A336
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 07:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7XvB2n/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9AD41F000C1;
	Wed,  2 Dec 2026 07:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196009;
	bh=6uX0v97b6Fgu5FF0hKOCXSeJjjlqqVLmVE3LBXoCV2s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=G7XvB2n/iKGCxDeAwt/EroD96SJCEKMDbJjsC+OBuN1XWcJ53rGFXV2u6u6HA+jEC
	 fB7keclWG8VblA6+3lvX6dxZhskQkS0xRyCOMqUBEHMFA6GH6U0wOq2REBizLz326D
	 GQCZYWCXRb8pg0pJ/yVqpkzyc/I2NLYEtzrVGKmIZIJupgrstvFZm0VNJJ6/FruuWO
	 W9TjKfrZkixSpyLuL4Fq3MzKMaDs0ufxpnh20XA5zQAbGXGFdFWxktpqNhpJlvhCOC
	 fvzKt2oJ/Tfqk0LQ+jiSu9nFxzPOgLdRlzObxC4Uf7azwyp0+YKyPa/W8xOuQ6FZkH
	 KVg4+LHyJedFQ==
Message-ID: <029bf8a2-7029-489f-aa2c-ff29f9362d46@kernel.org>
Date: Wed, 2 Dec 2026 16:20:07 +0900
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
Subject: Re: [PATCH] zonefs: set filesystem UUID in super block
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: Naohiro Aota <naohiro.aota@wdc.com>, linux-fsdevel@vger.kernel.org
References: <20261130082529.1275508-1-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261130082529.1275508-1-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 17:25, Johannes Thumshirn wrote:
> Zonefs has a UUID in its on-disk super-block, but it doesn't set this
> filesystem UUID in the VFS super-block, so FS_IOC_GETFSUUID, which is
> handled at the VFS layer not inside zonefs, does not know about the
> filesystem's UUID.
> 
> Set the filesystem's UUID in 'struct super_block' as well, so
> FS_IOC_GETFSUUID will see it and pass it to the user.
> 
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

Applied to for-7.5. Thanks!


-- 
Damien Le Moal
Western Digital Research
