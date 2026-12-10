Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919707;
	b=lst7qpsR24NYzGAQTTCZsCDP48WWuRr+igIoQV0QkWZQFSqyMv6fWqGmv9MKm6ItUaSJ
	 EzKMd1hFvSy9L+baC2Q5GzJvCNLfjnEfNC3MWSu+QUrI6CGWb1u00A1HESJczeLSzCdg+
	 2Tw6AVg+J37+Rt9SPyI+QOY+CM8qbfv+5g3/ZuzYp6iD0rJT5XsK5Xx9xowAy/610vRAN
	 oFPvLmb4VHQFnThkSfj0nuiqh2XUaHzPZ5JCeKVgOtvMyA6ZCX5guHCg8bgZEpj6vYNfO
	 /QgJhGHK70NCkQnm4K9+ITuG6XnA6izZF6qU3mnt6zdbG6INavIokrr8vlvsQ4AKkTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919707;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AepZ61Xv4lN3KOB+th7j2A8777E0KTrer5XlcOK9ROs=;
	b=NVlIYnW96Sh1NauZeZn6XC0NPkUrL9kKieJes1b6YHkuvmZCUFUhQIkr7P/vo2lG92y3
	 2INVCZvNSWemq6MzzACvCSvKdBtRzCg8+5p2JW6qsVhkHM4FZ2MTuZeDRDKwFgvJt7zq2
	 2N01SA9NVNWBe9UDv68s4f0q2+RyG4ZKO1sJ7CCKCxmEMmi53feDR/+g6vtf4aEV4XqRU
	 ix3bR2bXZd3nhnjhgqnfA+2eBG7QfAcWlsI8Zw+iUUtTDp2S2Nqj0L1n3G8LKdJJ53DUc
	 PcYoxr7Guf4x9P2zTUVPfxu5b1PQgwBefAEv+VY8AAaSu1Ee7UVtD7CKBFvLKOOa7Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2PsjYLW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB48606A31A;
	Thu, 10 Dec 2026 16:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2PsjYLW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EAE81F0092B;
	Thu, 10 Dec 2026 16:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919707;
	bh=AepZ61Xv4lN3KOB+th7j2A8777E0KTrer5XlcOK9ROs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y2PsjYLWDkH2fERLcjIrUSPWkL0iFg4ugR1GaBNoeFgiXlL8Vor67HLprEEdh6B0D
	 KseI8lXZzYxQQZy14+JN/k0DEC4kTl08i+3r5LNRHJzcrweCR6rrL8jfnUVl+xQCN6
	 oz156OrwGr1x8lLK8O3xOfh6+2PE4Nr91TuSsDiN9yg36qVwxl36XTskckQK6u+hqy
	 //qmd9FE2JusX/q3s3QPaAR+aXxdrGkHGNRJ1S+M9lzP61txLPBSH/dYSC8riEEPZf
	 L/9xnj3b50eMXvIBh/7hNWxPyr7yCCdUJG5EXAvBuyNU3ZJPBmo1Q3+rMLY7671Jdr
	 hDyw2k9UC4eNg==
Date: Thu, 10 Dec 2026 17:21:43 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>, stable@vger.kernel.org
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel
 buffer
Message-ID: <20261210-super-platzen-parabel-12ac5c1962f2@brauner>
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
 <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>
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
In-Reply-To: <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>

> since this is all on you now...

I feel threatened...
