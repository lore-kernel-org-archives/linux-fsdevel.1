Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598227;
	b=DH1bDZWus7J2e4AIOuEumHyCnvGhCyWMlP4m0IpFFrRI0bWvNlCfB3CYGpvQPS8Jckh6
	 2A+3rPVf0EhYGDReAURzK6B5Ko0WnO9utCz3p8Kgld2M1BmJFTRnVr1ky4BkmtZJpjM2l
	 kKkOC0s3IROLZOAM/qkm4h65BENaOrZTarghT/cLtBftF3mI7QoXi3AJxD97Qf0ZVjeIR
	 r5sayFnQv61SJPAxDrpowkHZeFAUbH4d6ngUhZhHVjN3pU7EN1Q+myQ5ccuDOx3Hq0Drw
	 9MC7IrDE59QIG5KwjlOA/Ls40j8TMoU/liTP0BbBDHKyrEW5lmurAs5RQe8SdDcTQoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598227;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=A+s7+q8DqlemqrSdpt34yBxGQQuHdqsqe8rLf7HZiLo=;
	b=wH1UpErM7QRpDO0FtFk1r/LtItPQLl5mVHe8xoQmQ5RGSpXR7YGHFoU8IfVr1BNlseoh
	 AnIWqUajwXj1OcYwhS8CZ3G7fLpgvoKz77zEOhLgGgS4XPoD+NzQpI8SGh3v2nwLCSRx0
	 eo9bQAdwFGFog9HRy8DJfuXU1SsL9Ox9xtbqzK/q7yPTrYjpgWntmMGiUpSPnRk768jcW
	 6Wt50n/iOiOFzXyCPtyAC8j9QG/jywMWzUH4GxqSSJOIq0wNg3Nv7/nNWlvPFamMDLimf
	 9eJjpp7xcGqtEJyFViahkjkCoCXmwKkjE50iDeSvLtBeyUOyc8S+q/q5JTFphO5JztQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIVlsbKR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F9A606A6B2;
	Fri, 18 Dec 2026 12:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIVlsbKR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 411ED1F000D9;
	Fri, 18 Dec 2026 12:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598226;
	bh=A+s7+q8DqlemqrSdpt34yBxGQQuHdqsqe8rLf7HZiLo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BIVlsbKRK654dpW7aTCoO1OvMjUa3Wr1W8a/FSs7W0hTVABLNi8/1KLWMeGd0CHIX
	 16WrVAYJm5A7UDjq90sU817XNr7MQ1+G7nchKuz7WuxSwvMhmPl/GnVBnM3P1Np5mA
	 1Haa6lG4AVfnsN/b3beriyk0irTtnCRqhqgRNhSS/AnP3D9YhxiQaPyVsDrAvUFslA
	 8qqMlTBmmRD5gdK2dC99qYjyo12AbuAinN2za+wauVD8S+Wv4gsVMchKdVt6oRBBCl
	 FFdoYhU05PUMqODk4Jc8fB/UpYlAY3TR4bQQ9aQZx7sXKHeFb/rUpOaATxcW+SXHk4
	 r1k+9SXyNm1Lw==
From: Christian Brauner <brauner@kernel.org>
To: Al Viro <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, 
 Usama Arif <usama.arif@linux.dev>
Cc: jack@suse.cz, linux-kernel@vger.kernel.org, avagin@google.com, 
 adobriyan@gmail.com, riel@surriel.com, shakeel.butt@linux.dev, 
 kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev, 
 dgreid@meta.com
In-Reply-To: <20261218000658.573422-1-usama.arif@linux.dev>
References: <20261218000658.573422-1-usama.arif@linux.dev>
Subject: Re: [PATCH] seq_file: hoist the buffer pointer out of the
 seq_put_hex_ll() loop
Message-Id: <20261218-bewohnbar-anmeldung-fachwelt-5379fa20695f@brauner>
Date: Fri, 18 Dec 2026 13:50:22 +0100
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
X-Mailer: b4 0.17-dev-61706

On Thu, 17 Dec 2026 16:06:58 -0800, Usama Arif wrote:
> seq_put_hex_ll() stores each digit through m->buf[m->count + i]. The
> store may alias m->buf and m->count, so the compiler reloads both for
> every digit. That is cheap on its own, but arm64 CPUs affected by
> Spectre-v4 run the kernel with speculative store bypass disabled, so a
> load cannot pass an older store whose address is still unknown. Each
> store address comes from the reloads, so every digit has to wait for
> the previous one and the loop runs serially.
> 
> [...]

Applied to the vfs-7.6.seqfile branch of the vfs/vfs.git tree.
Patches in the vfs-7.6.seqfile branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.6.seqfile

[1/1] seq_file: hoist the buffer pointer out of the seq_put_hex_ll() loop
      https://git.kernel.org/vfs/vfs/c/1bb8c00e2e9f

