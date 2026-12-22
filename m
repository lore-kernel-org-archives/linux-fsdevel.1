Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965519;
	b=N0NuGwnsBUqQc3PugDQ6dQY9n/1fzkYfnyo6M+AYhN4wovzUPsByQdv8JgOCrrv6JVpW
	 TbTyPMJaKuGqpAc58sOAmL/i3e8CzRUVeTKzzywZgp5z/72jud2HpAntuk2hYGC95shpD
	 IJo4syDTlO7x3UiPEvN9MZvB3jtgYhLk2hrhJvs5kNWwr14OC7khRMYgTmBHUDpuIqRbd
	 3OmS/g6ZKY0DZ2OjAuVjbRw8v/MHH47uP5cXPgcLwMA89Okl7xYSfLq1J1X7nyn0MYVIB
	 W11maszx7fh90wyyT7w2SSPe4ozTfZt+M7W+CnfzgoecigFRt0IJ7jgN2jnlTlfIfmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965519;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zjluibosF4k5xQNRz7dNoKiEoH1eAal888qmzOetMXA=;
	b=qIQHsureVCV3UWwnScGk0xXkpRuZFXxF7BY+faCHUyZHpJ3MmbSiCf6QT4IQiynaaU6F
	 Gsl5MgvrAeqy3QVwImTJlLGF0iNBrdXF9Cij+6EB4XatJRSvRFpRCt88u2BP4JeEBFSin
	 0vExhte9nLBxz/CHoI5NG8GxPFB8eee4UaGiCUE1mlYROeIBPNZPRJMyiBg6aSphIabwX
	 26ziW1NQ9I4s9t3oNjNCg7bM7nPLc8K8Z/3imgNtHhnY8zIBag9AdGaBRYxxU55fk06qC
	 QjL3sEu+j/K/PoSnfvkXqsJCdppRehGDdmzVNSdFJLR4+zYEZT9b4j55oP+o76kXpWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awC2T+8k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEDA606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 18:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awC2T+8k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88A6E1F000D9;
	Tue, 22 Dec 2026 18:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965518;
	bh=zjluibosF4k5xQNRz7dNoKiEoH1eAal888qmzOetMXA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=awC2T+8ks1DYuOEPWeEKIrLbnN9IzaSYpmDANN92q/MyGmgOrgShfRjFDenZLqErR
	 IC+XYcre1TGc8exVIDKIbnYkkWhXiI1LX21x7sBBq0YWj7wapE7k6W968Qnx5AKwjT
	 uVFrXhQj2NitXQbZ0+Z6kT5AVOiUJLFyhjeIYy+m2Zd2i0CWZmVWwkBbIP5aulzhhx
	 Zad6j0BCHo46C5L0XISmu/1zFBxMpPwew6wWQ0SOR5p70D9ek7eIwR6TcLJLmpA14l
	 7YCvWuFP1wNa2Lrf94L54GBQ9DhvoZyVdf99hR06aUbVobyC3Uw5R9fkhDzNKpm9Pa
	 /JOxM3n8eepcQ==
Date: Tue, 22 Dec 2026 18:51:56 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Christian Brauner <brauner@kernel.org>,
	fsdevel <linux-fsdevel@vger.kernel.org>, jack@suse.cz
Subject: Re: [PATCH] fs: constify inode argument of inode_state_read_once()
Message-ID: <20261222185156.GE817903@google.com>
References: <20261222094639.461719-2-aalbersh@kernel.org>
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
In-Reply-To: <20261222094639.461719-2-aalbersh@kernel.org>

On Tue, Dec 22, 2026 at 10:46:37AM +0100, Andrey Albershteyn wrote:
> Constify inode parameter so that callers can pass const inode. Callers
> do not need a change.
> 
> Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
> Reviewed-by: Jan Kara <jack@suse.cz>
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> ---
>  include/linux/fs.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 016eeea5da5b..75626802bae9 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -880,7 +880,7 @@ struct inode {
>   *
>   * We hide all of it behind helpers so that we can validate consumers.
>   */
> -static inline enum inode_state_flags_enum inode_state_read_once(struct inode *inode)
> +static inline enum inode_state_flags_enum inode_state_read_once(const struct inode *inode)
>  {
>  	return READ_ONCE(inode->i_state.__state);
>  }

Acked-by: Eric Biggers <ebiggers@kernel.org>

- Eric
