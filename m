Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117133;
	b=IDBuOHliczcj2Qjnm323Zz5zzYPvNzG+oFprOWlgcLgIAzkKJxk94xaCr84wUe+KC3wS
	 33S1y95S9zPKxR8hSKIvRcFENZ2DUKv7XIs/+orFddmM+HD9RWcf9i4REMSCpqrvXUoPC
	 a3dS2XakSQ3xmiVBdGpnKhlkjtlW63fAGa95qhuroHwkmBku7leAeZX0EMTv6H5x/uSSm
	 QQgF9XEkmBZdCiZUCpuc+xSEaJovK4fwSMnXfYej3aI0KMJaGyd91JTFk00Gt+hZWMgX9
	 3jB/wlfMwwXMdP09lMTJCC64suqYeXLRh6szw/m+2FhTq4JoF3YhMT9g8OI2rMvZAug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117133;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=fUU/VEEbImswZjDL3WmJuMSP9sQl0MoNGbBzcEAgsIg=;
	b=lzLwst7VQqNgkIrmABfTTKDIXWvDepXSYu0CyEsVkOF0xK6dBZWRM9sGJtaizrf3WndU
	 i7RwBk9Pf3+AO+VeO60wV+zPeUHffRSZFy1C2Rrc6Aj5xd4cUqSwGZ/+Jq4l3K5uVHept
	 IhQxu2mO526lszTAHjOzFvEB5+oUoFJuF+nGDzuJGaek0HC1ymQNXtj/3MskH/bbstNUP
	 TGoX3yIBaRzUgelmh4tbqwXXirXvFFCxJl9eOH8g0xz7C8Ug0NgnOvsNBJ5fqr6/7hmxA
	 LKIGsQhU0JbfmmVYKcf4/yOdBtB8hP51VgjvJ6UnMKGMDcJruEDUiVROrRop+X6vkPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqiXyRUX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E8E606A682
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 09:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqiXyRUX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334491F000C1;
	Tue,  1 Dec 2026 09:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117132;
	bh=fUU/VEEbImswZjDL3WmJuMSP9sQl0MoNGbBzcEAgsIg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lqiXyRUXglQ06FA+RZM9B5euk4zHgxucsujp9fYR0b0SmNQRsZjjIBbLjZ5lBySzT
	 sby+vCZts9GfwvRlCXNg3mYtjfTBgqlTAsGU9ACa+zL9qp+g/9QwXENQjkCWGDr81N
	 6o84190yCavXuKLlaAat2XgKd0GNvF7Naq9eXTiYkRItYL6Qs49Zvjl2ivxPkV/tbu
	 24QiNnvTUxt6o9QhMySZ5wDADoL7K+uUnxxQsY0/T8lf8wJsvKZHVtnq2mGgKSbkUR
	 Hhyqh/tW4nYBKyf1s31089hzGIU9wiGidfIp6WcNAWMkKWrkojI46LxSZJpggBi1Dt
	 BAzO608TAHTfA==
From: Christian Brauner <brauner@kernel.org>
To: hughd@google.com, david@kernel.org, akpm@linux-foundation.org, 
 Tao Cui <cui.tao@linux.dev>
Cc: linux-mm@kvack.org, baolin.wang@linux.alibaba.com, 
 andrealmeid@igalia.com, krisman@suse.de, linux-fsdevel@vger.kernel.org, 
 Tao Cui <cuitao@kylinos.cn>
In-Reply-To: <20261123051629.2547645-1-cui.tao@linux.dev>
References: <20261123051629.2547645-1-cui.tao@linux.dev>
Subject: Re: [PATCH 0/2] tmpfs: fix casefold flag inheritance and document
 mount constraints
Message-Id: <20261201-monitor-teebeutel-blutplasma-14bf6afe26be@brauner>
Date: Tue, 01 Dec 2026 10:25:27 +0100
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

On Mon, 23 Nov 2026 13:16:27 +0800, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> Files created in a casefold tmpfs directory inherit the
> directory-only FS_CASEFOLD_FL flag, which shmem_set_inode_flags()
> then rejects with -ENOTDIR on non-directories: the inode records a
> phantom F flag, so the value FS_IOC_GETFLAGS reports can never be
> written back and attribute changes via chattr fail, dropping
> NOATIME/NODUMP from the same request.  The casefold mount option
> constraints that commit 5cd9aecbc72c ("tmpfs: Add flag
> FS_CASEFOLD_FL support for tmpfs dirs") landed with are also
> undocumented.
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

[1/2] shmem: do not inherit FS_CASEFOLD_FL onto non-directories
      https://git.kernel.org/vfs/vfs/c/2532f393a4ae
[2/2] Documentation: tmpfs: document casefold option constraints
      https://git.kernel.org/vfs/vfs/c/275acb3e342c

