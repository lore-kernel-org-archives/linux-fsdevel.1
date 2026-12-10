Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897397;
	b=ifTmNC5aJBKpHxUfoB2E65ZPIGkMLQvXj/VhkhnvOb4lGXM8QbprfC5ael2ravzQn0Ln
	 oWSgqupEC6YQ4D4dL13E3BD7Q5j/g2i7R8nKy/UTPpqiemABgjut8Cvvqhv0aTJdq86oD
	 VjHqLkd9ub8S3FrsMl9UW8Z2IaZ0vN/cc7cehH6I/3Iqxa0c8jG7dWQN+CYd93X9ooU8y
	 Ay4yCA8TJStTJolkAkEg5K6ydze6PhQixcGr5ygk+ZDhGbwp4CMKXC1xfo7mwaYZ2atia
	 tU5F+Fb2YebH/LLGHllc+j+Qq+jOJNc7u5VcgiHb91ehXwsS3r2ryTDCwXcF3FSUEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897397;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=y8xESV0DgB0DDciCuuWKiKTMUMBEkBfgFeRu35TZD/o=;
	b=qgnkhxwB5QWjbX8a1a4XNwtg1w8QH5EWKRmLjKlmy9dUzhW9bULgyja00MmwnTOGqAZY
	 J/kMHWrw6hwaF8rxopW4+cec6rzkVUS21gQSzTgRJexba+HNiw2UGim6YxRM0UZMyrl/j
	 IC8KeMHxWJ9HAM5nmVIzONIuqWMSml61fN+RKJObuxjzpgKZPYx0oyxYcLWdo30S139BY
	 1YH+oPIFUqArsmM+/wcgRE1I2IWYLBo9bNTL2lhRwhvqfxgIZLUvBK3n+EUba2FZGX7ZI
	 vQEuAAA1phD4WdUffP/b2h4A21/1WNCESk4HinKY4CR2yVevpbQbriwTP7IaA/mPMsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MV/BYGLE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD93E606A6A3;
	Thu, 10 Dec 2026 10:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MV/BYGLE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D7841F00936;
	Thu, 10 Dec 2026 10:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897397;
	bh=y8xESV0DgB0DDciCuuWKiKTMUMBEkBfgFeRu35TZD/o=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=MV/BYGLEn6+chzWh1mDeg0t82AsAvVTAtsf4N6HmYIYwCZ0Ff/VpmOG22Qz6pDGzQ
	 +G3pkrCOYcvIsmhnAN69jChBxBAaHuLYbA2p4r2MroE3b8LxgRpZzHQkoLzVwISrr8
	 xXls1eBcHCU61bizh5Qv3tLAoj/fh4TDI/vT1yztNfLx/EF59ZZfNAAwG+4mAAfCcH
	 biP73IYK6I6FObfbk6jus1FwEVIGWTnOmZprk1wcPWCFfTIvLZM7EMy9yuoQbaoQgM
	 JZzqlGLZKTGSmqwedCijepHQxZy4twF+gY/2b88yZeQSL+UZ6zCu3ARNXmHHv2V0Xb
	 nCPLEfv9g0Xig==
From: Christian Brauner <brauner@kernel.org>
To: Mateusz Guzik <mjguzik@gmail.com>
Cc: viro@zeniv.linux.org.uk, jack@suse.cz, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, kernel test robot <lkp@intel.com>
In-Reply-To: <20261206214429.50817-1-mjguzik@gmail.com>
References: <20261206214429.50817-1-mjguzik@gmail.com>
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
Message-Id: <20261210-chorgesang-einnimmt-blenden-0497b8e2cda9@brauner>
Date: Thu, 10 Dec 2026 11:09:54 +0100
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

On Sun, 06 Dec 2026 22:44:28 +0100, Mateusz Guzik wrote:
> 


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

[1/1] fs: fix sparse warnings in fs/filesystems.c
      https://git.kernel.org/vfs/vfs/c/7e9bde26ec0d

