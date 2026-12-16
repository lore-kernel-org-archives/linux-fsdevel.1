Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385594;
	b=bR/eQW1vRzk33K7walT9mP5UU/lD7ZdfkCX3kZyXRRP8YA3/iFHxTVRX8Y1bUTZdtLZd
	 6C0wbHGcgnAJ04SFk2BYz01x0lWFh+IlvCqmhJ0M2PUk9wTUMTKwvInHkQYejRV/m1dfj
	 /ZYiWbD4Tdu+UC4uq8rn9MxQ3h8HQirNdNccS99y1a2PSWOdZ+t1BJBok1I0YMmTQrNKM
	 ptar6javPuAW/KVS+UVakjjBHca3ZXtarC4jWR42Xuz7qsXv1voRqMjMNXcQXPF34nx8D
	 MSfAbFc0tz8rjea36H7A6d1tXf+yYxJ/aVr27k90MR2xI2I9aaVWoeCXfvGH5YUvW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385594;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:To:From:Subject:References:
	 In-Reply-To;
	bh=o3N31xbIGt5VT3G7afG4rh7Cw6lQNR+9/unYuwAnoTk=;
	b=BJ2080Q5ZqcqPAjAvkhUJ6qVs7rJ3JaOuRpM6gNAOEOz/gpra8YL0iKTwTC9D87Sb4OR
	 LNZQvsP1wY+Ct3/vjGcOUqeslPIA4AFdcbJknLzW5/LlgBW5KZbUFdEeHw0EbNylu7KBc
	 Xdi5BKSn5nzwYH/h5co2DZY4l4fgQsvzBaAM/FhCwZicCqlEEngZ4IrwBEDzMGB5RjqkB
	 VMbTu1GCePj0cZeNZxF/6zHDPKnzwM5xVdbBErDc9AA7xFIBs+xQp/DaljvaW1v8IFvwd
	 nFThI6e7efubcZ8pQKo2UYQWGFMRGYZoO7jIy0S//YXWCaH3iUvDxIPJ2QteiiNWNAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVSWoJ5A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2692606A31D;
	Wed, 16 Dec 2026 01:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVSWoJ5A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D8841F00936;
	Wed, 16 Dec 2026 01:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385594;
	bh=o3N31xbIGt5VT3G7afG4rh7Cw6lQNR+9/unYuwAnoTk=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=FVSWoJ5A8O/2kRLA6JvtEwdRVk+0RcvzBwPKQiITD8zkEOZ0h5mf3IdSV1KqqrTAD
	 UZ3J3zlxKcZdTwCIcyc2e03mieuMUtoPyb3seEUo3UbLUpaKQLKhkvsTA+/oMNqF34
	 y9lu9QSpd7qBcRYULID4pUq6t306+LW47pOmoCmf7a0tNZEB8K7MyG7RlB8UBYRY/d
	 qLD6sHklVKl6T0IUF8QO5xrfw36sFGMzTHq095dKjL4sSLFPPuat31uX1zj0WyZqkO
	 d+D6d8JuRi/pN2trv1XRcyS+ysv79r6QlgyT2SZXRxS8wsZ2skDxIMaQFhCwLcb+BA
	 KSCFhyGsgRrfg==
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 02:46:28 +0100
Message-Id: <DNLS0KE2QA3X.1JB8APHEKEXOS@kernel.org>
Cc: <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>
To: <arnd@arndb.de>, <gregkh@linuxfoundation.org>, <aliceryhl@google.com>,
 <ojeda@kernel.org>, <boqun@kernel.org>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <tmgross@umich.edu>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <acourbot@nvidia.com>, <work@onurozkan.dev>, <viro@zeniv.linux.org.uk>,
 <brauner@kernel.org>, <jack@suse.cz>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH 10/10] char: misc: allow drivers to specify an instance
 ID
References: <20261216013713.2909410-1-dakr@kernel.org>
 <20261216013713.2909410-11-dakr@kernel.org>
In-Reply-To: <20261216013713.2909410-11-dakr@kernel.org>

On Wed Dec 16, 2026 at 2:37 AM CET, Danilo Krummrich wrote:
> Drivers registering a misc device per driver instance commonly append an
> instance ID to the device name. Add MiscDeviceOptions::with_id() to let
> the misc core append the ID at registration.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

This was supposed to be two separate patches, one for introducing the C API=
 and
one for the Rust API. It seems that during a rebase I somehow managed to me=
ss
this up.

It originally was:

    rust: miscdevice: allow drivers to specify an instance ID

    Drivers registering a misc device per driver instance commonly append a=
n
    instance ID to the device name. Add MiscDeviceOptions::with_id() to let
    the misc core append the ID at registration.

    Signed-off-by: Danilo Krummrich <dakr@kernel.org>

and

    char: misc: allow drivers to specify an instance ID

    Drivers registering multiple misc devices commonly append an instance I=
D
    to the device name. Currently, each driver has to format the name and
    keep it alive until misc_deregister().

    Add miscdevice_set_id() to let the misc core append the ID when setting
    the name of the class device.

    Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Thanks,
Danilo
