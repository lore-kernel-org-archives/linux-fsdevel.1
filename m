Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896703;
	b=A3iC71OTuExtePxeFkLasc41vOcpPAopb6Q7ukLanlEMP8SEnArphUpJyH1Rr+qMr3Mb
	 2d3I+BGCHk7388AyHYMGtyHPq7o6ym/TipcynNsAzl7/Ub0toc6+y2nCIeMDFHqJVh14o
	 FMe6rA+1sZzZheQ9jk9JHvt15DHCvA69pGyh9ZIxaA6iTccXIVIzWPoZIbzBQGqdvQAxN
	 NV9iHwAO2Jjr8L7fX22NaZnGR11ADFk/ua59wsK+glUGZeQRmxbIxyvuEzNn1NKidKLUx
	 /196A0burtZc3B+UEE4qG/u6EFB07kqsnPdhG1pWwINcY7POrUEjAGx0GVOyuGtdS1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896703;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=HtMClRVf7BVS+tcAXqFiltI22BMwNJUlFOwlg6ivUKQ=;
	b=KHxDwP2GtWQ/bAj90triMvr/KmHe9TvJMzRuZkVFo5QJNLWq8VMCkiR06P9YufuvvKOj
	 4fRUxwIs4d0y6wtwU8ZBOB1EkBWhSQnVEdpu4hu6px46YJYImG3j1F54Wi2bhl/m8mu0K
	 wF9gLTY+ljvgXhe8r7Kmlo5nUj2ihVJK4duWOIOnLJNOa4vRvLKSimObtIjgYvsnWA3rJ
	 nK0VII2CBIFixYVTEEhrrMTlZ9no0Hfpf7byULbtPliijKyyFHpVXJ9S1DDuRmJ0KiSSR
	 ihJbJ4/Lt9H3/hkKRCSbXLu8luDMcP/3pCJQjKwbR+6DU8d/qbkSDxoDcYyKdONmXBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6dAWbfK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980CA606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 09:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6dAWbfK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BEB41F0092B;
	Thu, 10 Dec 2026 09:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896703;
	bh=HtMClRVf7BVS+tcAXqFiltI22BMwNJUlFOwlg6ivUKQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=m6dAWbfKOUyZKh853RvKPXdF3Pj0M5DbtgiAPo35uqa8HcpcgMWRKU+Autf4uvuyy
	 0ZZLXZ3VKUYqOchhnDpQ8BoMM4WDaxhbZDuHGKlFHYlOX6US/ZHGlD/58DyA84cknU
	 i7+ve/uSBVHuYjQnHTgw3Pcp7VrHMI4Xya3IEq75KAPj8iXwhCTsol3pqq7RpLqCLt
	 esBWSI4Ld43tN8U415Str1PK6pQEQaOxcGIzlvAtf6BZPPIU76yUy3PF7iXEMfeReQ
	 KUwNU1E/1gINijI8a1Y7aXPh7p2qLyz++kqyDw64P1u37hJ0hZdpPYGkTPpwYFSt3c
	 RC9zQjzcsC5Eg==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Xavier Xia <xavier.qyxia@gmail.com>
Cc: linux-fsdevel@vger.kernel.org
In-Reply-To: <20261204144441.864090-1-xavier.qyxia@gmail.com>
References: <20261204144441.864090-1-xavier.qyxia@gmail.com>
Subject: Re: [PATCH] fs: mpage: account cgroup ownership after the folio is
 added to the bio
Message-Id: <20261210-quantenphysik-bauwagen-memoiren-1e663666827f@brauner>
Date: Thu, 10 Dec 2026 10:58:20 +0100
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

On Fri, 04 Dec 2026 22:44:40 +0800, Xavier Xia wrote:
> mpage_write_folio() accounts the folio before trying to add it to the
> bio.  When bio_add_folio() fails, the bio is submitted and the folio is
> retried from alloc_new, which accounts the same folio again.  A folio
> that needs several attempts is therefore counted several times in the
> round's cgroup ownership arbitration.
> 
> Account the folio after bio_add_folio() succeeded.  Failed attempts no
> longer contribute, successful ones contribute exactly once, and the
> bio submission order is unchanged.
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

[1/1] fs: mpage: account cgroup ownership after the folio is added to the bio
      https://git.kernel.org/vfs/vfs/c/92792f2efda2

