Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339855;
	b=J0FJSl9fmfDFb/9Mgf+lAo5bIk0JA8g+cEfYDeDJ6nmbxaAdQNu/kCVEtAvunLFtuvZl
	 kPte1h/OT2Hj4DBL/sTVnim1x6y3+l952coM3qbvg+cCHklG2g84NadVZV9c4ALSLiqGy
	 xu3OJetWMuGSmuyXu42uEKiZFtmTXJH/j/YjighbfNf3irNYwk8PJNQz3AirGo41zRKRQ
	 WZjLdnHbPOsh75tfv6u9Wom8CLpNTHfYj1TcuGNT1WkcXwHJXW1IXCPVJiFuioMUFIa9m
	 odpphU+Kjm5FasWfSNkVCPGDR7csUJxGAg/b6lHyKdGB93x1h4TqNWpWv7AMLLygCEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339855;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=urKbY9v8Jxjuv/6docVPkgrUjRwUUTwPA7dXFE+qMd0=;
	b=qqkYa4VkABZ27WY/MJidNBg4CTWSNosWH7SYFRJO5MWytK35RAv5/GsHoP1yNcA75A/2
	 b8BVgWRF/zgwYg7z7Ckcqs5CyWN7rXjn5nhDvBCQWUgijTQsxjMkGBESNekxj8iEGD1V+
	 vv2NZLmuYuMEcAYb5iNUMby5Urw/hqyWswQtHg8q+jd3kTxOePg0Bg5m5/bUlosx4dB9E
	 WnlJCmaH64IAH65rOxncj0ywlAIziMshvZPGZtVA5qouI65aThkpPn0SWR5nLY/jwfUY3
	 2UfheD4OjhdECL/yGb9//7zRtaYbNPLdchMxUjQTg5iAxjHsBXFnDYS0C9CSN5c5K6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QswSSscr;
	arc=none smtp.remote-ip=95.215.58.1
Received: from mta1.migadu.com (out-1.mta1.migadu.com [95.215.58.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A781606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 13:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A781606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QswSSscr
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xeQQKuGeZHfcQAXNpzvaonIa2BAyDWKFJDnww+POJ8E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797339851; v=1; x=1797944651;
 b=QswSSscriOyO0R6xJTSs03qoYjW7rfAKVoEVB1iT1T7CKPiEYSs66HSStljgAJgt7NV/KHQl
 Ufwivrfa3F2sLQl+OeQOG/IfWR86er/V2ByCL8QgxIW/RIwUoKALxnMaeqcediXrkAP4UO0n5JW
 L7rDxYVxfUQe0ojR6mJO3Hy0=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 68bf40a72f28cbce;
	Tue, 15 Dec 2026 13:04:11 +0000
X-Mizu-Trace-ID: 68bf40a72f28cbce
X-Migadu-Flow: FLOW_OUT
Message-ID: <1420ab1e-f7aa-4eca-ad47-4cff983aae37@linux.dev>
Date: Tue, 15 Dec 2026 13:04:09 +0000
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
Subject: Re: [PATCH 0/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
To: Christian Brauner <brauner@kernel.org>
Cc: Al Viro <viro@zeniv.linux.org.uk>, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
References: <20261208222408.67218-1-usama.arif@linux.dev>
 <20261215-auspacken-wenden-teppich-bc6ae50a2770@brauner>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261215-auspacken-wenden-teppich-bc6ae50a2770@brauner>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 15/12/2026 04:30, Christian Brauner wrote:
> On Tue, Dec 08, 2026 at 02:23:31PM -0800, Usama Arif wrote:
>> Patch 1 fixes xt_hashlimit, whose ->show() fails reads with EPERM
>> instead of letting the buffer grow once a hash bucket prints more than
>> the first buffer.  That already happens at 4K with 4K pages, and would
>> happen at 4K everywhere after patch 3.  It can go through the netfilter
>> tree, as long as it lands before patch 3.
> 
> I think 1/3 could go through netfilter right away? That seems like a bug that
> should be fixed.
> 

Yes.

>> Patch 2 lets the opener choose the first buffer size and has sysfs ask
>> for PAGE_SIZE, which sysfs_kf_seq_show() needs.  Patch 3 makes 4K the
>> default first buffer for the rest, as kernels with 4K pages already do;
>> larger records grow the buffer by doubling, as they do there.  Patches 2
>> and 3 are for the VFS tree; patch 2 also covers the SYSFS_NO_SPLICE ops
>> from vfs-7.5.kernfs.
> 
> It's pretty late in the cycle so I'm going to put this onto vfs-7.6.seqfile.
> You don't need to resend unless there's any big disagreement.

Sounds good, Thanks for queueing it!

