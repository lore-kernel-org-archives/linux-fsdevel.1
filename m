Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918335;
	b=Cg3Ni5NFAXqTY33NZ6+84+HLja7Nr0O0fg1p6gwnn1Iv3sFtRxh9egRmwF11nJfKkMj2
	 Jv53ddGu5E3CmI0pf7TzJkg7NjXufYAKSnUBcOEnSSl7HdAgRJur5gGA6HIjmpe029BVp
	 /gdBXCen3zW7PiZbcX9E3uoUIXZyx094OnudBpB084LzOp8lm7JG35o0hI0DKePKeDM4C
	 xwjZu5NJTPx27l+5BRukqKG/Wv7kGAhGRSGDZpC0BVrZbDrhp4N7W+TWq63vQQPQhLdWe
	 AdPPF7C8hf/0Vj93sv1GYZOvAF9JROUkQXZrUF6dUvHfGZ1/Fj2SUf0/Pt+zz+6QgFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
	b=icXsyUYdD2966MHqUeS+MsWh+0gmTvXUAlKYVi3AGXTheVqZAXWLyTHb2wDh1YA3ePot
	 i48H7LXgg/sB1KZyl1OSy8nVmao699bgkYkmcvo3xecgUpMXyP4sW6SOqckMIHuny2nRX
	 6TUTBWF+qiJcBh7nWqO5HZMINyySVUVICoSPfFLUbHkYx8X9AW6vZGieWaia+2YeHQI5/
	 HB+E4GYiaVI22DQdznx+wKB41B9+uhQxnD9arBI+FAdcsGPVeBIoZLCSzd8hrMdZG0Vvp
	 qM25UaMa4OcWsa9xq1eQUA7VR79XTi3gaM0AT2AyplVAhWjRPCBopD9R4dvqFvxmIlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hloF+GDM;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89B0606A325
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 15:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89B0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hloF+GDM
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921d253bb28so7018116d6.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 07:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796918334; x=1797523134; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
        b=hloF+GDMbrnUcMeA/BcIqndfdWyJeW/uhgyohSjR70jbguSsAiCAoRbBCslxA4SB/a
         8CizZrPvgX8/h0s3glEBYoTw4V3XvQ04mAjfxLX/jNRvkplf8Ccj7hFEi7rKnGix27WS
         wM7G8hcb35SHEMiWyRwYiXytrqbSFJgnBS6kMiROwpt1qrif4rDpz4M14omQUKORlvus
         2FGJj/4rUfcRWY4M+3KEdkYRFpVmteUePBflqk7SI9c7jG3Pfkn1vMjhkvgDjyok+dik
         FBbCcbcqA76dDAddkGmYD12WzUGtI0Uk6RVkIhX4OAfCImwL38QP0eCt0FqYmUVR2UyI
         sSug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918334; x=1797523134;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
        b=YO6So03qGnYd3mgy2Li7l/0hGO3jFUEIAec2JBWC1eXRWRrOTsSzcAzolVTnetXWo3
         PlvlcjyiV45ywVd2zbmDH1UPSv+XW26MwVXkGVG/ZNZC4qJ/CX26mJ4XcdTP9dlBO84W
         v+cei9Z48vHPWLtFq74cuGshgBhTSqgKO05lqAGucjYXB300Wva9r0tFvlPVxnRuoHGe
         VvhkYEj2pEo6fF7UhJKZkz7fHz8idwWeLOWAmfaQaSR37lz5psdG7Ww7kIWOD445mMws
         CuEyvjzMeahL4avRDr4CZFAA04QsuX62IRxFdld485jGRHW0z8cAeXP8ZA1NG9+vpiny
         v9EQ==
X-Forwarded-Encrypted: i=1; AL+hErG6THsCiSwk8SNGlIUyc0ZFhfi0kbHHuIi/AGGgvLGgKgh1jXTN/h1E5em0aRAuciR/XyOsXKtfEKhTkIye@vger.kernel.org
X-Gm-Message-State: AB4q+uGgdIyvMqat/CqEQT3HeXV0fInJ6c04GnlsVxcxIgLAkqV7STv3
	7eRBXuOgmOBxy/19pS3mqHvap+YHehjYaIUk7hnIzKpDglkdARz8TESSQm4bVi5Mays=
