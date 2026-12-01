Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131411;
	b=2tlx2vyor23lWFm5r9uwsFMLkLWO5up4awxyibzjTExTcGGDT3L+zVPWdS+DtpYsmnyd
	 LTBJ7vAnLjP48H3OXQuB7UufU3n82viFcgs2DbDFB4kPXwJCGxjXMoWxVeeqJ4CmYin3f
	 J8BElTd2xXBPuknsRjLrtmIlaBUOeWJPwESJ3rTK5HfNqWnEcuGRYcTpP0/KJDtuTT6Zk
	 t0aZmvzyjagT8uLbv6WI3YlMtJilCBbmoPVqxZM3Zr2NFaYb6ZcVC4M1TsUKggTuv2Nke
	 +ZDKHOeZB8obTNCjvz2nIPCdqm4qGU6BkAinSTrHvRdlgvlva8qR7KG6TEm1XucaIiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131411;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=n1ofxw2au+X1S0SOsHGxlAjHFk5R9hSvbJnwqFl0AgQ=;
	b=kKzmKWO8dz7J5srWHGa3ueNKE+mzR9IzwsTngdbCUytwxehD8vLKvtXE2KuWhTOot4aZ
	 UUfvUluVkufyOTgA+nqdudJHFsJcL9O1YYm1iS94+fNZFBa4yqIMGwtMasGBmL1mgJi8t
	 8gDSfJmDUEdGtpfpbDDZ2PdWvOJT1ueFFkg1cyqu+nAvxsIFVDJmfVTYnUKiGiB5Ga8ed
	 vY+IE2VBhWPfWb80+F0XavH5BlOYSD1ghDfK2Vp2MSLVrJ3zFHEBCAeZXEjPPeANUp8QY
	 A3cMt/3Vz/KGuBrru6vJnEjg+BtzRIKXw3SfKITFHDSSKRUBOKVu1LjI28/ZBuIhqug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyE0eWsr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B37606A325;
	Tue,  1 Dec 2026 13:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyE0eWsr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C56091F0089B;
	Tue,  1 Dec 2026 13:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131411;
	bh=n1ofxw2au+X1S0SOsHGxlAjHFk5R9hSvbJnwqFl0AgQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dyE0eWsr2X+bD3NTd+V63ojdDUceOmCQ61d27rOZIa7CRPBXVe0cHYsYCb2arQQWn
	 K6GlUr5/R5qEl1d5rAqytzUYjNzTwRR5fGFHh4jW17FBk80NsojUtmXQq4dnLHpboZ
	 /t+aRLTFtwJW2B1OkDXZbcgTpxuo0bYfP1l+7MTBeEW4ANXWawjxxYPYJZqHneSZme
	 g5H8q4HqFckqzbGe60N9iTdwjGMQo/BCcQKnLxXkIGW8wpKDhIhaYgM0xEqbZsw3hh
	 Rt2BhJ8dh9CjR6QkvxuVrZnjsfC/kMDWYhQdBXvy+1sJYBHp+olJzd+jyu5dmqGjwv
	 FGx3cNO5AahSw==
From: Christian Brauner <brauner@kernel.org>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261128140623.19-1-ndokutovich@gmail.com>
References: <20261128140623.19-1-ndokutovich@gmail.com>
Subject: Re: [PATCH 0/2] listns(): validate the reserved spare2 field
Message-Id: <20261201-bespucken-plenum-zwietracht-40178d98cae7@brauner>
Date: Tue, 01 Dec 2026 14:23:27 +0100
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

On Sat, 28 Nov 2026 17:06:21 +0300, Nikolai Dokutovich wrote:
> copy_ns_id_req() rejects a non-zero @spare but not @spare2, although
> struct ns_id_req documents both as reserved.  Validate @spare2 the same
> way, and extend the error-case selftest to cover it instead of only
> @spare.
> 
> Nikolai Dokutovich (2):
>   nstree: reject a non-zero spare2 in the listns() request
>   selftests/namespaces: check that listns() rejects a non-zero spare2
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

[1/2] nstree: reject a non-zero spare2 in the listns() request
      https://git.kernel.org/vfs/vfs/c/c2ce25205649
[2/2] selftests/namespaces: check that listns() rejects a non-zero spare2
      https://git.kernel.org/vfs/vfs/c/968e23372255

