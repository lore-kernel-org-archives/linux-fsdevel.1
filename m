Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978524;
	b=FrkzP9mInTbtpxOonbSsO1ngmdQzpHl3Cc9FwdcjlpDadYjyyTtqaNDZPWAVJPANotJX
	 6nkL1QpI8x/o4jkVKcsDygp3rKPuMx6UKe4+TFIyyd90YNxs3y4wmtpm9HQPsjK4oD51y
	 clxO2l+1R+I2ggKTM78+ffymIU2SypaVVj2TumqCeUlztMoh7Hz5NgHaYjkzCjVBUNYBi
	 U1YMXT78fTxF73vob5F0+5qyqu4igOt93gdlromIrUG1ebhSQO/K6DEaNRXjneTkO18K3
	 k3CUFRcWDZgZxcQoXFC6aqVzMRoy9iu5AQG9OcWg2GCnziP7K6IOL0Z0WJTgau08YWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978524;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mZrL62unBADyQmEnTGnv7fS7WJgogGOGKXZmtxB2w40=;
	b=PMv1Kp+BYePnhzJge84SY4t1fDCh+y0K8K46dkAJzGRQy/58W95H+22JNwPSPjmYnzFE
	 vg5GlWXk4aoU8fxQnKHEjTHYpDh+W5m00zJ/d8rIjxFBfDaMByw5AkJCSKbCaEoyAwj1w
	 HNQUsrtNw/4v7Kc/ZHfMdlK+sTtxfU8Waz6cI/K4Q6uDuShIJteDScuyJRq4lNbv5GH3r
	 dl7LvsmhI4LR28+5LNO5BMeXYFyAvLwTav1M9aaqjzSWu4SaeSxWsbvoD2C/kdBPHIkL0
	 R96NZn0md2oXHgXBTok8GT2ZmatrkNnnz1IXBJ1gzQPLhZ95LpGLzF+Mx4SYc9vSjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=vSwkZ0qb;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A9E606A6A2;
	Fri, 11 Dec 2026 08:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A9E606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=vSwkZ0qb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796978521; x=1797237721;
	bh=mZrL62unBADyQmEnTGnv7fS7WJgogGOGKXZmtxB2w40=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=vSwkZ0qb4YMaSDiHAzWES0bMfO+NBk405Tfg5RZr2Ogx5NpKho9SV3j2C1tU9bdRf
	 4bYWd0dMxrEacGRgjWGo5OZrs7b+QvzuPUrt7crZkUkVdaQAnOOqKaVGnueyEbVt0o
	 UlYDx0ZVU7j7e1Pn44T7WeGI9E5xVSL5cNcJ/behi3V2FJcgR2jD93EuVVSOhoo+NQ
	 zLQkz09qe9g6zVMoBvn/SPllyhLc3cGtxi5PZN4WKh6iH8U6L9O/tnY0GvB/lzUmQc
	 cnz5KamWs5aak3fVr2xmh6FqOcL7roH9cikRyMIEhKVHz3aTxMHg0rfhlntVSTyYrr
	 OlNV/WtrKOPJw==
Date: Fri, 11 Dec 2026 08:41:51 +0000
To: Ernest Borowski <ernest.borowski.git@proton.me>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v8 11/18] ntfs: revalidate a buffered write's mapping after its clusters were allocated
Message-ID: <179697849678.2672791.17424891578865067847.b4-reply@b4>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-11-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me> <20261211-b4-ntfs-delalloc-fixes-v8-11-41e2bcd7b099@proton.me>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: d0a36861abb3676d4707a845227b288871c1c8a1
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
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

This patch still carries your Reviewed-by from v4, even though
v8 changed the code. I should have dropped the tag.

In v8, ntfs_read_iomap_begin_non_resident() sets a validity cookie
on the delalloc mapping that iomap_zero_range() writes through.
If writeback allocates the cluster and reclaim drops the folio before
it is zeroed, ntfs_iomap_valid() catches the stale mapping, and iomap
retries the zeroing. That is the change listed for patch 11
in the v8 cover letter.

Could you take another look at v8 of this patch? Until you confirm it,
please treat the tag as dropped. I will remove it in v9 unless you do.

Thanks,
Ernest

