Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241491;
	b=nPspv8Vk+Zy6ntdmz2IJJRTLpm7iMBxonojUFqbyP35j3nfpmvz2bovinRgfGn1oIsmc
	 39kAuIcW2rEBmA+9x79N2F1phSqWh2JMBjOZioow/Y+69349fma3dzoUWbUIjUb/29F+g
	 fPbIZ9nLXOjEbtIR3FjJHC78AdJpovaADzPTHMYQoMemBXJHPORHloO+Ktfn7HxlaYkrh
	 gnRf/LAgtotLteyVqx29CaWrOmk8K+QVsRljDyOQ6KFR0cSRA56j1DJme+Jz+m//HdOdw
	 o5YtqrpEStkW6LHOqjeD9/Xn8D+6wa+lW/Xlx4nC3l1Y4CVO7hBO/xA2XpRdrNrnqqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241491;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=cUei0uBgzPxEdexNCHjQtup7dIzTdC0LBO/hR52A1QA=;
	b=Sl9FHIcSRDBXQefXXyBoWS9yTuuwUNJ/yoa5QNs7DRHlyiu0YvgPAN6g/U+3nrIxc+vu
	 QwaVjpwcXK9BTglOp8fzJLSRBi19kpbrYIFKQtuWRaA7tr7Dvo6FWALt3Ca6LlVtd8mn/
	 Ypv6ZzYEcvoF5AFIkasx91NkYj/Li2k+y++QcYzm40EqyGYs1XY4CpesWQU7Ka1jybTUt
	 3pkAkgurZpkmkqK2Y8ZTH+BSPvEizg8pU5kGnitUH04thXx6BiHo9TZ2CCjuGtYb5UweO
	 lxykMJkj42t2Dzk2+5oseyXdW4EICodtEtmBT+8rajqNOT6xbUVrm02jrihVuasubZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFimg+tx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA55606A330;
	Mon, 14 Dec 2026 09:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFimg+tx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7B4A1F00936;
	Mon, 14 Dec 2026 09:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241490;
	bh=cUei0uBgzPxEdexNCHjQtup7dIzTdC0LBO/hR52A1QA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IFimg+txgJQHehMW9W2liz5ANGkQX3AoJcvWxsjm18PQ+83+XZBp2hcGcAzNyEzeh
	 Xk8XAM56sF9Hg1qw1Kr/R7qjiBeFtpJSWSLd6BXnmD8b6ivXvqQQuR8kMQZXWQ/vpn
	 mAwCRS98HENFruM5LR45/rOM/3Zzy+90sx+DZh7RIrjutQLUyv4vP8+aUtP125oCc0
	 RXQEBx1w9Q4ReepGWUp+GoLYafInUjKtchqTEHbnV5ZwwixgBYZNN9I2GqXBroR7Q4
	 0HGwdRWMRbUd00s8zeYTcrm4RYvQv3vDfO6jY4hwGdn7ozL2p6f6HsrgLpCB0r2sdf
	 aPNp3ljQhwlmA==
From: Christian Brauner <brauner@kernel.org>
To: David Howells <dhowells@redhat.com>, 
 Nilay Vaish <nilayvaish@google.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261124033740.833270-1-nilayvaish@google.com>
References: <20261124033740.833270-1-nilayvaish@google.com>
Subject: Re: [PATCH] watch_queue: use page_private() accessors
Message-Id: <20261214-lehrstellen-formieren-ahnen-5c6977a83332@brauner>
Date: Mon, 14 Dec 2026 10:44:48 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Mon, 23 Nov 2026 19:37:40 -0800, Nilay Vaish wrote:
> watch_queue records the number of the first note of each buffer page in
> page->private, reading and writing the field directly.
> 
> struct page is being shrunk as part of the memdesc work, and its private
> field is one of those that will move. Direct users have to go through
> the accessors before that can happen.
> 
> [...]

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] watch_queue: use page_private() accessors
      https://git.kernel.org/vfs/vfs/c/e8c6d41df27c

