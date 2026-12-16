Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387075;
	b=qw4hMrjWGjYYkI7ao7VTQ2QftInUPpNkoMbSpQC9JOKiD/HvmSM1Ir2nsheBcFXqOIB/
	 LnD0r1JHUVIHc9dCc1cm4HcF5C7ONDIQFswU+nBa4aEaKWiK81Gj8eABnldAzPTEBfZrr
	 GOx5jKzFfMkqSwweZEAsXNjPvHxVT9W4HlwyYoQ9K3RwJsqsqYYzatKe6GURgFYBMxUqG
	 UrYU6CcTeVRnvqcdgauiRzEkqZ/YWi7M2Z5IFkKdXcqj9bGRrxgKih6ATykYLe0OgsgeW
	 qwai4UJdKReXy5Q7TWb2cprqBjzUPmQ6j0z9cgTs4CYAyqNWHyyBC8WaflWYkhAhh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=l1SWtmF2T199SKJJh+Wr4Agx/cGqKi8xoHsku9DSWTo=;
	b=0RQiGoBAdS0tC0x0TNO3Z7f2KG2PRCKXLyw7WQgZgwMKoPB8gxYrlm66Aa9w4oxbcJYN
	 mdD59GGqitDWC6aPofbWIDaEgVNWVlcfme1ggGJqe2jdKa/efKTvPt54DhxHoWf/RugOH
	 pqEhO+TBREbkGJ+lzIESPMCPhqvtgj5xrOd56ofMiPkRJ+mAFO8vvDWAQ+mw3PPl5wPG5
	 VE0Fsq+Bq1AxIh1QgqKLe/ONO1MLbvSv85FvWbxwjO1z+6GL23sCFAppBTwnKdH/HD6x8
	 vfUpDKhISmxwNpqmRTR9QssCoEi5SkFsyjygdeKLCSicAOeP/L6WXnOJl6tGzZuw7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KirMXxGa;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E73606A321
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 02:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E73606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KirMXxGa
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so750627a91.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 18:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797387073; x=1797991873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1SWtmF2T199SKJJh+Wr4Agx/cGqKi8xoHsku9DSWTo=;
        b=KirMXxGa2omIIgKAS610at0x2uU522UpCquGC+c6fiP7MIPxzkwipIXDV2LP0DwRwe
         Y+ekEr5vRmamXLNyx7jIlSx21vbXhXIHZy5Wy9VVWfK9RlahVJngcOqiP5fufDbtz1BF
         3l2WZ0nY2MKamrjB6Scfsn0E9C5cJr6Tfil3YGzYaX3+YVI6F7e4N/NDIi7vgUypSnn2
         UiT9N2qER+SCa/oR9RANGHsb2B2Ut24YHldVTCJXUBJj/GWaqxkPBLn3RdTBGNCs4t+O
         yDVbGj9IcZO8msIsV+RKfR4a+sEDX9KoKGqT6UnwOlHfHiBCqR6TfQ8UaqD29IfU5bUm
         K7ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387073; x=1797991873;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1SWtmF2T199SKJJh+Wr4Agx/cGqKi8xoHsku9DSWTo=;
        b=RXOmJ7cXvC1hU9oMpBTjd67g4weYxR0TCPKufsETsVe8NEm+Q5MJ/4dHos5IRBt5ga
         AVmN3s8vYxquRdtm+Xhxo7P6nBnvVgtfKlIQhzC5Re5B6M2hZ0cYUbOa+Jjd8fce0iFw
         C16a8r5KMsKsvl8J1P/Ti7U04l2pIfBaKitVaqVyTV9N/TclCh9FZdgoUZJ6G2gqCSXX
         0jULq9DBdSo5eVpev2XGDDkyjKsdQdEnkCkP8inDyxOOgEqZ1kpcsMpb/qrz1o4B7oRY
         8TMiPJtrxvTQgoqXRGGdQH0xERY6t7cS34pa1E9Ml0fmgxwgW+n56Fdr5F66VSj57OgA
         VIeA==
