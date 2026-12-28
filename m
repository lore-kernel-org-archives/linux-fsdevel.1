Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438727;
	b=jVeY8FVuUGHWJ7RWQiurkCBS/iQ8qfLPNlgFc4IlfU/nH/4LQz6b/T7jn3tAw7cG8E4M
	 jMQLumHpSm87oVfH7t19Oa/GJpCLfOyqfqvhl2QUyTIjuXVOKqvzthiTynNETx7xiVifX
	 jUz0zaxvo6GIF4N9y02sL87hOWRiW481B6Ry9C3X0aWtuDMIngEfpi1o78oZfMb79+/mf
	 OGyMTJjrSIXlErGrW3qph81Ce1KZT+OsVvkwZDQ3zYLD356U8vDSDw6TYS0vFAQib7eQB
	 7QFqgjE67kP49g1YhgRCsSY2gjGTXsKbs/PidTdmkcDhC7vJyUqblsbQUes2siTi6Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438727;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bH5vhjkAt51zJ4h+pQ9pP5Eix2K0tLa8MsQG07YfYHE=;
	b=FkAmwwiCxJ1vTQ9ZQqW9ItHJ5U0crR7pv1XBLKTbmv7lwJqoY8yWO1dww1PJDiuLOIgq
	 LjaLe9kKWL4W1b3O16Guj16sGxgWCFQWGi7eqO/TkSAgxp2Vik4kAbFT3e4eDGelzGrTt
	 ayVZ0h4hPLC/+6FzNhFtWZrwx280CuRaSMRPZulIDAJ4G9X+MZsIY/LnT+wPG7TyifvkK
	 RttA7ux3ODjLFT9vevoXyj0Se8eVq572xo8m1m/C/PPxCTOpYvd7UN8HpQvrR39L0j62x
	 tkwBHkndQLF/IaINBOWEA39dsoN9lJ3bnQwVlx3hSJA6omcjk0E2ombpjqHrNj+u0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Vq8+T2Dq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1210606A31F;
	Mon, 28 Dec 2026 06:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Vq8+T2Dq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7785B1F000D9;
	Mon, 28 Dec 2026 06:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798438726;
	bh=bH5vhjkAt51zJ4h+pQ9pP5Eix2K0tLa8MsQG07YfYHE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Vq8+T2DqyIDPxhnwIW0HXQNBJ50SUIZP7dfCndQXXuhxjN6cC7etuCuNCyginS9uF
	 Se78gPkYKPljRWlzez4hofdCZZYmjY3IRxIEimhdKYmpxyae9FYkQXqDB7A83tY8U4
	 aSmNWVgMRKNfeR1g/eSz3vA62WtE0CNPG2+aHBOA=
Date: Sun, 27 Dec 2026 22:18:45 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: willy@infradead.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xarray: clear the parent slot before freeing the node
Message-Id: <20261227221845.003d9c23a01bdf9db6a44db3@linux-foundation.org>
In-Reply-To: <20261228060024.1838944-1-malhyuk97@gmail.com>
References: <20261212150802.177832-1-malhyuk97@gmail.com>
	<20261228060024.1838944-1-malhyuk97@gmail.com>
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

On Mon, 28 Dec 2026 15:00:24 +0900 "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com> wrote:

> Hi Matthew, Andrew,
> 
> Gentle ping on this one. xas_delete_node() is unchanged in mainline as
> of a79543c10b20, it still calls xa_node_free() before clearing xa_head
> or the parent slot.
> 
> If you would like something changed, or want me to resend it after the
> merge window, please let me know.

It's on my radar.  I spun up a test for this, confirmed that your patch
makes the test work and then I ran out of gas.  Two weeks ago :(

Let me send out what I have - please review, test, comment, feel free
to take it over.



