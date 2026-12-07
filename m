Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636017;
	b=0vxNNit/n9/0YJdkcb8GbBoAI58hbMGcIKEGwJ0TfnSwWuOXXNdwQ32kJM/ZA9kwWmlt
	 /KbYpuXVU+jvD3kxWRB/4yBPw8A9vI5qKC7ImqjlW94gm0iNGBnDnXkIvqlNIgu6KZ/Y4
	 yfaKH4yLiANXC2XLkshceC6j3UY2xZo8xfEbJk96qJQw8TS7NBFl6DN0/aihF2BqoodqR
	 8pzCVc6Gtwqdk3ULqJnMW7uw6eaKNpN6qSnwB38800vuvnBDJT/BqL4f5RJ3RxY5x0S8U
	 zjLZa0ZQdkGlDPRn/8iTDxaDKymhLARzDUMqHAaavMGSmniArRS4DztGTz/sjVFaOJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636017;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9H01l2ttNkQJfRYG9AffUoX2wSkJBjOH3QPZebmUAII=;
	b=K9wtFln6xBlCwdRlSzzPFNGjwK5vYCDR1GEQg9ByUgxwiwNUawi7VSvDrGEawMJeAida
	 fD08oPZVbHpfXHUvJbdQYdQ27HfCJJDBAViyFQH4PHuX+g6oofe9hbZzzhWvlV+vBokk7
	 i9mdM9ZmsPAycU2iokGac/6vCyFuEnXIzG9+Jkm/HRuJjmeRNDEC/WrY3O4zeGHDexI+g
	 CVnslPRQl7H4EPzYX4cSzpJg3MTwneX2XGGZy3IjGDMPqB7vHHDYOhzHMXA6CxUbzdsSF
	 t+BZ4JZECgzDQKvKTtikvjBDQGMJtr8OmHUKkb+TFAYN8WSElm/Ms4r0RycVL87xAWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mW8cZf0B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54F8606A33E;
	Mon,  7 Dec 2026 09:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mW8cZf0B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A491F00A17;
	Mon,  7 Dec 2026 09:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636017;
	bh=9H01l2ttNkQJfRYG9AffUoX2wSkJBjOH3QPZebmUAII=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mW8cZf0Bx1w8TkTVRTgCbrY9ropw2ap+nKVStSlTbTyTK16NP3ohZWxMuFgwkXptA
	 SsWbubpMVkJLmM9flcUzZ1EQKEOm1iaTH/pKpoFjXu2Dzchx2H6UHw1pnuMchvLxCs
	 Hl33d2t8kubTXdCEdRGiRHD2yVmqXb0O0Q5Z/osj8VQnoMSQ0riplF93tHntATGM/f
	 /j8ggdx5yM27Wo2Rlp5WSK2CdrAH+vWSIcyPzvMejrSzCXVU3Qgq4LLCVitahCeHXV
	 UhBxfqGeBHJcN0yODn6KTXc/ljyFfdvKKPOSLE+VWIn8tL5W9JAAcLs4NUPJ3EXjtF
	 IptKfuEXs3pTw==
Message-ID: <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
Date: Mon, 7 Dec 2026 10:33:31 +0100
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
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Julia Lawall <Julia.Lawall@inria.fr>,
 Corinn Tiffany <corinn.tiffany@inria.fr>,
 "Liam R. Howlett" <liam@infradead.org>, Philipp Stanner
 <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 Samsung GOST <gost.dev@samsung.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>
References: <20261112185748.8877-1-da.gomez@kernel.org>
Content-Language: en-US
From: Daniel Gomez <da.gomez@kernel.org>
In-Reply-To: <20261112185748.8877-1-da.gomez@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/2026 19.57, Daniel Gomez wrote:
> Hi Matthew,
> 
> As mentioned in [1], this replaces the earlier v7.4 PULL, which missed
> the merge window. This PR is rebased onto v7.4-rc2 (no changes), for the
> next merge window (v7.5). It has been in linux-next since next-20261102.
> 
> Could you let me know by v7.4-rc5 whether you can pick it up?
> 
> [1] https://lore.kernel.org/all/20261030101626.0-da.gomez@kernel.org/
> 
> Thanks
> 
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:
> 
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/da.gomez/linux.git tags/rxarray-v7.5
> 
> for you to fetch changes up to 29f1617aa1dbd0803736403cd63c4965873fa621:
> 
>   rust: rxarray: add rust xarray support (2026-11-12 10:14:36 +0100)
> 
> ----------------------------------------------------------------
> Rust XArray for v7.5
> 
> Add a Rust implementation of the XArray (rust/kernel/rxarray.rs),
> introduced as an experimental Rust reference implementation [1] of
> lib/xarray.c, as discussed at LPC26 [2]. This lets Rust users, such as
> the null block driver and possibly Tyr (under evaluation), experiment
> with and evaluate both implementations.
> 
> The goal is to evaluate whether Rust helps with the most common class of
> XArray bugs, misuse of the API by its callers, such as the long-dormant
> page cache corruption that almost blocked the LBS work [3]. The RFC v1
> cover letter has the full motivation, benchmark baseline and
> roadmap [4].
> 
> This initial version supports store, load, load_mut and erase. It has
> been tested with the included KUnit tests and doctests on v7.4-rc2, and
> has been in linux-next since next-20261102.
> 
> Outside of rust/kernel/rxarray.rs, this touches:
>  - MAINTAINERS: new XARRAY [RUST] entry, maintained by Daniel Gomez and
>    Matthew Wilcox, with Andreas Hindborg as reviewer.
>  - lib/Kconfig: new XARRAY_RUST option.
>  - rust/kernel/lib.rs: register the rxarray module.
> The C XArray implementation is unchanged.
> 
> Link: https://rust-for-linux.com/rust-reference-drivers/ [1]
> Link: https://lore.kernel.org/all/20261009212431.0-da.gomez@kernel.org/ [2]
> Link: https://lore.kernel.org/all/A5A976CB-DB57-4513-A700-656580488AB6@flyingcircus.io/ [3]
> Link: https://lore.kernel.org/all/20260923-rxarray-next-v1-0-92eedf185649@samsung.com/ [4]
> 
> Signed-off-by: Daniel Gomez <da.gomez@samsung.com>
> 
> ----------------------------------------------------------------
> Daniel Gomez (1):
>       rust: rxarray: add rust xarray support
> 
>  MAINTAINERS            |   12 +
>  lib/Kconfig            |   11 +
>  rust/kernel/lib.rs     |    2 +
>  rust/kernel/rxarray.rs | 1407 ++++++++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 1432 insertions(+)
>  create mode 100644 rust/kernel/rxarray.rs

Hi Miguel,

Would you mind picking this up for the next merge window? It has been in
next for over a month with just minor conflicts with other trees.