X-Forwarded-Encrypted: i=1; AL+hErHVcIt+dTpa7j9os5CBpbq9hszIRXhn3WJVDDwtZfKCbZRgUXcAwMBAjDXluKMFFMTfZMnOGsNRsWEn9m9b@vger.kernel.org
X-Gm-Message-State: AB4q+uGPkIXULr3ZQ3ZE9F1RRZJO/BpV81A93RvefnylAZOXByk9U9fM
	5K3HXpJj7yanAezNNroHgHxIfc21QhkP1WhlUdEB12y/Pl6zH6xMncWIV3yj0aGq6rI=
X-Gm-Gg: AZFdTZfQJdU7VDhaDnEQIYGFI0M8uVeG9V1TkL27rrvB4Z/imu8wfeKplkQ9m4onnrv
	IKbSAiUCgV/BbMab91JCoQt3xzDhQ5x7YlEbrIDEGu0anxWYRA/OPbo2cykiC0m4S6hhPIE4WLc
	dgDbkXlzRVpSyfSwmhmEPDuXXEqF74oY3qSS68yT1M4dAnA4BnBPrwWga0JShoPklMEOs2bvPH3
	txhutUntado4lMQ/DXGGG+wZOq5m1j3Q9xQBgjO3O7KaN3dqBvIA3P+GsaE8Hw9bIat/Actb/vz
	owa7W/VqAW5maJjCMgXidVWpzVuWUoT/FxEmKsxDa/8capRlqL1vXoWlR7pJJDacsuvsFXZyj/X
	yE+ZunqNzTRP8dAHqVW7j+hRLvzlFqKnsolJOCTg0/5RiNrrh3b7scwjyOkhkp+4Po+f/YeRNh7
	/wI9jeoF5nsZE1gzCCXDafipoA8mfCFvq99OFwD2qPSlosA7TiTDj8k6PecbuS3Me2meppoh6wO
	zcqK608uvznpwGRmknuFTWsX+5uBNOr1yBUHUq/POqzhzWYYfuGBASh6a/EVP0Oa+xQOqOEXeSH
	CogqH4Pq9r45G0tHTcRkHEDoglaw/Gn4KGyjYnmoaW6yPPsH3Edq+I+J0tNhKHqOOVAEuSyV01R
	M93o5teHOlogkRRfJEQ0PNjO0WfUt8kb6/1+S6wPG7D9EmTY6k0Np9c/QG2GWqB80oST7gQ==
X-Received: by 2002:a17:90b:2709:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b94ca1508amr450658a91.49.1797387072553;
        Tue, 15 Dec 2026 18:11:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm6889913a91.2.2026.12.15.18.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:11:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Henrik Ma Johansson <dahankzter@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261216-cfr-rfc-v4-1-1e603baadf6d@gmail.com>
References: <20261216-cfr-rfc-v4-1-1e603baadf6d@gmail.com>
Subject: Re: [PATCH v4] io_uring: add support for copy_file_range
Message-Id: <179738707153.229277.16793728288773354883.b4-ty@b4>
Date: Tue, 15 Dec 2026 19:11:11 -0700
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
X-Mailer: b4 0.15.2

On Wed, 16 Dec 2026 01:06:22 +0100, Henrik Ma Johansson wrote:
> copy_file_range(2) lets the filesystem decide how to copy: XFS, Btrfs and
> OCFS2 share extents instead of copying data (reflink), and NFS, CIFS and
> Ceph can have the server copy without data crossing the network. Neither
> is reachable through io_uring today. IORING_OP_SPLICE requires one end to
> be a pipe, so the only io_uring alternative is two linked splices through
> a pipe, which always copies bytes.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring: add support for copy_file_range
      commit: e2497e33c45ad8ab8368a92b8160f68f8b18b730

Best regards,
-- 
Jens Axboe



