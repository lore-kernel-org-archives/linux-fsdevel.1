Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987962;
	b=S7azOKmJLCTZUUPDe60uByh1Qr0URs+BkkYrTjV0ds1ayw6wbKH6qa1gedIihXthqKXk
	 7jn/HUzmLnl5rNmCsyO5pplQo0HOIjJ/erge+LcMjQ0qzHAYByWSpkdzVQEmBPRuFTvtt
	 3caMRx/2Y/qGYSi/h76REjJSOaT1vzJslWjuH6OV4FBGTO8Gc75Fc7kJC5NTQjoJL1f4v
	 c9qWLo3U3BhWgCSuNDMx9cX7LfWEUaI1+DpVz3rSyetrteH8QR5QQoBhI5Ey0kdSWTsGn
	 Ys4FV4HwVk9IZqqHEz+h+AenGt3W2clk2WextHbMeIiitKdYcqCmuJi60jWBqumOixQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987962;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=AKRWFum4gzGxT1gjJbJiIP0XqBLR+s4U2KmnTolemvI=;
	b=gAMncfOuUHOFCnaJe3QvQMIkc4Ze9WtwKK1JhGqmGG2t9lXbGBxvwyHvcKD3RseTwrv4
	 tFB7WOQHv+c1UcOAJ7HVGeS3ir1tTQg/atyTY3BUI2Y/S6GCKVqTcgl+1H5pFD6h7PQOR
	 LL438KkuZdo7w+xhENfk7cxQooaDXpxQ35iPlKKy/tLb8JrwwWf4xmpBzVG7usacPSpSx
	 0sz/DFc/1RKVXJj+DmE1eUX3/2ENxAFbn3Q7tJXLE1Xe3LOkuL+EY52Syj3yvL30VNFZh
	 lK32csen8VPgEdGjs8jF6d12L9xuZf9p2Fcm+bKPc5k8+A1klruNpAhnwCDOHSb4LpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yw0M80fa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5106606A31A;
	Fri, 11 Dec 2026 11:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yw0M80fa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12691F00A2C;
	Fri, 11 Dec 2026 11:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987962;
	bh=AKRWFum4gzGxT1gjJbJiIP0XqBLR+s4U2KmnTolemvI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Yw0M80faJrrAH9e9XM4/fYU5knCNT+SVWEaZ4789Syvn9eHexYa5Dqeo3F1oSbk72
	 UOSuIjXN9Wd88j+oZ7pC52paHJoELnl0mDNqeh/NONvo/67mc7wpMeIZXAYTPNZ+Ex
	 8JNnXLKMamPX0LnIVtTE6ymu2td6QXMoZvrXjx6ehhDFKztJquBUAP1VrCL3SU+fcV
	 63ZPMDhAVI/Sy2grYMjj+dlD9Fz+/5gd/26L6Whq6XDMoQTSpINIDCXfEDQ4muu/ae
	 q35xc2pup5hNL5dz/+9mBFXoa1wMvrwlWHnjMJc+f2K2PGxyY69Dca2lCVFZWxzZET
	 mDJCg6oXq6rlg==
From: Christian Brauner <brauner@kernel.org>
To: Alexander Viro <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, 
 Zhenwen Liang <zhenwenliang@google.com>
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, Mateusz Guzik <mjguzik@gmail.com>, 
 linux-kernel@vger.kernel.org, Alexander Aring <alex.aring@gmail.com>
In-Reply-To: <20261208174049.1624612-1-zhenwenliang@google.com>
References: <20261208174049.1624612-1-zhenwenliang@google.com>
Subject: Re: [PATCH v2] fs: order the i_readcount increment before the
 break_lease() check
Message-Id: <20261211-gepokert-infiltrieren-gesendet-33797c9aa513@brauner>
Date: Fri, 11 Dec 2026 12:19:18 +0100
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

On Tue, 08 Dec 2026 17:40:49 +0000, Zhenwen Liang wrote:
> A read-only open increments i_readcount and then calls break_lease(),
> which returns before its smp_mb() when the inode has no lock context;
> that check is an acquire load, which orders only later accesses, not the
> earlier increment. So on weakly ordered CPUs a racing
> generic_add_lease() can miss the new reader while the opener misses the
> new context: a write lease is granted although a read-only open is in
> progress. The lease side is already ordered by its smp_mb().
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

[1/1] fs: order the i_readcount increment before the break_lease() check
      https://git.kernel.org/vfs/vfs/c/92852be9674b

