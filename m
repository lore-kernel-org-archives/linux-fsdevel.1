Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756620;
	b=zpnNldNoXbLhoTwGwvN2dNm8ICMkJhKirPeFQh4Ww4YrItj4mORsQ3jr7AODnMm2924z
	 4WEMrKbPfgFcQY/7oO3lqNU3LC9YC+3pvtJ2vHEX+5rYdYKLrS5kdvyuzSE8SnNeJ+Az+
	 68xvMfaKyjyXedt5AlSkfS5ITz8yGCD3FwJtDWY83RyfSVa7JYEJu+WZOtrmrgQKsNbKa
	 krE1EvoYjoeA+QBORPFis+PadzKta+3LVqtY0dI/C+Oiy0E5FTTTYEgYTyruiwN2Ox9tD
	 iIbO9LCtvTQQD6TTt7/iJSF0mMNyDH5sBngWoDMftC8hQXPwodx9qRPWOWwPe1usVcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756620;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QeP7DGBsYkYxftETuFrwwi30z9FMKoCGurrL7n27Blg=;
	b=3erdDPhr9fTWQpl0zdQWl7x4JYw7vQ6HVVIpQsFRQXUF3n+wl5e8mmnENK2seRLZV3DH
	 AkLaFOr7iL38OUDF5MK3gS+9K67GszZY3lN3csOXi4n+bQxZ1gZkVxwFRkJchRBxNh8sW
	 IiR6SEriGkZm6S5kjXU3VVJ4DMr1nQ2JWOKgFckHLzMhUd17eehtsm3r0jAdBP1s8IPGx
	 wDONVI6QLIwgr74DM4AlAQsM7R/EyXpuRSCa0lb4S85jLwW/EO47/WFyi5Qm8yzvOT1sL
	 fMZFYV2/32WAmqJIpzH4CeNa68NrRXfu7r+FEGCT42jlbGvoxWcH/hMvGzyg52I1KZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Z0bVaHan;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5674D606A32D;
	Tue,  8 Dec 2026 19:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5674D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Z0bVaHan
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796756607; x=1797015807;
	bh=QeP7DGBsYkYxftETuFrwwi30z9FMKoCGurrL7n27Blg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Z0bVaHanYuokkq5PjiZZT6V21PhewPNwbr7cJE9w5v4KdLRN1X2WcqpD+GSDstXuS
	 8eDYufqb9Y8GjzZPuenORnoNZ1wWEG57nVBS+Lj0nMyeuDU2P1RnEoYYEmk1lSrg12
	 w7/XtHnWd3maWzxKFll0O6qJ63V47aDnhUq8FvbXfsokHUXVsgMT1IiBt8cJbxVPIa
	 YGif1jtNGMuAjJDVgeqVwSQZ5196vA4GjEsbIF8tk0Nza1g/JZIP9X2gGZjloneG0w
	 Td4/YQIV8Rumz9LTOHtorOQYw2BGbeY7X2D6LKT4tqD7WDyWzPqLPx/TsDsJABAHoa
	 v99p5a01AwUPQ==
Date: Tue, 08 Dec 2026 19:03:22 +0000
To: Christoph Hellwig <hch@lst.de>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, Christian Brauner <brauner@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v6 01/16] iomap: punch out a run of clean blocks in one call
Message-ID: <179675659037.3224893.17829924763624289399.b4-reply@b4>
In-Reply-To: <20261208102849.GB3525@lst.de>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me> <20261208-b4-ntfs-delalloc-fixes-v6-1-90dd30989711@proton.me> <20261208102849.GB3525@lst.de>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: c3b6b2faef1981d67cea3b3d47c16e6a4de2a7cd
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

Hi Christoph,

v7 uses your version of iomap_write_delalloc_ifs_punch() unchanged.
It also drops the sentence about the later patch from the commit
messages of this patch and patch 2. The cover letter now says which ntfs
patches need these two patches in stable.

Thanks,
Ernest

