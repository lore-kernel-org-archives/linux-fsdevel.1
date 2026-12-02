Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201814;
	b=qQW0/0RvGUDul+FVvrPH2Y0aQ5H0UCrSGoOJ4ZYyWF7VSb7k/ACd3RmxV1Ncw/m3yidT
	 EhD0QLAEHLhETbjFPZcXajkQyWcMHAOPk2u1QGbOtBAK58CCqTYtkHQs4zbZIJExGkZD4
	 9ZlHLSzO8P7RMXVVLjHwXVRb/gCSC/i0IgW3ZxCjmv7zsuCiG1fiwNZQrvfAFRg1n7JHt
	 wOHcFoGndcPVKYPCfQ7/un5auD8n8zT+sG1TBlcTZWpzJvy7KiM7Kzeje7ylN+8jrZXOg
	 3DJ0dZsWAvjcD2LReeeuPqr1vjnQWZDXcs4JjMok/XtF5b1QIO/xYI7RGidlyJ4Iiow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201814;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=oMKx1QL2gerc1V5x9eun1Mva7b33M6/r+0ucGlElgXQ=;
	b=W9PpHDu1R1Cf82ogGJSpjzYi9fpiTtcm9nEUmwidhzIGXXQLZJsFDDkO5/4qT5mvKy9h
	 8EH9q3MT3f21T3c4Wpdsc5suWAbqBtY+tyua1k0mHhf62WTmHy4dsAVkzNoOd3LCqETnZ
	 UgHAdqDbM9lYgmNwCwPc4FQKTthsmhEZh+9029B7tObgVEvQBvWajWtKN3Zhx4COwFFdO
	 CMxcRaDcXCxZAK1FlqNSKRxljTpmCpEbupafq1vvKikgMvgw/YUVqMWVCbv+QKnNAlHOM
	 tYmG4dcdL9mATKGL6jRiNX3+jpj+29CfQe9R9GOCK58vK7hk6s/YwDxpCe5IdZBAT6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoLcIIrL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7E9606A325;
	Wed,  2 Dec 2026 08:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoLcIIrL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0591F00893;
	Wed,  2 Dec 2026 08:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201814;
	bh=oMKx1QL2gerc1V5x9eun1Mva7b33M6/r+0ucGlElgXQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AoLcIIrLY+1rt5ZN7t7g3fO2jyBVN2OAtwqPf/VAw69iI6p6ZkiEOkoHp5Ur8yMOu
	 XfakCh+0KRXuMVR+TIb8wGX3pg258yWwH6tx/Q82il39uZ3CfCi0KYYRwCsYsPZ/a/
	 ymH9JwPrp3Jtd6POLFKncmrqLtsaVci15ga62nwuTy6c0b7vVx6rnIK0PkmFkiZVvg
	 +1hXmklQvxA49KF+K0UjjdNkDehFMXNVKxw90TP7r8Bagq60/zI5f4KC695vL49KL7
	 +8oLYj27X+ShM9jspAZWjNPZHcg10eK9biX1J0B7PkGTDRRp/Yi6vFq9+j0EFyYyNh
	 60yQ1OWoue9sw==
From: Christian Brauner <brauner@kernel.org>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>
In-Reply-To: <20261128140636.41-1-ndokutovich@gmail.com>
References: <20261128140636.41-1-ndokutovich@gmail.com>
Subject: Re: [PATCH] nsfs: fix the ns_id_req kernel-doc prose
Message-Id: <20261202-mitgearbeitet-barthaar-zusah-f3bda95a66ad@brauner>
Date: Wed, 02 Dec 2026 09:56:50 +0100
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
X-Mailer: b4 0.17-dev-04696

On Sat, 28 Nov 2026 17:06:35 +0300, Nikolai Dokutovich wrote:
> The paragraphs describing struct ns_id_req were copied from struct
> mnt_id_req: they mention statns(2), which does not exist, and a @param
> member that struct ns_id_req does not have, and they describe the
> listns(2) cursor as a mount ID although listns() lists namespace IDs.
> 
> The member descriptions were fixed earlier; describe the cursor that
> actually exists.
> 
> [...]

Applied to the namespace-7.5.misc branch of the vfs/vfs.git tree.
Patches in the namespace-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: namespace-7.5.misc

[1/1] nsfs: fix the ns_id_req kernel-doc prose
      https://git.kernel.org/vfs/vfs/c/1a2014feff91

