Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554977;
	b=VheUAZ6QfcHWfmOrk5Kq+Nys9+3qyovcR5E4GpixTRgxvL37nh/0ocIJpJPJO8Ahr6jN
	 hknea3uqF4nvDDRiCMgLD8R1nrklNGr6/P/5KHTPptH5rWdOeU4jin950g0y/nrerZ6kW
	 Kw6J22ALpfUMkOn1R8VUa0tzAgXTGEV5FctoHGO74hyBZkYJB84ikWumAlQTdtZLUEHY/
	 IlwyfrzEPRUi8qL1hpPp47UvaLPQD9JoetdMophP4ic785Rx6ngfXIduHtUHxjM9hPHX6
	 TgSSd5BDjxgu3YmXGHazwmdQAPtPRO8G4NmynVKtt7iP/z2EmnsCpkoMuq7cxAyo6eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554977;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YAb1fy7l5J7YY+7jOnB6azrfnqbNsm5Fuak305VlSuk=;
	b=gOGLBHg9dMGm2ZVnv1CvVKe+p6sdlNlRU5r7d56faS5WeyskQxxCKeRRujjG/Ax8xUsV
	 9cw4EVjwrs/zZUfTnKWHES7z0V8o7bQSlhueM4TtUCq4RMQPmCHu8BGTwBfkz9aGOgjhb
	 oERiz9o+v5oI1JYlvvfo7Y4NPKVvOd84mavg1eviIZ6fNTMPu0RRfvwUjknKKknC+0RVs
	 8mEby/N+cRjLl960hGIuEN6ReoMNax2/mCJww4FFvQ6s4JCfN2DSyAupOmRO2TZHctBSH
	 ScsFQuDMlzry9ht2QpxRhCP4TgTRP5Foase7wmvidUntVwVw3Fy1zqCT6B9arwZznYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cmtWl3t5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65365606A331;
	Fri, 18 Dec 2026 00:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cmtWl3t5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B977F1F000E7;
	Fri, 18 Dec 2026 00:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797554976;
	bh=YAb1fy7l5J7YY+7jOnB6azrfnqbNsm5Fuak305VlSuk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cmtWl3t5mUFn4TX7CEug1uK3PEtOfP69Jxb6uVT+zJvIoTjL3WhDBLkpDnxW0FEGP
	 266sD3kQP/ND4tsVZ0X15Oi8x73C6Nhb0fia1EjpgdUkSS00l6GpP6OkA6kby7Os32
	 9xXAHYNKHVsL29ex7Yvhk9OSuuSKDHQn2CEXxfI8=
Date: Thu, 17 Dec 2026 16:49:36 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qian Xiao <heyheyco@gmail.com>
Cc: Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Krystian Kaniewski
 <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in
 xas_find_marked()
Message-Id: <20261217164936.674822be2fc3d63fff4d1979@linux-foundation.org>
In-Reply-To: <20261218002134.2529324-1-heyheyco@gmail.com>
References: <20261124213424.2224554-1-heyheyco@gmail.com>
	<20261126190847.3064508-1-heyheyco@gmail.com>
	<20261127222110.3755894-1-heyheyco@gmail.com>
	<20261128191203.6d8a42b8a55809048367f903@linux-foundation.org>
	<20261129235255.848478-1-heyheyco@gmail.com>
	<20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
	<20261217181132.2249852-1-heyheyco@gmail.com>
	<20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org>
	<20261218002134.2529324-1-heyheyco@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 16:21:34 -0800 Qian Xiao <heyheyco@gmail.com> wrote:

> On Thu, 17 Dec 2026 11:20:09 -0800 Andrew Morton wrote:
> > The xarray.c change is very large for something which nobody presently
> > cares about!  So top priority should be getting this change down to a
> > more appropriate size.
> 
> Most of the size in lib/xarray.c (+35/-1 out of +57/-7) is
> xas_was_split() and smp_rmb(). As noted in the changelog, no in-tree
> caller is affected and xas_descend() (xas_load() / xas_find()) has the
> same RCU behavior, leaving verification to callers (xas_reload() or
> xa_lock, per Documentation/core-api/xarray.rst).
> 
> If we drop xas_was_split() and check the canonical slot directly in the
> !advance sibling path instead of rewinding xa_offset before
> xas_find_chunk(), lib/xarray.c comes down to +22/-7 while keeping the
> xas_pause(), xas_next_marked(), advance = true, and xa_find_after()
> fixes.
> 
> Does that scope sound reasonable for a v4?

Sounds great, thanks!  Please prepare that as a 2-patch series - I like
to see the selftest separated out.

There's no hurry on this - mm development has fallen asleep so any time
in January would suit :)
