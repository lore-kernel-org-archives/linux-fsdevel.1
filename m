Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947077;
	b=2FkEnGWR/T0J2xWJ5k8V0FNMQqD8E+HBkDk0WriQ9RVOhikmfbvE8MpenOVtHbQE+lkk
	 HrN4sRs6QFHNESD9h2KTIeZlqq2wMiXX4HCK/BBZcEaGpKhFFtBxewqUykQh59a90R/vf
	 1rE4N2k05oeooweIOZGQQDi7kpUKcxB6ZviN2Un5zXDoEnKPcxh7g6vcQmw6WdquHlSK8
	 fZx4II0zsSO2BenHhresSdPr8m05Xj/jqhzkKKEPVwAXUV4dCwnOebiT+gocrPtdl9qhW
	 pWRv/6i8rEfatYg7h+agTg+ZcdeBUsInNfkSgw/KT9KOl8fq0Nn/5LaxP80mJbVQMdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947077;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=SJ+Fqs2v+3cNI7FCKD8ED0tr6msg18EsPnaTr3jA6rk=;
	b=WQ8oGBLVjWpPks8LYws5mmvT33916WB+c1ekVLqBuxMyjkKziGmvZgfTm2GEq/Pw47WQ
	 a/numApEMNZG+3HoVRk7DS6g9W+6JBLXz7Lj/UnhXD9fBcSVTi4kUnVtdx1zagpMA/ixL
	 Rq0mY0PtTLbblbL9ijnOeCz2yFVYA4bXv23UJZwypSYaY9bPkrdph1mEKBMmN2adMfcvW
	 J4uCjCyDQ/ghA0P7qdXzOcIBLshrXmLG0hexHqoUP0MjchTIYg5afqEaq/rRQl0AVsJbv
	 qWz4HIqKHz591KELNDstQBKg3zSO6uu0GpD6ZC0r+KrKoDIET93G0ibXK1tGDuL1cDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgLsur0H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5356606A31A;
	Thu, 10 Dec 2026 23:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgLsur0H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4181F00936;
	Thu, 10 Dec 2026 23:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947077;
	bh=SJ+Fqs2v+3cNI7FCKD8ED0tr6msg18EsPnaTr3jA6rk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lgLsur0H6i6X+0ZeEngInWLHd2t1sKJlboPwzmalCoH4rVryT1rm8K93vwCxHRwAo
	 nCf7JCrX+8hlEEEerCxWcL+vltC2+W9Z0K0KCqsPz2eGdD2Q+SUgN3akdpbZ50iEOx
	 JjFvQTMRURafHb8y5VzDM3iCUJ9xWcl80JjtDOGb5MgT43P76y0LUPtCC3unteCIB6
	 ewSjVfqyz83XH55rRV/gp6VHYuN59FzYgWYNJs5Fou24oEnsMfxxuonXr4cZgG7zf0
	 PsommWyEN0baIPrU45OXWHXpj0RdTIDCFp6hMy1Ma11pjZzORQMo3pu2gyCTTJY3Bo
	 2b4QB1WoTPTbA==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Jan Kara <jack@suse.cz>, David Howells <dhowells@redhat.com>, 
 Jakub Kicinski <kuba@kernel.org>, Cheng Yongkang <teel4res@gmail.com>, 
 linux-fsdevel@vger.kernel.org, netdev@vger.kernel.org
In-Reply-To: <179607207060.562302.2730435649142138817@skku.edu>
References: <179607207060.562302.2730435649142138817@skku.edu>
Subject: Re: [PATCH] splice: clamp an over-reported sendmsg result in
 splice_to_socket()
Message-Id: <20261211-aberwitz-strophen-bauwagen-d2a7d93e4a33@brauner>
Date: Fri, 11 Dec 2026 00:57:53 +0100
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

On Fri, 04 Dec 2026 01:38:13 +0900, Kyuwon Cho wrote:
> splice_to_socket() hands sock_sendmsg() a bvec iterator of len - remain
> bytes from the pipe and then releases pipe buffers for as many bytes as
> sock_sendmsg() reports. A packet socket with a TX ring sends the frames
> of its ring instead of the iterator and returns their size, which can
> be more than it was given. The loop then walks past the buffers it
> handed over and releases an empty pipe buffer:
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] splice: clamp an over-reported sendmsg result in splice_to_socket()
      https://git.kernel.org/vfs/vfs/c/ee1c900b48c5

