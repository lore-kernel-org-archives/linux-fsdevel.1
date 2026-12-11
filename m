Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995187;
	b=q7MHqjXLcFT0fy/vEYJb7aVlDuSmOh90fr8SslW9zDGXoOgkiwElIN7OLiehcAeIsOdi
	 T2hktiuVmVuCVtrgUBR46VVaJrwMfSOFbhdsy7NSTQjZYXVEN//pYTKR0d7TloS85/C5P
	 ii4rTq/RyKFc8XmtA7Nu6ESUcOnYZfeaEsWFbEzX/CqnNDGIAgssoQjSTpuRq6AWjCjqu
	 SW7rqavl+31O4sQAQt1wzxFqBLNPHWsU4foqAz8LQMBBwd/fN7IPCg7fIOfvwGWsSqf+m
	 +MOP5io0d1RmQInc/GdqKXl0+wT7Yx+e02UNCdGfsHxgHeSeWdv00rrIjnRt7fpGNZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995187;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=eLriKgQxkZok01Ob4qJqWlE5tEgpUh7g9iH14qoFemI=;
	b=v0m34mr0iQeK0lbAiRX0g9YwLFayuvnUn6uOMwBy3XHuook2/VM/c/wcj0Fk/+m29AOu
	 RPpmwa9C+A02CByeFyAm6qXCdpNg76S6JOkZStHpAH2I3al3RTBcmmfP5LNiOz6CdIx/Q
	 60jkXy+xVpMXt9uy08RmXEISQnqYnjZfkPPTXben+tDZ0VLuUy08B5KhShFUKIHx7e8IJ
	 UTCdoYLwU3qUm79eNj2Bnwsev0GTDNlkU9Ozv71HyoSf/gvndfdcnPLUo1ZuMyne8CPI0
	 tri4/iVOLaC9Kl3/46SEvYAhimBVbWYWRXGxAkSaSg8xywMOqKCG/8v4Wqsa0ozgvug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8YNTcpI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899C5606A31A
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 13:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8YNTcpI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812B91F0092B;
	Fri, 11 Dec 2026 13:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995187;
	bh=eLriKgQxkZok01Ob4qJqWlE5tEgpUh7g9iH14qoFemI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=N8YNTcpIgEG5EK0KDSHBCi/+d/liq8X+nYorfkxScS7NKKL5ysFzlo8V9xBw1ufDo
	 cMP4mR4L2G2jzbsr6g/ROGlR3b+9PcOmUsLH13DHhezopLS19tSjPAcbtF9YDX6E5D
	 R0QDH9cq7MeMimqKz+lZ3OZoRP6OzwJg/YwroavJCHlHvHfNMBMCDycNMCua+Rz87L
	 +yVVXfXm5P1A3Zs3f1Y1Ooa1soBbDgEU6o4PVoP2tUmdaJOtSaWipZoyCeAhZYAO/f
	 mzxvckCbQ/4v7rxqAu5vZT3RvzGxJRT+Gc4uZkXOU/3xegOvErccjI7mYSsXUHgqBG
	 pPTndxaZoxzlw==
From: Christian Brauner <brauner@kernel.org>
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Cc: linux-fsdevel@vger.kernel.org
In-Reply-To: <878q1zt21l.fsf@mail.parknet.co.jp>
References: <878q1zt21l.fsf@mail.parknet.co.jp>
Subject: Re: [PATCH 7/7] fat: Fix write the inode without applying
 ATTR_HIDDEN
Message-Id: <20261211-junitag-grube-drohnen-95a65956ee78@brauner>
Date: Fri, 11 Dec 2026 14:19:44 +0100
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

On Wed, 09 Dec 2026 15:12:54 +0900, OGAWA Hirofumi wrote:
> You looks like FAT's O_TMPFILE applied to vfs-7.5.misc. Please apply the
> following fix for it.
> 
> Thanks.
> 
> --------
> There is the small room to write the inode without ATTR_HIDDEN if
> inode is already dirty before applying ATTR_HIDDEN.  So this prevent
> it by applying ATTR_HIDDEN before fat_attach().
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

[7/7] fat: Fix write the inode without applying ATTR_HIDDEN
      https://git.kernel.org/vfs/vfs/c/7309bb37db40

