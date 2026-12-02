Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210639;
	b=5cY0aOii4wKcBt6PUkBfgBgfREMiphewvtJ3l0eC0FpBL/n9lDyHY7a6Mpc6ubT13cF4
	 ec+awpRNHNo3qYCa8v0T1GfaiU9H1Y0Xcx3Tu7yeWB0Za0hPdR1dtOmb4T7EqijyFI/86
	 wPoi+9jYZ52AdOkP4nPKNglzCPUc8WVsxzgGDAkv3BlRjXUBrEX5boU19DtSQh9Px2CkX
	 0mcEd6pktASr47p4Jljy7lOh7Z6F92Ys4c2bG6k367fYaoVRzL2T05DurHn6bM3wDswav
	 exSPzlNHhqMTH5sTge8Po/9pvGPTdkmnxb5ePuxVY410geppka22gz40zQW/lKZ+PVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210639;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NjVI2ke+bXvNtZFfYS2LyhKKwy0iTo12zvjzcWjo7iw=;
	b=kDKpabxylj6lrnKcRs9fQn4B6AFub9oL+HJIKGfVorccdbKywrBYeFfMjIr8nZzx6vE1
	 ytp++3wd2hCVbsLkM4/ztWglOJ+ylIhC9O/1SZDxzeaFbWUE3NfgPEuFhhxSmBW8BCxpy
	 3XRfBNmSJ9mFEi+udd3MF66GyTAfrFNzEwyaw7sZ6mJPUDfeFG+JGk3cwoY+zGmRypWTP
	 4YfOeXdqyQLooNBBT8NTZQ05RPSSKaccmvEnaJekAKwN7M5vXqz6oc12TK7Dxh3HgfPGj
	 GPEAmVmp5Zx7Egl6M4c2vx32DIBonoe0kp3y6gb6PNNkWckgEPZdOFrtG0kCZhilClw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2ZjiqCN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F22C606A322
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 11:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2ZjiqCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97DA31F000C1;
	Wed,  2 Dec 2026 11:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210638;
	bh=NjVI2ke+bXvNtZFfYS2LyhKKwy0iTo12zvjzcWjo7iw=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=e2ZjiqCNH8KfJWRtXzzRsZxTmR1ba71lsjKJ1soSSiF/2+NKL2a/F/AZ2Y8QfEhv8
	 9Rzh/zpwIv0mE/m4NlzwNsxv46M8aicPtJPj6DdQCiMlgiSZV1SRqyXn7Tvzl0q1kx
	 K3J3J432o5CGcLGvqRvxrULK8YcGMtK/POFUsda7V5aWBLd/IVbg8FthistknG8oTK
	 CQvGkROniMWgXDpLm7ThbTWXt1ljY4OCKjtldPoEkBQaS3xUaW0De4Uf6qbePofAAg
	 vWyXvcNE2i2bX7jk49JLnXgihqst9I53flBRd1tYc0r+tMBUhoQbyKts/QDN+3gjz9
	 HXEs4JaLE6jhA==
Message-ID: <407b3c89-7dff-4a3a-b2a0-ea6f70c5be5c@kernel.org>
Date: Wed, 2 Dec 2026 19:23:56 +0800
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
Cc: chao@kernel.org, linux-erofs@lists.ozlabs.org,
 linux-fsdevel@vger.kernel.org, shengyong1@xiaomi.com,
 yangyongpeng@xiaomi.com, qiwenjie@xiaomi.com
Subject: Re: [PATCH] erofs: enable buffered RWF_DONTCACHE reads
To: Wenjie Qi <qwjhust@gmail.com>, xiang@kernel.org
References: <b168501806b41e3f0be15efec4b54b371d8dd4e1.1795059802.git.qiwenjie@xiaomi.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <b168501806b41e3f0be15efec4b54b371d8dd4e1.1795059802.git.qiwenjie@xiaomi.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/19/26 11:52, Wenjie Qi wrote:
> From: Wenjie Qi <qiwenjie@xiaomi.com>
> 
> EROFS uses filemap_read() for buffered reads, including the inode-sharing
> path, which preserves request flags when cloning the kiocb.
> 
> Advertise FOP_DONTCACHE in both file operation tables so preadv2() callers
> can request that newly instantiated file-cache folios be dropped after
> consumption. This is useful for one-pass reads that need not retain data
> in the page cache.
> 
> For compressed reads, retain trailing readmore and propagate dropbehind
> to the single-folio neighbor lookup. Readahead expansion already marks
> new folios through readahead_control. Suppress prefix readmore so it
> cannot refill pages already consumed and evicted. Ordinary readmore is
> unchanged.
> 
> Tested sequential reads of 1-GiB files with 1-MiB requests on NVMe-backed
> LZ4 and Zstd EROFS images in x86-64 QEMU/KVM with two vCPUs and 2 GiB RAM.
> Each reader ran with memory.max=255852544 (244 MiB) and
> memory.swap.max=0. Normal and dontcache ran in ten paired rounds per
> layout, alternating their order and using a fresh guest for each run.
> 
> Results are arithmetic means of ten runs. Memory values average the
> run-level time-weighted memory.current means. Percentage changes are
> relative to normal reads:
> 
>                     MiB/s                  Mean memory, MiB
>  Layout   normal/dontcache  change    normal/dontcache  change
>  LZ4      2513.57/6350.61  +152.65%      169.53/17.39   -89.74%
>  Zstd     2535.57/4066.49   +60.38%      179.01/18.17   -89.85%
> 
> In this test, dontcache reduced average cgroup memory by about 90%,
> left no consumed file pages resident and recorded no memcg reclaim
> scans or steals. Both layouts were faster in all ten pairs. This
> offers a smaller cache footprint for one-pass reads on memory-constrained
> systems.
> 
> Signed-off-by: Wenjie Qi <qiwenjie@xiaomi.com>
> Signed-off-by: Sheng Yong <shengyong1@xiaomi.com>
> Reviewed-by: Yongpeng Yang <yangyongpeng@xiaomi.com>
Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
