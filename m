Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945276;
	b=kKtg+Hy99WjQ1miuh1rVCdLmqYIFRqGKuCo/y3Qy2tPWNxYA498zwbwyL6Fw7WhpVdDE
	 4kGvxNzGwW5BpYezN/cre5vzScCBvVQPI3eIqtGtkisG8gamYn7FG1uwpxmElNJEh0HR8
	 bNkmb9T0GU+/Yh7BM9N95VMrHR2G5vvugmdZoGG2+l34ZYOCfmL5bKxHNGWQxB+/3T9w3
	 +TB11yht+KaVa2nBbQjI6FHPl8v5zJMDxKB1hAcUla2wM0zVIDAFmq7oNXHHWrW8JSuux
	 V2BULloAEvzwBMwcsGUrRRGYQa+/yaG51wKIJqHLmyCbLPV8oXppSpFYqbtU0WkoGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945276;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2tqmJTJuD0wrSo05ZR1Kmv3jyNTV1DTqx5Nzx40rMGI=;
	b=V1E430ACwywV6RiIIVUimXf+cdkTGg2ygaRaKNi9+uw9PNDDVnGQPTO8ysuujujMU6Qr
	 +2u8UO0TjxyTF9TGMyV+OGk4Ug9w/vrdnF8fY4YQbBcT6uYwVlxuLLO7iZnj9MI6KCvG4
	 EQkKHtDrXdAy2gAs6hDyrgSJfukYalGcM1BYnhBUszwAWSJUlERQBsQMYHIlUDMr+5RQx
	 jvydVQgmYwC8Psw3CJZkG99aOxr4/mm2SR1LLSWD65Zn9Deyd2hgvmfyGrdRbULMcH8Dp
	 uscJDvXfH+/ggqJhTyQUqDf16LTJcYK/Zmd1dCUN6U+B8+H+vo/7pCTRUVxtlVhOEQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=91.218.175.54
Received: from mta0.migadu.com (out-54.mta0.migadu.com [91.218.175.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA961606A327
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 23:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA961606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zQYySqKDCMzYhy5b34UHwyEaKPo5W2y7FYgjsn3HBRI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796945268; v=1; x=1797550068;
 b=WWy0iSTe0/K4oNjZGOxhmVpopCVPkYXlZC7QQEOyyTZOpXClNDEu+k5Q1BFp8PJHiSC4blsa
 8kSF/BXeF/Vl6vsf8o6h9hDNSvd+J3V/mrZjFa4TDsLNe6ypLnXrczZJrSo+aRYgR8/CgFsp5uf
 YVXe0m/PykL/sf18EQdWqZG8=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3731109a462fc978;
	Thu, 10 Dec 2026 23:27:48 +0000
X-Mizu-Trace-ID: 3731109a462fc978
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 15:27:47 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Tejun Heo <tj@kernel.org>, Ian Kent <raven@themaw.net>, 
	Jori Koolstra <jkoolstra@xs4all.nl>, "T . J . Mercier" <tjmercier@google.com>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] kernfs: list directories without kernfs_rwsem
Message-ID: <axsySyCctqaVEBf2@linux.dev>
References: <20261204211034.3436390-1-shakeel.butt@linux.dev>
 <20261205010131.9a59b80224e5d8a74936c141@linux-foundation.org>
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
In-Reply-To: <20261205010131.9a59b80224e5d8a74936c141@linux-foundation.org>

On Sat, Dec 05, 2026 at 01:01:31AM -0800, Andrew Morton wrote:
> On Fri,  4 Dec 2026 13:10:29 -0800 Shakeel Butt <shakeel.butt@linux.dev> wrote:
> 

[...]

> For this series, thumbs up on A/B functionality/correctness testing:

Thanks for the testing.

[...]
 
> Not faster:
> 
> : On a stable cgroup directory with 2,048 children and one reader, the
> : three-patch kernel fell from 3,457 to 2,797 listings/s with a 128-byte
> : getdents64 buffer, a 19% loss.  With a 32 KiB buffer it fell from 6,090
> : to 5,025 listings/s, a 17% loss.  The earlier 4,096-child A/B run also
> : found a 19-23% slowdown.
> : 
> : The larger regression was in /sys/class/net with 1,001 devices hidden
> : in other namespaces.  With one reader and a 32 KiB buffer, throughput
> : fell from 85,008 to 24,595 listings/s, a 71% loss.  Across 1, 8, 32 and
> : 64 readers and both buffer sizes, B was 56-71% slower than A.  This is
> : consistent with the new walk searching the rbtree again for each hidden
> : entry.

It took sometime but I was able to reproduce this. I have to disable security
mitigations to reproduce this. Somehow the SRSO return thunk was slowing down
the previous code much more. I will fix in v2.

Shakeel