X-Gm-Gg: AZFdTZd+OQCjLQzwUAWjd7cPjnv6t4A8AAdjoo0RerL2pNNtuy7+zcG9Vkm0EW6B1Fw
	0KuBVLwJ39keUQr7WvhghfwkwmaL63OPuwcUx/wQBCiF/N6KlnJjA4Wug0DRnbhD+cnJZ6ZtoPy
	iMydYhOhmfdDLHO0kpHi8vrD3Ivf8vkVch+mgCfnhpUUkq9qvRnURmK5IZb2fwG9PFAEGO3ZDEo
	KPF8R1l6jyNaQMexN5iSdLMm3h+wxo2BtKTQNpUk/9olsePnbQOg5m13y8yVZeGjOQXvs+OA0R8
	tn27EifsEQQQDOxqqH9+yQMKSjxNOghPHIRVQBvotEypuh/edbCzoYA1fuM6rX1W+WeQs4iFaxK
	kz/oHfFDx1IFzq2tx5Z6LkJCMPjIfqJ02mtbCdw4TFrAgsc6aaPn4X26M/l1OmSIZZ6ZJATjgsV
	OJSdcGd98MhvPCxyBylERall1Nz8Qd3vQvEorVpR5if244PdpLzsFi+dSiP9ekvCp+PUkF0L3Gu
	w4g8Srxx0Lug9nYSdm+0Ax8e6/4pg1+5G5O0XwQnFnbBedRn0MTRb6YpaljuKfXWBBoh62m45nG
	z8JOQMpJnlnZ/Lpq9esxc1XVWz6lqpQfbPeFX+6+vMFDtkwsKxXmBqpA1Oae13rCClNy9JnCvH3
	HKxWMnm+s3g==
X-Received: by 2002:a05:6214:19c4:b0:921:f096:e47f with SMTP id 6a1803df08f44-923c3714301mr96461136d6.48.1796918333720;
        Thu, 10 Dec 2026 07:58:53 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c319ff58sm44264486d6.43.2026.12.10.07.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:58:53 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbgXk-0000000AGvR-2Ie7;
	Thu, 10 Dec 2026 11:58:52 -0400
Date: Thu, 10 Dec 2026 11:58:52 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Daniel Gomez <da.gomez@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Corinn Tiffany <corinn.tiffany@inria.fr>,
	"Liam R. Howlett" <liam@infradead.org>,
	Philipp Stanner <pstanner@redhat.com>,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	Samsung GOST <gost.dev@samsung.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: Re: [GIT PULL] Rust XArray for v7.5
Message-ID: <20261210155852.GD1855835@ziepe.ca>
References: <20261112185748.8877-1-da.gomez@kernel.org>
 <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
 <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>

On Mon, Dec 07, 2026 at 05:59:01PM +0100, Miguel Ojeda wrote:
> On Mon, Dec 7, 2026 at 10:33 AM Daniel Gomez <da.gomez@kernel.org> wrote:
> >
> > Would you mind picking this up for the next merge window? It has been in
> > next for over a month with just minor conflicts with other trees.
> 
> Perhaps Matthew does (which I think would be ideal), since there is
> still more than a week until the merge window.
> 
> So I will wait and put it on top of everything else I will send if
> Matthew hasn't picked it up.

I looked at this and it just isn't xarray. It is a perfectly fine
textbook implemetnation of a fully locked radix tree, nothing wrong
wiht that. But it doesn't provide any of the special properties or
unique design that motiviated specifically what xarray is. Nor is it
clear it can even go in that direction since it has already made API
choices about how locking works that are perhaps inherently
incompatible with xarray?

I don't think rust should code entirely different implementations of
kernel datastructures and then call them the same name. It's confusing
and stands in the way if someone actually needs real xarray down the
road. eg because they need to interwork with the real actual C xarray
struct as part of a binding.

Jason
