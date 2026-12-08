Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769599;
	b=VntCbheyauK/DveGjfsiPuYkgToE0i1nga9wnsgUgIXtOPtlIi/lR6viBfQjbG7zsSzN
	 Df0WoGlyE1IoFrTrd9XnhmB8Ns1ZcWjhFlT83GE76+YVfOS8RU7neeZvCaycDCVO58aw3
	 hfbYIvEhRJZlKIdlpfijnosjsH8GEIAWtQrcQzG9NfddorVOsB5NJePbpZ/T1KL4VBVeQ
	 4yTFNtnd7lol3WTGPd7MDMZAlYy7FjpMNF1NNuvRpquwDWwvc3NAc6qIH0l7Yq4Jrrf7m
	 FPrtaSCjsEqS9VVUGLtoaKZMRzA7eqU3MNbwnFlcGSPGDMGq28fVsOBeCdFXWRU6JbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769599;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XQzFerBU+OwmTlvmLp3+BTHAv1A+FTYx4Oa3eJ/x998=;
	b=a95pLIsE1BZ+hRsE+2m4eGs70vtkHzlSNfsVQC5tJCzzuqH9rxhJcTGN28CiA5MkRyKC
	 NdrlcDzBWBu15ya/wifqBBUKbAGQ5B8zHQjZpV03Yrp9ehG29IjGmKMcr7iAYDWl2TlQF
	 dNI7B5j1JNv9ai2/QkbXrRm5V/uV3dQsf/2misEC2mdv62C9CcOhkeWWN1w7gHPL4XYjm
	 iVM5qmr3glVxFZAXWSo4pPOSNyGewdbqg0uj7bBUlgKw84Q5b0N8OyPqeeid9gqBBdHGt
	 CzLg56uC7kIUYFbmrfBoJMXLNgNGDlbe3m7N4eoGGlH6uH4k8ant7FVpT4kT9fB437Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Wt29nqMN;
	arc=none smtp.remote-ip=91.218.175.145
Received: from mta0.migadu.com (out-145.mta0.migadu.com [91.218.175.145])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0EE606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 22:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Wt29nqMN
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jZf9VGLwkXQtFsmo9UDeN3Jnc8WeFeEaMXMgBmpjVvU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796769596; v=1; x=1797374396;
 b=Wt29nqMNDATEkLevNN+batDWnDsPDnH6JNNEfBo8cE/IPvmI4EJOeIfl1sTJQ3iQCx+AMm3j
 7vyC10tM7YksKEncJVl/F2v0/azYg64OTI09k8jt/MAld6/Ylxfbg60qiuof3KCTRliWYkOlHu/
 txSf8HbGGe9AyQRCJW1xALS4=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4a4262bad550f542;
	Tue, 08 Dec 2026 22:39:56 +0000
X-Mizu-Trace-ID: 4a4262bad550f542
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:39:55 -0800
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
Subject: Re: [PATCH 3/3] seq_file: start with a 4K buffer regardless of
 PAGE_SIZE
Message-ID: <axiHJjqU_dFYG7x6@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
 <20261208222408.67218-4-usama.arif@linux.dev>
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
In-Reply-To: <20261208222408.67218-4-usama.arif@linux.dev>

On Tue, Dec 08, 2026 at 02:23:34PM -0800, Usama Arif wrote:
> The first read of a seq_file allocates a PAGE_SIZE buffer: 64K with the
> 64K pages of arm64 and powerpc, 16K with LoongArch's default.  With
> init_on_alloc, all of it gets zeroed.  Most seq files are far smaller:
> on a 72-CPU arm64 host with 64K pages, 99.4% of the 125K seq files
> closed in 10 seconds had returned less than 4K, mostly /proc/<pid>/stat,
> status and cgroup files, yet nearly all of them had a 64K buffer.
> 
> Start with 4K, as kernels with 4K pages already do.  sysfs still gets
> PAGE_SIZE, which sysfs_kf_seq_show() needs, from seq_set_initial_size().
> A record that doesn't fit grows the buffer by doubling, running ->show()
> again for each step, and a read() of a multi-record file returns about
> 4K at a time.  Both already happen with 4K pages, where nothing changes.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
