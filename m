Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769561;
	b=rJjTK00qVcez5Dc0nzZuQGkH6w0bBH2d1zheD/Y5Oqwp7BMBWFSxPN7hlaW/eCswu/oK
	 /CO4rCLRssV1YrVVhfQq+wrmAe2VeOscc8GHBjVLzEYEu5eXze8Spj53NprGTkOK1AHFD
	 edQ+Aa4S47LfZr28/v9svfgKYpnM3lmNdjNZl1VKAtRc31YLc8Xno1E4HLuZ85qe5c4Nm
	 4rhCBzaPw0ht3lUr/YRd7b2bYqW685zxEB7+Hmng4wBtGLvabvf/a38vtKHHcS/havBB4
	 tIU+Vb+x88IW8jM4T2w37RoYsHJfyGQuH38hp6ilKpYMNxoKcvTGk1Rey4svbU08GOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769561;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VwPspBq24VcQ9qg0W8rcfaz3S9lEjZOJ9nCj1MaOS+w=;
	b=5eSEV3b4ukx2+tOpeRit6HMuha6BbeOMQAyqm//AyFNDCWlfWbzYeRTu5xbKwVv76W/I
	 UvKPdeXf/s81EXrwqJsNf72kXfV5cNSuhp+LTZMBVb2RnjZuvB3jVccsh7Tb5VbBoe2do
	 ISRVxxUHQoBzAcZez0eGmYv3xaKhxKBrJkj9dEhEtc203xxca3lrGssifRHfyb52r+MhE
	 vub69fMWPgTKIRklVVohvS6+6/5pxHrdD/qPci20G0r1MZeMRvosNxlyefrKYyf8rn7Zq
	 0MrdvJrY7biVIblktKLUbLGT8s6mcSxmGHILcE6ie0zEWYpxToQBz5+zFClKlABq/ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HB6j4Nyc;
	arc=none smtp.remote-ip=95.215.58.162
Received: from mta1.migadu.com (out-162.mta1.migadu.com [95.215.58.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B62A606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 22:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B62A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HB6j4Nyc
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WffiYmV9qrsKf8bp3cArECJtOis5aWqM1yG3q95qNjE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769558; v=1; x=1797374358;
 b=HB6j4Nycn2vnyHRoxH7Dkk3ElQlc1ErSUm2lx4nHAakJ+ngSkeNxJa5nVIkYvUYekY1QoWoy
 JZZjJ7MdUOt4/cKLMo4ilKjHaQDRkftMfWe9uXHBsak0QrGd0FFxEaM77SvPoTTbsGr4bKijd3s
 hKf6/+OmVR2KQJxQ125IGf7c=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8e2779053274c995;
	Tue, 08 Dec 2026 22:39:18 +0000
X-Mizu-Trace-ID: 8e2779053274c995
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:39:17 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz, 
	gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org, johan@kernel.org, 
	pablo@netfilter.org, fw@strlen.de, phil@nwl.cc, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, hawk@kernel.org, linux-fsdevel@vger.kernel.org, 
	driver-core@lists.linux.dev, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com, 
	kernel-team@meta.com, kas@kernel.org, harry@kernel.org
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer size
Message-ID: <axiHB6b0yi-HvqJ_@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
 <20261208222408.67218-3-usama.arif@linux.dev>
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
In-Reply-To: <20261208222408.67218-3-usama.arif@linux.dev>

On Tue, Dec 08, 2026 at 02:23:33PM -0800, Usama Arif wrote:
> The first read of a seq_file allocates a PAGE_SIZE buffer, and a record
> that doesn't fit makes seq_read_iter() free it and try again with twice
> the size.  sysfs_kf_seq_show() needs PAGE_SIZE for ->show(), and with a
> smaller buffer it forces that overflow until the buffer has grown to
> PAGE_SIZE.
> 
> Let the opener set the size of the first buffer and have sysfs ask for
> PAGE_SIZE, so that the default can shrink without every sysfs read on
> 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> seq_preallocate(), the buffer is still allocated by the first read or
> seek, so sysfs files that are opened only for writing, or never read,
> don't pay for it.
> 
> Since the first allocation now uses m->size when it is set, clear it when
> growing the buffer fails.  Otherwise the next read would retry the size
> that just failed, even for a record that fits the default buffer, and
> fail again where it used to start over at PAGE_SIZE.
> 
> No functional change intended.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
