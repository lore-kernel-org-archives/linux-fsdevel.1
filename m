Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621171;
	b=mw6ISbbgcgz3/e8YCCX4pqixdun4Ce4eSX3KdXHHzIx1kPifXCr6/se6WJkjNl0WXiKa
	 M7tHvN10jwnWzpZtS5RSy1tA80arEipVEl4pdYI4uLnsRrIuuV/RVQpZDH5Lx/8GvUCvm
	 hbQ5FEChQpWcRrx6Hh9rQsm1gUtPbpWAfu2iZS/ZkRBOssJobfnMmbnb5hWcM7qZC3+zF
	 FFTjTHTXKk5WIen3FTEAx0KD/yTn2mXx5HTpxSoOpkD1hlIjZ8NagKidaZp4WY4SFwLvz
	 G3Ar3ha4M1oVibpGczvD41h2I5TLvzGjojEAmz6UWKyc0PZSvNI8Ha8IwtO/1s9RZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621171;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=370QzDzWXDeeV78QicAOwA+Ly1fTtcSbPIRpcwSeQJ8=;
	b=Xq/53lbA+OFsb0p7W1hFRaLO2YLO5L6PYV4xn3NMaVc+OlQhh10K7aBVGMQmPwOs5q2A
	 cSiav5u+1ScLErLqmGCccO8RWCfjcKcc+6Q3XCJAtWW5jWjtMdOrpTrVCfreaEdI8JEpB
	 993E2I2ng7vbnstzpwe8MU/iXT3NinbhC+9Ff1cFkeIDOMGC6Ey+6z+BlQYiByQ7SBoHs
	 QyTowFg8XG5t2ISpau6PwFrUN9akIIlK+zTTpsG+SYmDrAqhy9p5wLl1REwohlLnHwdgJ
	 KzjmwnyrzgcorM6xd7tYn4sVTfnPGVhP3Jng47COCeRTzOaaGsyC5dRwghOTnFfcY+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="ttsaM5u/";
	arc=none smtp.remote-ip=91.218.175.35
Received: from mta0.migadu.com (out-35.mta0.migadu.com [91.218.175.35])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D86B606A32D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 19:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D86B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ttsaM5u/
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3PnT4A3lw92pgUt8szPByu5X3S9rzpU+e5B0l5dWJWQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797621168; v=1; x=1798225968;
 b=ttsaM5u/09eVc6CWACXEfwxc9Bnn1zD677SwvWVARUYKH9RO/nkfz+zx13y6kqk6lFzAaXqm
 nZz/rNNd1U7xaCSW9JxobqJwK5swbcrhLw8X8LeO3enSvWzk7XmNTwwisN93raGtGBNjcBvBWx2
 a+RpAKQX7BwbhVb2/05WYLKM=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3d37963e72e75794;
	Fri, 18 Dec 2026 19:12:48 +0000
X-Mizu-Trace-ID: 3d37963e72e75794
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 11:12:47 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Usama Arif <usama.arif@linux.dev>
Cc: brauner@kernel.org, Al Viro <viro@zeniv.linux.org.uk>, 
	linux-fsdevel@vger.kernel.org, jack@suse.cz, linux-kernel@vger.kernel.org, avagin@google.com, 
	adobriyan@gmail.com, riel@surriel.com, kernel-team@meta.com, rkeilty@meta.com, 
	atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH] seq_file: hoist the buffer pointer out of the
 seq_put_hex_ll() loop
Message-ID: <ayWFlmjYU97QiQDt@linux.dev>
References: <20261218000658.573422-1-usama.arif@linux.dev>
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
In-Reply-To: <20261218000658.573422-1-usama.arif@linux.dev>

On Thu, Dec 17, 2026 at 04:06:58PM -0800, Usama Arif wrote:
> seq_put_hex_ll() stores each digit through m->buf[m->count + i]. The
> store may alias m->buf and m->count, so the compiler reloads both for
> every digit. That is cheap on its own, but arm64 CPUs affected by
> Spectre-v4 run the kernel with speculative store bypass disabled, so a
> load cannot pass an older store whose address is still unknown. Each
> store address comes from the reloads, so every digit has to wait for
> the previous one and the loop runs serially.
> 
> Compute the destination once and write through it. The output does
> not change.
> 
> seq_put_hex_ll() prints the addresses in /proc/PID/maps and smaps and
> the Cap* lines in /proc/PID/status. Time per call or read on a
> Neoverse-V2 host with the default mitigations, and in a KVM guest on
> AMD Zen 5 with spec_rstack_overflow=off:
> 
>                                       before     after   change
>   Neoverse-V2
>     seq_put_hex_ll(), 16 digits      51.3 ns   10.0 ns   -80.5%
>     read /proc/self/maps, 514 VMAs  106.6 us   64.8 us   -39.2%
>     read /proc/self/status           4207 ns   4043 ns    -3.9%
>   AMD Zen 5
>     seq_put_hex_ll(), 16 digits      9.95 ns   9.50 ns    -4.5%
> 
> On Zen 5 the gain varies between 3% and 5% with code alignment and is
> too small to show in a status read.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
