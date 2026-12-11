Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001665;
	b=W/DY2HuE05otLnbKPgbXTmFbaz751sldwI2ZqIYXkYdpU+77EL8nzZVORtO0SfyJHSs1
	 W1Mu/AeGGO6+RZsQGhbcp8E6U2Fi2NO6CCg+ZDb8dS5C4pziqLidAPLndN9YFbtATIbQZ
	 J16oU+xz5NrDJ9+4pi9SCCtmJN3XtrafBH7f1eVqnGL7xG9PsSnGOC968dlustjdYVi/U
	 9OIuHo9tXJCBheerxoViBYDnyVyjlR/eX0JsBbRsPwx5KeNZxZTy5Kil7/3UaUABxUO5Y
	 R7vAp/2skVKEvUNhFRvyGL765maiGsuSJ7BtmBM9hJDtgDQgm6PV2xP2bxiLGmSf7vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001665;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=imeMJU6U/fyrMjY6wFn9uPvhzHsL1WbkS6wBV9/qGck=;
	b=Jk+we4b49XmeWaP6ld3SGTGL/1AkxZ/ga3PI7DMWOXzaSo605SDJpfJRvbV0czNhptD7
	 XE56KAWNNkL8SZm0tdpMPCkWSXyxnvjD5EyrZACgsbVUJwHvj9GW4PPGBg/l8yJrtDRIE
	 mQpwh7zwoPzW8wWrS6ii75+q47RjAfxCkHh2hXyRtphRv5gc5Th0xPoI2w9zT+f4ikTjK
	 pNdtwCbH/k/ZXbfdtixuaz+UcTWrUm6fJmhnsw9oockA0jOvJjDC2be8o9pxJ8LF44bWY
	 pknskjczmDupiAImqZ0mJSWnkmCBnxP8Hlh5uJVZJpSUSjWuBIYGgaf/W8dXDRXJBmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXyTZF5i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A59606A31A;
	Fri, 11 Dec 2026 15:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXyTZF5i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7497B1F01569;
	Fri, 11 Dec 2026 15:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001665;
	bh=imeMJU6U/fyrMjY6wFn9uPvhzHsL1WbkS6wBV9/qGck=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lXyTZF5izaBhFrB6nzQ+R90unp9JNxkBwUChKKwbjtlyvlV9jvln8prgMwDgsuUeh
	 ks4/YMa/V5ohK5TsfjBwCCcHHc0Aca71QL3CO9sC5Wg+RuKmtWp8dg9dP56wIXVECP
	 S3ZV8C9Nd3fkoJogBHqZdeYvSrQMlyupu8sYxPk1oFZaRN2sBUV9x4yvfSkScmT9xS
	 o3OUqe4Ksc6PB3GKzsivP4hxOqVeI8TSoAXJRHJmb45CgZLJdmeYI6tqvMDlRPREZC
	 TdyooAJDGjNyIglZopQI9SVigLePLVQbnJBraIvXInh6ToZplytzct0wNG+CqMqEAp
	 KCE5gBSHDMskA==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: josef@toxicpanda.com, stgraber@stgraber.org, 
 linux-fsdevel@vger.kernel.org, Seth Forshee <sforshee@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Shuah Khan <shuah@kernel.org>, 
 "Eric W. Biederman" <ebiederm@xmission.com>, 
 Serge Hallyn <serge@hallyn.com>, 
 Natasha Klaus <natalie.klaus@runtimeverification.com>, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
In-Reply-To: <20261209145227.114323-1-alex@amutable.com>
References: <20261209145227.114323-1-alex@amutable.com>
Subject: Re: [PATCH 0/3] A few user namespace/idmapping fixes
Message-Id: <20261211-exzess-trauben-kritik-10249fb2913e@brauner>
Date: Fri, 11 Dec 2026 16:07:40 +0100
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

On Wed, 09 Dec 2026 15:52:00 +0100, Alexander Mikhalitsyn wrote:
> In this small patchset I suggest 2 sanity fixes to make sure that we
> prevent objects belonging to the user namespace from being owned by
> foreign IDs (i.e UID/GID which are not mapped to the user namespace).
> 
> Examples of this principle include:
> - user namespaces themselves (when user namespace is created we do
>                               k{u,g}id_has_mapping() against ns->parent),
> - all filesystems (in generic VFS code we have sanity checks failing
> 		   with EOVERFLOW if uid/gid is not representable in
> 		   sb->s_user_ns).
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

[1/3] ipc: refuse IDs unmapped in the IPC namespace's user namespace
      https://git.kernel.org/vfs/vfs/c/e05be04e03fd
[2/3] fs: refuse IDs unmapped in the filesystem's user namespace on setattr
      https://git.kernel.org/vfs/vfs/c/d38a97f399a0
[3/3] selftests/namespaces: add tests for IDs unmapped in the owning user namespace
      https://git.kernel.org/vfs/vfs/c/6b39a72c7335

