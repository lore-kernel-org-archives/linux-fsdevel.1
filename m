Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924036;
	b=Cdioj5guI4JvrGDsRRp9t3wDDET6YxeSTEwnp47jLO7SQK98jNQ/rLH1eOVapOQzQcMY
	 kucwUqZ/fpw78WHeMJJDQ+Lri71XM4gIxyzoRz+05WTDYl3qVPjSWp2jDKZB33hFuxu1G
	 ZAMGJtuDp4p25Lv2aZp03C6K7wDscVfnbfArlE+OEOZ/8I1p01/iPpSokmdxV6IU3az1z
	 Tsr1SiFNRp3g7osD8DO4DZGENMlXcRg4ekMFCX10X20HH9VUoumap7SRDHiRjzSbDSuc9
	 6xntzAZMtSmsrtz9bb7pcqJ2y9wrNQXecowSqwPQ3dE7AoFTGHy/+TsJx4D3sXxO6wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
	b=BlJhKbYenLGbhHRc64H39L2VHuFSxM7A4tsv9KfJAQVsZcgSftvOfdk4I8F9AP38ZWRE
	 VUgYZuiowzLRd5tLFqYnNKp9VUCV6cLUcCfTxDFGhwH+YWW1rqxakZhpj9MS7TyeY9cxo
	 4Q9BUMoiziodHVXs5HUEJYHJiARCl1SHe4pTZDw6X/NJkm3iSIcEE6CS7TYoMp65ZkH/l
	 7ZhxX9nUHUa9j0mbyp4PQQGboOOa9rmRkT3m9meX6BmwyBQCVosc9ZcSCHvJXhODObd/K
	 CvS/FfWMncX/rslC3UMVj4xjIEJmdOTAkNHt+dUIWGImeKyaMCYDMmvsjj1YtFNFRfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y985qc9Q;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01DC60A3828
	for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 03:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01DC60A3828
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y985qc9Q
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-380c28f9e35so10233878eec.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 28 Nov 2026 19:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1795924035; x=1796528835; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
        b=Y985qc9QTsi8XQicxRoAvwDdcVKtLkvwPYn4bwnvAMrsQmGdzWP9mJPn8gaVedqOSs
         PquTBFP5XiZcx86C27/EeOvy7yW8PQ52IKi63EHQoXbeuzok26hmkuNrk5sUsNzIVgff
         65y0jkYqvBh6TO5KY7Tv2ANCvYUmMs2+rELYGBH/klsN6yv5nY4318CTs+1k0SZCfWVX
         VXd61LhxgVB8GgzLdfdkIj8JqcovwHW2YFrEhdjy4Bx+IYyp8I3mvSLULsxlyHbHxfqU
         4Nq3egg4glmJZMkQ3KZpTsUYOQVuKgGF5f/jXLTHJh97C4S285npHVPeRqyET/1wpHZu
         z4Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924035; x=1796528835;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
        b=paNXu+GUVdZ4CVL0bZICzhL74hcuznLk6TTu4o5zJy9srJeh1bB9Rm/gnjXDJD29QZ
         jIWPSM9PvuNyIz6V7efmcbjsFn+BhGVdpP+/aFLw3KY7fTBFpCB6/ebmEjlvNizRZxmw
         lw+tpI/NSNLrKQxux0lArorlvKCifT38BYapuTk9x7IAe/ClkZAwNa6EjlIOyYnbhw+d
         2Fpr+ZQSyjiB2v/FFFbRkfKhERYZmmiQvGfFqK+E45Ux4yo1nHbTXNMzRVv7Q+pbIv0X
         mdH9zRJF/yDCcMzrOMChIs3em4yVaglGjwiQ/CNMxPvUu1tfc05lB0gMUgwWLzoKLQRf
         R2Xw==
X-Forwarded-Encrypted: i=1; AL+hErHyIrcR5zyh58dGxrTjybvki6dFJ/Pgn2DX/ex7Zws9blV+wwOhgtr3DRFUON5fu5W5VAepIFAJbNGXNET2@vger.kernel.org
X-Gm-Message-State: APuU4Z+YUJI5HO2N/28E8Lr4/2jJb+/eD+qbK8G+tAZF/MuiDofa5MCc
	XMf4+/uM6lVbwNh1sErgQ9TM+aGTGvA2t6fbgajt/vAk+lhtEUSXJn/i0tm8/77mPw==
X-Gm-Gg: AZFdTZehBh7GXNNg82o32GFU3/aumkWnd6XPla/TSHAewk2UHl+n8oHWVqaXL6svhZN
	owpad/dGqm+Rf4rruH2VaxYO0+rA885vfNbkoC7eagHwjKaOi0Eb1qFsdldvifCy9C+tyGnJsyu
	jUH7F2Cs0qRcVRZge6SjoaQlwaVmy4iacatoTjUb/B/RwW25TevpZvrWErwDw2QPEFMCrnyh/Pn
	rHQFXGB+893dHvsp2t/1vqGBeQGwqxi8Mv33cgSgHJBwG3D/W9/jVJPV5fISuw3EFsmmeroyFJR
	VP0aNdsGvVXGVU1F9JzSdN6wnmXgoilB/IUX1+/0dypAzOJhq+dpUCwLDDBQvwgcpHKTb53JSwF
	CbpgkYM07IDGEU0p2BdFDYZ9aPiiKIw/C0U4XtLO9/l64QDDTlLQ6PCEmw7fYN5rbcZaimgeDiz
	yvQGaMqu3QDd5NpdgNWRVoIzeJ4xSh/7/WxMA7j75gQdPBKXcqoczJ0Ho2Z70zhwE4UhHHqyUUG
	UBCCXl1Ktv0IUxEzS3V9OR2NpfDwD0krRsXm2XrUTErLxy5ai+zLeNGp5mEFVkRDnL78k12XT/d
	h/CG+FmwQbH68L9g7R0HicbrDAEC06cwJxHhD3TaJjfmfBc=
X-Received: by 2002:a05:7300:1911:b0:386:ea18:7868 with SMTP id 5a478bee46e88-386ea187930mr10680511eec.2.1795924034991;
        Sat, 28 Nov 2026 19:47:14 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm91276018eec.6.2026.11.28.19.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:14 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v12] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
Date: Sat, 28 Nov 2026 19:47:02 -0800
Message-Id: <6D1D35CB-7F92-4C56-A691-3D2F67B2597F@amacapital.net>
References: <20261127183351.952174-1-shaopei_1012@163.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>,
 exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Matthew Wilcox <willy@infradead.org>
In-Reply-To: <20261127183351.952174-1-shaopei_1012@163.com>
To: Shaopei Zhu <shaopei_1012@163.com>
X-Mailer: iPhone Mail (24A446)



> On Nov 27, 2026, at 10:35=E2=80=AFAM, Shaopei Zhu <shaopei_1012@163.com> w=
rote:
>=20

>=20
> exFAT has a single size and valid_size per file, so clusters can only
> be appended at a cluster boundary of a fully initialized file.  The
> destination is therefore first zero-filled up to the end of its last
> cluster with exfat_extend_valid_size(), leaving a zero-filled gap
> between the original and the appended data when its size is not
> cluster aligned.  This keeps stale on-disk data out of the file and is
> documented in the uapi header. =20

This is weird behavior from an otherwise fairly reasonable API. How about re=
jecting a request that would require inserting zeros into the middle of the r=
esulting file instead of automatically inserting zeros?

=E2=80=94Andy=
