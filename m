Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130542;
	b=By+rTrp9FVDKomSdxwtSl3B+J7w8BhHN01V+Ud+iVV8+U5hXEwgxDIfF67BiIzjFvLGU
	 8JLjdy9WpiIVNAo7kkNKWi4SYQzKN10XP5lbnuI0bCCJ40h8GGDm6ZA7RtTa+8vG5SFV9
	 0G9ddRS3tjYvmDDt87xJtScImC+4sMka8yi5oZHAEbhxfvpIQoDcxz+SHdazkWJx2+QX5
	 SdS2ozZ9xNHaJ29NFqxYKT6wTFJ00KhSAAk/gCS5yjePdrk/DSNOAUha9cfuKttEHwnuf
	 RfThFOgkxZmBnpjf6hq0sUtw3GQcCEVYHPtkRXeFcmCDwNScPA8SWjP+2tjJocGVf2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130542;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=17VCT99V56c81O7hCTkphcrri8MRY3X0hXCK/cGKZ/4=;
	b=hy9TYGihRfwURdYNiRozhgjSJqzOOtkQ7t/1aiEzI1RTVVEMTHlsvGPMv9Msv3Lo6NgO
	 cpIYduG3Z1jo0NUxXcGxlV/lG0RZkWK2qZiEumpY007suJM07nAzxRaXQbpfOrjcQBfnN
	 7UPsk+PC7dTzc+P5bCoCxxYZLiK48EKwVpX02KSUJDWlwAxel2fROYfuDYNetgP1Sxvsm
	 hFTw5LviGkvN7EYmERiutWGvtpQuOsTxtzfMO6cMT7uZtSz5btmAS5tjsodTxBLhkrbFI
	 5WsM5i4aCxIoBqzGp6sWJYfpgIeVGz3DTULFaVKhDRX1NYH2NRdtuFgESIMX9854Lug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmv85HM4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF124606A31A;
	Tue,  1 Dec 2026 13:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmv85HM4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0F91F00899;
	Tue,  1 Dec 2026 13:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130542;
	bh=17VCT99V56c81O7hCTkphcrri8MRY3X0hXCK/cGKZ/4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Nmv85HM4w4e9pUuhev0v2WG7MIPzXGqIunfljbv6zbYFgtNy2BKGH/qQmsOfw6xsU
	 QGyW8ECAOTP0qc4jsqn+jYFx8mmzxqiR//2msCTmI5uBdIf60VSuhXQQECxmFMPZQ5
	 xUvLYGs59V91QgkxeN+q9X1fVAvLbjWA7tIClkOsLwXzlmbj6BO0Bf5E2pKSKaRse1
	 rWTUsccIBLc+GAeahnWCfdwXqh8Giywg/UmVaemVrbcyFH5h4Q6nYK03dWh7nHenfN
	 wxWO6QcdKj2IxF9Iz80Y8Rc0dYkB4OauHw0IcbNtLAjwZhOQqpIzOSeKZlVriRbyql
	 5ShTa98S4o2sA==
From: Christian Brauner <brauner@kernel.org>
To: Ding Feng <dingf3ng@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Ian Kent <raven@themaw.net>, Jeff Layton <jlayton@kernel.org>, 
 Kyuwon Cho <kyuwoncho18@gmail.com>, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261125-statmount-retry-v2-1-dingf3ng@gmail.com>
References: <20261125-statmount-retry-v2-1-dingf3ng@gmail.com>
Subject: Re: [PATCH v2] statmount: retry an overflowed seq buffer before
 any other check
Message-Id: <20261201-vermocht-links-schmolzen-82bea945aaf8@brauner>
Date: Tue, 01 Dec 2026 14:08:58 +0100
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

On Thu, 26 Nov 2026 01:13:48 +0800, Ding Feng wrote:
> statmount_string() checks whether the seq_file overflowed only after
> two earlier returns, and both can hide the overflow.
> 
> The size check runs first. After an overflow, seq->count equals
> seq->size, so every buffer of up to sizeof(struct statmount) +
> seq->size bytes gets -EOVERFLOW, and the retry with a larger seq buffer
> never runs. The result can still fit in such a buffer.
> statmount_mnt_root() and statmount_sb_source() write escaped strings
> and unescape them in place, so the escaped form can overflow the
> 3 * PATH_MAX seq buffer while the final string is much shorter. A bind
> mount whose root is a 3765-byte path of spaces needs a 4.3 KiB buffer,
> but STATMOUNT_MNT_ROOT fails with -EOVERFLOW for every buffer up to
> 12800 bytes and succeeds from 12801.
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

[1/1] statmount: retry an overflowed seq buffer before any other check
      https://git.kernel.org/vfs/vfs/c/d9a8b561f8d3

