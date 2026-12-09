Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843737;
	b=KuXcKQsw55qv92w8DceafjJQKxIoyGx8dlGQj3Mro4dzj4gc8UH+SvVfB8MQddx5fVvS
	 um+NqTbDiq75v3MKuBU86tA6b7j27Fj8N6wOkMRvJw6Uf1oVoRn3z+PNu8EjDOhbSATMZ
	 epRx3FNb7g1MJZWDMfM0u8rCrcb9x0b7SbqSPNOgXLekf1TJWjVvv3iYGXeBfqq0GY+1M
	 4igRggFmg73ZSXx88QfwDWXXcMo0vu59qH5reQs7fIVF7DTlcYTtudxX7G6C/fXMLpcXM
	 vUebwgVS48TFqbrh7w30Wy1BxRXrDBViKoRD5AN5NowznzsrArXw0cBmFrGZiBjb4SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843737;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=d1+mf1fd/AJO5/f8nzZOu0mYtMNvROqvMSE6j3vfSD4=;
	b=nfr9m2ERTekcEqTtigrsXIMx8TzvjB0B5hdLGKX8CRCbZSw8ixAW5lt66YL+U9N9/oCa
	 qUslMGDrHfGNyN9E0F5bEIe6h17neGcJPgm+vlmesWGtghPsRaxEpv6D3x1WyrlmDQhPv
	 0+69WWNd7Im6RdzgMUulBVphtkx31CqIOeGQ/BxN+XHy1XFM76T5ojcGwS+v1dLMI6GH3
	 l+Ialm4Kcg40P1GDjvdVV0sRD+vgdJr1SQNcKjf6RRswh29gnmElYhSvfTooH6iuwX2pF
	 GYznpgPgCou2q2mtQJFI6UiGWGEVpgne+2ujMDhGQXunKKUAhGDVYbrzsqUqMpC+LBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV6BU4sx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8BC44606A31D;
	Wed,  9 Dec 2026 19:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV6BU4sx
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D6C541F0092B;
	Wed,  9 Dec 2026 19:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843737;
	bh=d1+mf1fd/AJO5/f8nzZOu0mYtMNvROqvMSE6j3vfSD4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AV6BU4sxSuxcZYpxR6aZg/TrtL/3f7NSHa93Uzr+A5Dz116rO8gd/wwby9LlnCJ9Q
	 BCG3N7hwAASj8w5ua2yDs3JeccAZYVU90r1Tn6MWgFB0I5iI6UwrvLteYXx7XlFLGw
	 DKyZOnyCpkGEF1VaGVWrECTXDNF1OCPW0ox/uGg5jtwJqLgX/SH2YMODGlwLX8yJ92
	 xQkcS+lxh1Z9FWKos1kVU0bzyoHNbO9kbA9HXrv5goswIIiwOFiVQ1Wg5ivruBqC+z
	 zJU5jTg5QUzGtoXwVoihRn72NhfWOnbdM8WaV7oDT0RIrWauuMvM88TyvGgQGnF2ue
	 x3rkjzWi5n/Ag==
Date: Wed, 9 Dec 2026 21:15:33 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Christian Brauner <brauner@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	Andrew Halaney <andrew@amutable.com>,
	Jeremy Bingham <jbingham@gmail.com>,
	Tahera Fahimi <taherafahimi@linux.microsoft.com>,
	Serge Hallyn <sergeh@kernel.org>, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v3 00/90] cells: a container as one kernel object
Message-ID: <axmo1WHQQGT802Wj@kernel.org>
References: <20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com>
 <axmlaLoAthLdmoP9@kernel.org>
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
In-Reply-To: <axmlaLoAthLdmoP9@kernel.org>

On Wed, Dec 09, 2026 at 09:01:00PM +0200, Jarkko Sakkinen wrote:
> 1. Read the LWN article.
> 2. Read the source code.
> 3. Wrote UCell uAPI emulator (runfd() + BPF LSM).
> 4. Described how bad idea Cells is.
> 5. Described how good idea actually can be.
> 6. Played with the idea of Cells-over-runfd().

I still find the relation with runfd() intriguing, or how little there
there can be contact with any of Cells. They are different types of
screwdrivers instead of being of the same type, but from different
brand; and the former is probably what we prefer in Linux.

Br, Jarkko
