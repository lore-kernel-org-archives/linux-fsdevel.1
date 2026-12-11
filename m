Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988335;
	b=EIKTYfWz+g6frQ/VwUIja2tTdiFUKqvic5oZXTskv5VtD/v5HJ1Jqm5lZxi19K1FK84G
	 FrJImQg6e9x7/3Zj2+oyj1K9vU5WctVHejNt8hAJjOEp31nbJ53e+XFLXRKfvQEM7LXA9
	 EczGQbauusfvjuEmhqVW2+kg7Vj7MwoinSFBZFy8BgDQ3PUVpLL8oXHZZBCF1BdxviOeq
	 mZARluzPbivxkdA/r4n/4H1Mwrweo1w9CQzjth136AQeVYe4vUcL0HVIDMeNOJmuXXkqD
	 4E7oJ/6y7LF/c1HvUO1+VRKCVMT7OA1JWWNo5Zd79jFc+uICt/Ex+LipEeAWamX3tZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988335;
	h=Received:DKIM-Signature:From:To:Cc:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:In-Reply-To:References:Date:
	 Message-ID;
	bh=0wcZj8KT+nyDJ9Zb6QULzUzOeUORe8Nj5hYcit1iz9k=;
	b=HXVsGxVxiZ3TuEiEAlVKZTFkTrXmjNOhFzLValHqCsMK14vm/pLcnbCV+wl6XrkLqDLn
	 VB92UE8nHhhGhsUPfFshH7Jt9cIQW7PeEjpb61v3FU8VddP5PsHLl6x5NxjSZXQajU3qX
	 duNRDJNoK+wqB4z7n0VD8ID+PO7qGuG71p0o4fhIKkw8x/mDjZ4IWYO7UTtMg2hz4OAmL
	 fhDX9L3LNFmtYdCcH46w9vcNy6rtx//D5BE34NJPcaX1GjfDWvPGdDTcsfjFu85vaiZjH
	 YbSLj6bbUzqEhiP3GqSXe26/RJYchAKEpYG+Gk5mJyF3O8oVyN9nICHRw6u/IDDe2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpPhf61g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D895B606A31A;
	Fri, 11 Dec 2026 11:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpPhf61g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6669C1F0092B;
	Fri, 11 Dec 2026 11:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988335;
	bh=0wcZj8KT+nyDJ9Zb6QULzUzOeUORe8Nj5hYcit1iz9k=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FpPhf61gIBjahk+xqpi6vMJbi+wPJa+aYd3BZxLSKr4KPvotbniTf/rOOELNF3jMU
	 oAYrU/gcJwhVz7pCKUnWoVmxcHIVRYThMsh7ew1spmkD/a+fqsP3GG7wnXAXt2Cice
	 5FJnUVg5wXdC2/Keg5b6aDPakDR0WYVeTFu/+SMyrEvMZ46K9MQMGoU2VsGkL1JQlw
	 iYFEW2YFAltLEtal+ZIz2ADJRek1tTopiI2mmRz//LI8YPfA77+hc2ZxPTbrNjgddP
	 mjvErRIsYTL5P3U8GXbtfzAG79G5zfqDIZMDtfMjRKlRN7b/3XT9hJJCKRG+o+M7mM
	 UWc1aaKA5WeeA==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>, Daniel Gomez
 <da.gomez@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng
 <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy
 Baron
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas
 Hindborg <a.hindborg@kernel.org>, Alice  Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>, Danilo  Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein
 <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur
 =?utf-8?Q?=C3=96zkan?=
 <work@onurozkan.dev>, Andrew Morton <akpm@linux-foundation.org>, Julia
  Lawall <Julia.Lawall@inria.fr>, Corinn Tiffany <corinn.tiffany@inria.fr>,
 "Liam R. Howlett" <liam@infradead.org>, Philipp  Stanner
 <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, Samsung GOST
 <gost.dev@samsung.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>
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
Content-Transfer-Encoding: quoted-printable
Subject: Re: [GIT PULL] Rust XArray for v7.5
In-Reply-To: <20261210155852.GD1855835@ziepe.ca>
References: <20261112185748.8877-1-da.gomez@kernel.org>
 <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
 <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
 <FyyLORpcMX9rWTuMA7yLQobeqAQKngY6JJ7kajb2Oz8lo60mvFtdOn86Jn9e0GxT-Eg4ulA0UkLs81L_VyhOEA==@protonmail.internalid>
 <20261210155852.GD1855835@ziepe.ca>
Date: Fri, 11 Dec 2026 12:25:00 +0100
Message-ID: <874ickoy9f.fsf@t14s.mail-host-address-is-not-set>

I missed the Cc list when originally sending this email to Jason, so this
is a resend.

"Jason Gunthorpe" <jgg@ziepe.ca> writes:

> On Mon, Dec 07, 2026 at 05:59:01PM +0100, Miguel Ojeda wrote:
>> On Mon, Dec 7, 2026 at 10:33=E2=80=AFAM Daniel Gomez <da.gomez@kernel.or=
g> wrote:
>> >
>> > Would you mind picking this up for the next merge window? It has been =
in
>> > next for over a month with just minor conflicts with other trees.
>>
>> Perhaps Matthew does (which I think would be ideal), since there is
>> still more than a week until the merge window.
>>
>> So I will wait and put it on top of everything else I will send if
>> Matthew hasn't picked it up.
>
> I looked at this and it just isn't xarray. It is a perfectly fine
> textbook implemetnation of a fully locked radix tree, nothing wrong
> wiht that. But it doesn't provide any of the special properties or
> unique design that motiviated specifically what xarray is. Nor is it
> clear it can even go in that direction since it has already made API
> choices about how locking works that are perhaps inherently
> incompatible with xarray?

It is not full xarray - yet. We do plan on providing an API that covers
all the semantics the C xarray has today. We need to start somewhere
though, and this that place.

The main thing we need to tackle is how to properly handle RCU in Rust
in this data structure. We have some ideas, but we are not done yet.
Still, the current implementation can cover use cases for some Rust
callers that only rely on basic operation of the data structure.

I want to emphasize that the API is not set in stone for this work, but
I am curious of what API decisions you think are incompatible with the
operations provided by C xarray?

> I don't think rust should code entirely different implementations of
> kernel datastructures and then call them the same name.

I agree with the naming. We probably should rename the types in this PR
from XArray to RXArray to avoid confusion.

> It's confusing
> and stands in the way if someone actually needs real xarray down the
> road. eg because they need to interwork with the real actual C xarray
> struct as part of a binding.

This will not interwork with the C xarray. That is not the intention. We
have the XArray abstractions for that. But those also only support
simple operations.

Best regards,
Andreas Hindborg

