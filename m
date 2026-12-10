Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895075;
	b=d5U0CLKCHj5x5romEoTOjwVsVPl7G2ohG380U488Kf17vbHTXXEwo5w6wo9tbWljS9tx
	 6IjgYosE1nJTif9uyEkwbrQVX8s2g7fy3/Gb9l2mt3+sjjCMJ1RdJsh5ZEyCVsPuPEMXW
	 uflHgBMrmaG7Etu29RhEgpFQEsYZxuvQqOpQZTKa2yCakPS8AwETlNM/hAgKTWJb6HtWH
	 i2uTeNM0Zv3HmYsmqItonKOPS3ldPXn8+GLJ8SUAm2136aWTnxHQtj1p7fgs5w7KZmbkX
	 KcyBOSOnlG1RPMhQF/p8/TB5tFm1sUwxwu6g8Rfe81VWJu4l35F7/LxeU88X/nuWR9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895075;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=bCS3LcUhw8s9YYDZx3KBawAp6fGFM2YMG3vgezq5djU=;
	b=4xM6YmP8ZE0g1qBSeVgRnOBOxAlEa+XBvFin5GkwDT1GDDdiNOJZRJbnFS+qmMTgcJ8H
	 4Q2KS24eQphA6xJHbYmfv1ecm25k3beJZ2a4b9sKpfAGeFLohy71KOv0S/iKDBnuuZFFh
	 RthIOu+FoMhT3tcyc9tFmKDORkUQGw8PPM6luMWn+beWql2Ye3hORPFAFxyUrotTxGSLM
	 Ab5GNr4zS+cbgH2otjRrco4rMHWCHrgC3Jo6EuV6do5jcu6fSfp2NwCvNdHdB+IqzLFbt
	 gvaJNc5DWlwyYeBaEsCg/6jLEQVzw+hJQ/LdEWpxY8R8blCXVK+XpoUuNi7vkKiJQlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NelIoIYo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06F9606A323;
	Thu, 10 Dec 2026 09:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NelIoIYo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22BBB1F0092B;
	Thu, 10 Dec 2026 09:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895074;
	bh=bCS3LcUhw8s9YYDZx3KBawAp6fGFM2YMG3vgezq5djU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NelIoIYoXKFrkCwShx/PBszshwGfsdTIWSJ+ZaU+vRxf89AXn8bVy7H9uaXvgUSOP
	 Unm4tjBtcBTcFVbpgf4prsiu8sj6jJHeyq3idtjVWPIdlRiYldDsbmoYZL4zXffHHU
	 AWPujQCvR/iTvyFbkcOB16ISLXjtXzPR14HZwFfJQfBblo5Lu0bHlvqs+0QEG7lHu7
	 tR03nBPPdZPby7V4smttmuqHOIppE7NASJGb+RLlvAPHI3JfL8A8jhIzogjwMzYeD0
	 vsARvJyp99twOHlOZ8YG1WGzZlnCCR+S1UhO/oRqqJkvI9g/A5Bu+aiTzy3QkDoglz
	 rW9qLtFvHQteQ==
From: Christian Brauner <brauner@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>
Cc: driver-core@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261203-b4-kernfs-chown-mode-v1-1-8dfef37010fb@bacik.io>
References: <20261203-b4-kernfs-chown-mode-v1-1-8dfef37010fb@bacik.io>
Subject: Re: [PATCH] kernfs: use the refreshed mode to drop setid on chown
Message-Id: <20261210-satzung-gischt-herunter-1027d28ff95e@brauner>
Date: Thu, 10 Dec 2026 10:31:11 +0100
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

On Fri, 04 Dec 2026 10:35:15 -0500, Josef Bacik wrote:
> A chown through an inode with an old copy of the mode can leave setuid
> or setgid set on the node, drop a setgid bit that should stay, or fail
> with EPERM for a caller that neither owns the node nor has CAP_FOWNER.
> All three reproduce with sysfs mounted in two network namespaces, a
> chmod through one mount and the chown through the other.
> 
> notify_change() sets ATTR_MODE only if the copy has a bit to drop, and
> chown_common() goes by the copy for ATTR_KILL_SGID. "kernfs: refresh
> the inode before changing attributes", which this builds on, computes
> the mode again but keeps both decisions.
> 
> [...]

Applied to the vfs-7.5.kernfs branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.kernfs branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.kernfs

[1/1] kernfs: use the refreshed mode to drop setid on chown
      https://git.kernel.org/vfs/vfs/c/2f5e58eb7d93

