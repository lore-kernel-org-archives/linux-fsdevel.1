Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130092;
	b=XcX6LRAiUlyIYSJS94N3xcGEB1k8EwPqSkvVlVUFoOpOI61mvLT8+V/SMhyxLq1UO7n0
	 xqVdHQ8CKFQ11DodFGyoOUPEkRV3c5B3LzwaJebqEAM5AF+IIoCh5LeHHN5Nitiz/jerY
	 RCxz+6EvVWF7AgIRVIBLbxQHfMgeN9JZTw854LRniAj2qz6LtutKfiep9P4kkNOF7P2Ba
	 7JDgFtFqEelkUcakWHfwSd9A5ejIvpTtTL7Kbqkpw25MStaiN2DSPYpEWI2stcLyqhDgg
	 AxpYd7bMvgFrrU7T9JpQnRctiU4Dhi8v8iq1Vwq+AO9+hHhNUVJHOlUl1DhEfYtCarA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130092;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=7WP4cSzSKiQUrIWuHBDAMP/Aa2KB8RsIz3XT2gZMiDg=;
	b=aBmPwojff/AQRp9P3O0/4SQOYZ7HB+s9hkiiqH41Op3lcT3g/iCpGFCqwlcteqOX9bIU
	 qUloMMnS4H2r6hlXoZCYQ3AXyIPu0dtEqxRWOPbCky/9+8jaxzM1SW8dL1ptHArLtM2pY
	 sqXU2oCoPZZ6ANWvyfhsqAL+5FajQLR3v2tKiynrlLk9J4KieLenGVnQbjTjXSjEtGCb9
	 sZ+elIz+lzWn0ipvt59GsnyT0X4075qUWPpoo/nq6o8FJnm32Lsp2L5no5T3KYwpII8qH
	 etvCcvZxduUCZOPk1eR5+7F9lWxFfzPyD4wnCMrAE0guDq7vQZr1egiG9JSqvMC+GIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n2xXfo/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8686E606A31A;
	Tue,  1 Dec 2026 13:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2xXfo/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CD031F000C1;
	Tue,  1 Dec 2026 13:01:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130092;
	bh=7WP4cSzSKiQUrIWuHBDAMP/Aa2KB8RsIz3XT2gZMiDg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=n2xXfo/bGo9FdRyCBFzLzo1rx1EYkRbXdDf59wicaX4uTkX7qTXzsWEBgrG8ntnUy
	 71EN19QvC2/Ny9XjWuyKn3MiyE9je5lIuxePvBVux07OF6hFjcRtEsfuRnOlIp0CNC
	 h9sd8heVlgsBl6YjhiGfJdHZvL0GMQQiHtXs5QFfAQSm88d4vKr054aJkBUIlt0XjA
	 XavV7zYR0iF38wbdSKjbwGFNnYsgQ6rHzcl1Q7sR2I0hjyWUHejUcAJSk4KUFbeFx7
	 smGy5/Rckl2HOdlqyePT1SBeEH86MMS9hUDVd1JFotHeas1FnyF0c4wZgGxpYuEgnW
	 LK8alIv6Jfeow==
From: Christian Brauner <brauner@kernel.org>
To: John Johansen <john.johansen@canonical.com>, 
 Georgia Garcia <georgia.garcia@canonical.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Shi Lecun <shilc2025@mail.sustech.edu.cn>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
 "Serge E. Hallyn" <serge@hallyn.com>, 
 Seth Arnold <seth.arnold@canonical.com>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, Alexander Aring <alex.aring@gmail.com>, 
 Jan Kara <jack@suse.cz>, apparmor@lists.ubuntu.com, 
 linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Fengwei Zhang <zhangfw@sustech.edu.cn>, 
 Josef Bacik <josef@toxicpanda.com>
In-Reply-To: <54EBCABD3ACBF0A5+9d780112081161e2f99fe501c2c38f1614a68a42.1795434950.git.shilc2025@mail.sustech.edu.cn>
References: <54EBCABD3ACBF0A5+9d780112081161e2f99fe501c2c38f1614a68a42.1795434950.git.shilc2025@mail.sustech.edu.cn>
Subject: Re: [PATCH v2 1/2] fcntl: recheck signal permissions before
 falling back to SIGIO
Message-Id: <20261201-sumpf-einchecken-bankdaten-cdd126a2422f@brauner>
Date: Tue, 01 Dec 2026 14:01:25 +0100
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

On Mon, 23 Nov 2026 20:13:38 +0800, Shi Lecun wrote:
> F_SETSIG allows a file owner to request a signal other than SIGIO.
> send_sigio_to_task() checks permission for the configured signal, but
> if queuing fails, it falls back to SIGIO without checking permission
> for the fallback. An LSM can grant different permissions for the two
> signals.
> 
> Recheck permission before falling back from a different signal to
> SIGIO. Keep the existing behavior when SIGIO itself has already been
> checked.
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

[1/2] fcntl: recheck signal permissions before falling back to SIGIO
      https://git.kernel.org/vfs/vfs/c/4e330af637fa
[2/2] apparmor: mediate file-generated signals
      https://git.kernel.org/vfs/vfs/c/3b7dbbe4a564

