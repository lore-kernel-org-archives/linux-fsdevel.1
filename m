Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833213;
	b=rqgxcpyDNtVrguG2+W3Mz+6HLbmDolKM1EhaqgP1n5h7WCCYuQXRMScMLXKmNn0phfpK
	 c+tw79VGv8o7Zk1E5T6olBa2jr2ExQ8IT8HuSC2ETjlG/4L6YX4DP+WuqlSqyW0CheOf2
	 Dib5Pf+21l6LTqptgoWEsyvox5AylgeiJjSIEUpf2fZ3yD3PhzfeS0zODPsAQ9NtCFVwH
	 tZrLmjnrX8ENFfG8JwVz2ReAh3uxAEKjSLvlkZFKs7xmKeJcn901NaCsPHIgtxP8Td3uR
	 euw9mtV6FfrFnyZbHPod7RbDjzVDl2ZLNHZUFkzlm4DOJTpdQrVU5u2BvrCYwjMOa7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833213;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QxDR8BfMvy4q6Ut5MOvDv9fq2+0hwaLXFwH5YStfdrQ=;
	b=KJyDuOvyV/WtLYc/Jrl5vmqYVFhXMkEDdmMmRvSE5ny8Wcs6bsRLN5iLfPZ3BPGSwyun
	 WQEtKZQMBPZH1hjL+CAHH82x1dgWZQp+JYmapMB/obwqNtbTyBXEkAoYaEG0d1U9mtB1s
	 taMvaWC42wgMZM4ZeygkIHI2LRcxA1+nGy2cYxjfVqMjz6+Q/ecEtdUlZJRjRrKD5BigK
	 TEeChtV5QwezKLYIE62Gu66vJkIW+n5VpY8diylHIgELTfAjFoo2FeuGIySJh4KZ/Nh69
	 vA4Kf5sOc3vr7n4KRjP6aQuQYnIHJG1F+rWwZKYJtmBagFVKHg1TyHGwDGiJ1qrinHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS1dV02C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2881A606A31D
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 16:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kS1dV02C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 651761F00A06;
	Wed,  9 Dec 2026 16:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833212;
	bh=QxDR8BfMvy4q6Ut5MOvDv9fq2+0hwaLXFwH5YStfdrQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kS1dV02C+VL+kjmMnRhQjYR2zaJ+v0fzfE8qy3kS6h8xSTD9oHT+3g/OPxcy+l0Ej
	 s2keNn33weRJQV1qtELGLQkgmrkIWUrELVPGPrrPqrgbtEhQpIcM78LHGPs7smlDqh
	 FgHO4wWUHn6CjlQZ55N1zrH2T6qQJTkq0IIakx8txIfuDKKFbd/0W6a4Flel4lLLcl
	 sjI/PeD2NKipQcUXxmk/s3V6MMs99nDStBJEvxsDYS2GnNZvHi0j8Pp8lT1lZ4QVAn
	 uP/zhLH38RSaXYC6y3R+K+p3qHolrayOv9wxNHGrev3CKGboVaFvXUHRLWV9fA+cRz
	 l2jyZ5I0mefqw==
Date: Wed, 9 Dec 2026 17:20:09 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
Message-ID: <20261209-frisch-bleifrei-bepflanzen-3855bdb797e9@brauner>
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
 <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
 <CAHk-=wjxbxwWhrnkZhQSuuj4e=+Po1dA7ae5mM4VLuJiMqcQ_A@mail.gmail.com>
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
In-Reply-To: <CAHk-=wjxbxwWhrnkZhQSuuj4e=+Po1dA7ae5mM4VLuJiMqcQ_A@mail.gmail.com>

On Wed, Dec 09, 2026 at 08:01:35AM -0800, Linus Torvalds wrote:
> On Wed, 9 Dec 2026 at 07:11, Christian Brauner <brauner@kernel.org> wrote:
> >
> > I'm appending the whole thing here so you can just take what you want
> > from this. I didn't bother with vfat and ocfs2 conversion since you said
> > you had those and they are irrelevant for performance measurements. Let
> > me know what you think:
> 
> So despite me not liking what you did to that name verification /
> copying, I'd be very happy for you to take over the series.

Did you see the part where I added an _insane_ 32k per-cpu buffer cache
to not regress the empty directory case by ~1-3%? I would _not_ do this
for the final thing and just eat the empty directory cost. It also only
helps generically if the user of the buffer doesn't sleep. But it does
get rid of even the last shred of perf regression... But please be
seated and don't vomit, please. I know I know.
