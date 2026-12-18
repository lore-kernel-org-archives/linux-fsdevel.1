Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618464;
	b=jGsBgwPNnnFovr5vIFeeA45d6MXsl6FforEKUxETPeFOmLEnC8k7XRo4aLYi0lBES1vG
	 jLZ0uu4x1j2NS45zKNqnQjstxWcTIdpnGheb3XpZt9Amr3mJuguXoRFqTQrSr2TW6dCqe
	 8SoV5RqyNBVrEHJbkAqZ/TCeY+CF4fv8VXzkvb3adpCep35GANdtrrYW1MO5yI8QwyMOg
	 YzdSJCJhFTSwkHB6gAnVgXKYNo+bfj3C2u4Z9O6+Wp3h2WUAxg6s8/00fXGTjuI3yOs6Q
	 D01AT7UBKBE5pdK15LxUJU64en6lqG7Zc3+b+hD5xuuPZDVPrJ99i7pFM9iBggwbfbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618464;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8lkrFEo2qPdToFU4i46gQS+sqTVJynl4Daww5u+cWhk=;
	b=YdSbRVK5nH+E8pu7DO46KuWA9LUWftRQ/VKw6hWm7dE5Pz5WDPOrjCfM/RDset22LFF5
	 l/lCZbpFu1jd2iao0qJ38QG16EmHfF1eBXdbBq0THvujpgEWPb0iXl8agLHrl7wpBQH+D
	 oLWI/zqTL7mhWssA9/SNhykQTVaw86/+y3cqvTswTDyrm07cxBYTbZuuiSyMp1aaekUiv
	 vSSSCD5IQJgwDrW1Gsqux9iuapHzvokzQF5TZGw2Gl/NajInNfJeshTJJLE4aDu1RuX5V
	 J89kVw3fw0WrtXQMuaITWnoSjFVC05gaNhw7pSPUScdPIuRSKriNHmtlGPV3WNzFEkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9T2aLz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A9C606A32D;
	Fri, 18 Dec 2026 18:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9T2aLz5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31FBC1F000D9;
	Fri, 18 Dec 2026 18:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618464;
	bh=8lkrFEo2qPdToFU4i46gQS+sqTVJynl4Daww5u+cWhk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N9T2aLz50TkxJl/b29gE6WZb/ESKfQvtm/IqVivvrJcYovSH1buFxx7Ku1xjZFrGB
	 uMo14bRonpMnfbKX1k4cxkXJOO9fPRZvwGTpzUMotBnbM2mmu415Y/F228pcTN8Ey0
	 V5CDJcIL8CP1CwyX+hzGZ3RLJLgp9jnNYeKrrugU48J7VFI//9RbhD0B1VyeJLulH4
	 sbDu94R8XPjFnz4YqnfvMz3gK3tb6OTpu+Y6FMme+EqPg0+Nz9ZCaz2W7u6gfM4mJs
	 JdVgGSCdqqgeNA751ULx257cq0+l6Chi4ODSUWJ6x6lbwAUXeb/jS6ddfnuVLrNs/Q
	 /DwA6n8qGccqw==
Date: Fri, 18 Dec 2026 10:27:43 -0800
From: Kees Cook <kees@kernel.org>
To: Partha Satapathy <partha.satapathy@oracle.com>
Cc: linux-mm@kvack.org, x86@kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
	dave.hansen@linux.intel.com, luto@kernel.org, peterz@infradead.org
Subject: Re: Question: can normal mmap placement leave a small grow-down
 stack gap?
Message-ID: <1797502807.8af8a46f8b4c23db@kernel.org>
References: <20260818105655.798233-1-partha.satapathy@oracle.com>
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
In-Reply-To: <20260818105655.798233-1-partha.satapathy@oracle.com>

On Tue, Aug 18, 2026 at 10:56:55AM +0000, Partha Satapathy wrote:
>   1. With the settings above, should the ordinary mmap(NULL, ...) /
>      get_unmapped_area() path exclude the effective guard-gap region below a
>      VM_GROWSDOWN main-stack VMA?

Yes. The top-down search and its bottom-up fallback both stay below
vm_start_gap(), and an address hint has to, too. v5.15 did the same.

>   2. Are there known mmap-layout, exec, ELF-loader, or personality paths that
>      could produce a library VMA substantially less than the 1 MiB guard gap
>      below [stack] without an explicit fixed mapping or address hint?

I don't know of any, and your addresses look like a fixed mapping to me.
With a 32 MiB stack limit, the top-down search can't go above
0x7ffbfdf00000. That's TASK_SIZE minus the limit, the 16 GiB of stack
randomization, and the guard gap (see mmap_base()). Your librt ends at
0x7ffc2e5fb000, 775 MiB higher. MAP_FIXED, MAP_FIXED_NOREPLACE, and
mremap() with MREMAP_FIXED don't look at the guard gap, so I'd search for
whatever uses one of those.

And yes, that's why the stack can't grow there: expand_downwards() keeps
the guard gap free, too.

>   3. Can you suggest a small self-contained testcase that repeatedly execs a
>      dynamically linked program with RLIMIT_STACK=32 MiB and detects whether
>      normal loader/library mappings can be placed unusually close to [stack]?

This prints the start of [stack] and the end of the mapping below it, for
a new process each time:

  ulimit -s 32768
  while :; do
    awk '/\[stack\]/ { split($1, a, "-"); print a[1], prev }
         { split($1, b, "-"); prev = b[2] }' /proc/self/maps
  done

In 20,000 runs on a v7.3 kernel, the two were never closer than 1.5 GiB.

-Kees

-- 
Kees Cook
