Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916475;
	b=LIxmLKZNsLs+0ga7roi0lRLxn+6vUzYxiVBbepj9pxVT7m5Ia8ay1aBh/W4AW+CUClmo
	 U3fTqgQujwRFeNIe/p10ZOckb1bARHosd+c7sWC5hdSw+kCp1MpH46lhMSnvEhIDrQbfC
	 xGhtk5m5SNqY3drZ+pnfM+zL3mjx/maOpdcN0gKXpT/kr4SmOvhR/OlC8eVXfiqPw9bCX
	 oTopb4TkX6KqooQexpszpNb1y8MPyqpaweXnR18qcyXv/TupFRKySnZ3OKbkTgrQpCy7p
	 Y3FhixJ7ey9F9FLFxwdnuM2ZIpkSkcNPDMRl6pb7G4EePzL85/gB0Hy0YprU2Z1IRYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916475;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5+rCgxjQw6YlH3pLNI39n1+nl1WSxSeOMNTYzf+J/po=;
	b=tqgvWABDmX/8eggovZIWx8q27VoQ57SFoQdmtJR9UwJRraE1pYna0WoWWjVZ1D60nAwP
	 NrZXmXvfE9SiZsci1nVUBqVdnqvrCJ32jvJFYYx1CvsJhS7EyE89AMv+UQ1RduayPrZ0e
	 U8KhZU64sZyYjvLAAuP6G3JfGzxTU+MomjHYVKRiAvQn8CWUHEwHHjcvFBpgy8gKJNnSh
	 uInvHx96vS1hZwHgOfkp5SQ8TypE/Jd3r+S3ZaG4voUxuP3iGAr06gFMgBWacdPWgtBos
	 l2ODg//jWXXO01d4oEHG00mjerApcgPKDssIhyW0h5WArPjdMuTSSynVC8mehORaMIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLevIRQS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B35606A31A;
	Thu, 10 Dec 2026 15:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLevIRQS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DC721F00936;
	Thu, 10 Dec 2026 15:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916475;
	bh=5+rCgxjQw6YlH3pLNI39n1+nl1WSxSeOMNTYzf+J/po=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QLevIRQSPy3QO99paswJ3gC6tbQdU5zxh6LrKClyxCE8uSerlu4zFZAVnSwjN+kKK
	 eAFYXgG532RDz2lzHNJcjy/xrN0EHNb1Qlq+72VaRKI95uhmHWUlEbT1wzbJZSdIgX
	 ZQ9O6HVnQxAY/8sd8cABaPAVceoe3B/gRkICUd9xjF8gwA/YMAImV8VryC/NZELR0Z
	 iMqFRuRd8Xf00JEeQfxTeYg+gahD2kmJ0jirEjtUhdNA6XOzGpKxkWfB++E16PBM38
	 3cAVMHyTv+34iIsK6NsvTqbcx5bn4x+slvaSKHs6do6QjkLrLAA6+JFwY2bSPw6OB5
	 obMMFzFdTjhTA==
Date: Thu, 10 Dec 2026 16:27:50 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jori Koolstra <jkoolstra@xs4all.nl>
Cc: viro@zeniv.linux.org.uk, jack@suse.cz, neil@brown.name, 
	cyphar@cyphar.com, jlayton@kernel.org, amir73il@gmail.com, shakeel.butt@linux.dev, 
	gregkh@linuxfoundation.org, tj@kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 00/12] vfs: add O_CREAT|O_DIRECTORY to open*(2)
Message-ID: <20261210-unerheblich-parken-explizit-491e96e8730d@brauner>
References: <1061093790.3487073.1796219829053@kpc.webmail.kpnmail.nl>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1061093790.3487073.1796219829053@kpc.webmail.kpnmail.nl>

On Wed, Dec 02, 2026 at 02:57:09PM +0100, Jori Koolstra wrote:
> Hmm, yes, the draining may drop the kernfs_rwsem, but at that point all the kn
> descendants will have been deactivated under kernfs_rwsem and a racing mkdir
> will result in -ESTALE. Or mkdir reaches the lookup first and grabs the rwsem,
> and then the rmdir is as if it never raced but just happened after the mkdir,
> and you end up with an fd pointing to a removed dir. This is fine because it
> is still the dir the process created (although not much can be done with it,
> I think?)

Yes, that's fine.

> So if I am correct then, none of this is protected by the mutexes of cgroup and
> resctrl, and also not by the inode rwsem. The guarantees run of the kernfs
> locking itself. If that is true, I think the comment:
> 
> 	/*
> 	 * Find the node that ->mkdir() created.  The parent's i_rwsem is
> 	 * held, so only a removal from inside the kernel can make it go
> 	 * away again, and then the open fails like one of a removed
> 	 * directory.
> 	 */
> 
> may be a bit misleading then. Userspace can trigger removal and race protection
> does not come from the i_rwsem at all.

Not quite. i_rwsem keeps rmdir() of the new directory and another mkdir() of
the same name out while its looked up. Without it we could hand out a different
directory with the same name.

What it doesn't cover is kernfs_remove() of an ancestor, e.g., rmdir() of a
resctrl control group. That's where the kernfs locking makes the lookup fail.
I'll replace with:

	/*
	 * Find the node that ->mkdir() created. Holding the parent's
	 * i_rwsem keeps rmdir() and the creation of another node
         * with the same name from interfering. It doesn't keep out
         * kernfs_remove() of an ancestor, e.g., rmdir() of a resctrl
         * control group. Then the lookup finds nothing or a deactivated
         * node that kernfs_get_inode_locked() refuses and the open fails
         * like one of a removed directory.
	 */

> OK, the point I wanted to make is stupid because this also happens when any part of
> the mkdir path does not exist. But, now that I reread all the code, I guess that
> removing a grandfather in resctrl might end you up with -ENODEV. I think we should
> get this in line with the -ESTALE return you've added. But this is another patch.
> Agree?

Sure. As a separate patch, I think. But then maybe to the same for
kernfs_iop_rmdir() and kernfs_iop_rename() since they return -ENODEV for an
inactive node the same way?

-- 
