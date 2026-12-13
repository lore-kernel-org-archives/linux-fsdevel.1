Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158288;
	b=2T3icIPPknMreOtjgWo8DweaAkBEmTza+U+GM232D9Iw3bIks/ns0jrQexRXI1WJglFD
	 BN0S3IdaFwG65acj6JSLLWvWF0WadmgLqzQddA/lKMq5x3OrSRJPLfpwV4FH33tjYaUpX
	 UhGxsEfq0TrbCpGFnAsQZYPQijkuMMyZNe6X3k9nghpmUwfZk21HqgGWtBz7J72kifsRz
	 0jtJku8Cpnxgi2g3M4uUpxxKr/mRl7CYu1C77yrhNZ3/KoT25Cswtw8sjKe0eYZaLnCx3
	 lFHAuRUi95ujSr76bFU9RZbL2RKXRg5QxUEO4j9qm2SUSr3xQHa8/bEgxCos45wZ3sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158288;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ra8dC2MxsNtOb87wLgsIs4tUs5kIsiB+S1ELFuR2rEQ=;
	b=1n/kZ/s7bXqgkMHHeaw3AFIFVmdBn52gOnNK4EcvZwC13ik72Z9qtvs4FqcRYiQ46cfC
	 tJDIrtrCeKhMLdYxvj3hdZbzrBGuARVUcvAv2V/lFPNxuz1yBWEcsGnY75AhmCA8gbBI7
	 QQ8tDrBdo1qqT+owvdQx6J/Y8Fjj6kjN40wAqtHXYWknCexNq8MrHnVdHjfaOUkRN9Tsy
	 S1HqieWk5eVm/lKcBWtcoUoish/VZpGsEgBV1AENfaTyg4exCOwpw9ETD5Y037nqDNhZO
	 G8nPNFf3V0YqmieIeqTtrT5CSSRLS36ksf0ryzRwUFVMLLCjmH603lUt4FINUCFX3EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrFwIq9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15905606A31D
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 10:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrFwIq9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B2F21F00936;
	Sun, 13 Dec 2026 10:38:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158287;
	bh=Ra8dC2MxsNtOb87wLgsIs4tUs5kIsiB+S1ELFuR2rEQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JrFwIq9ta/fDvD7dJ1xvDJmTHNhgZJ+XHNMq90mdV/0E9gT7j+VrJYMsAbUr5/eb3
	 rH8oBF31rwhmFLUnUqh0hkIJVyTJUMNis6T6rKVPIDAPcNFVVla97EI6SQqbc9nLPp
	 9Ins1ek7vJWHBtbFyecyp5sQIYUIwOFxNOtYn8Yt/rbFHJqSi3jrm82byNXkCpgEXt
	 fMH0GnvpxvL82bXWqncgF72byQZvqrBegFLhcwR7PPLdFIggJB2cVuu+MIjqnZlaJv
	 o9ErEuEt8KXko2enBRW+BtZvTZgK+H+QWLnNr1pqYXIv5gkfAAZzn6T7GopQIkXetZ
	 HbAXhT2+2VaAA==
Date: Sun, 13 Dec 2026 12:38:01 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Thorsten Blum <blum@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	Rob Herring <robh@kernel.org>,
	Florian Fainelli <f.fainelli@gmail.com>,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] init: fix early boot crash with bare initrd/initrdmem
 params
Message-ID: <ax51ie6Q0KaOFVK5@kernel.org>
References: <20261212122703.283531-2-blum@kernel.org>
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
In-Reply-To: <20261212122703.283531-2-blum@kernel.org>

On Sat, Dec 12, 2026 at 01:27:04PM +0100, Thorsten Blum wrote:
> When a bare initrd or initrdmem parameter is specified on the kernel
> command line without the '=' separator, early parameter parsing passes
> NULL to the corresponding handler, which forwards it to memparse() and
> can crash the system during early boot.
> 
> Reject a NULL argument in early_initrdmem() by returning -EINVAL so
> early parameter parsing reports the malformed option instead.
> 
> Fixes: 229c55ccb487 ("arch: Move initrd= parsing into do_mounts_initrd.c")
> Cc: stable@vger.kernel.org
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
>  init/do_mounts_initrd.c | 3 +++
>  1 file changed, 3 insertions(+)

-- 
Sincerely yours,
Mike.
