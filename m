Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126682;
	b=uZGyePh0H1bMULqeZdFuHahBWVyIRsag1JeZbkq1gECPcLUMVG8jz8wB9GhUe5Axp4t+
	 hIKo2ooNa4rHBHkoODNukbhqzp7pamerI2ObwAnh+3U2S7o1qvSPtxenBW5cBkc3u5dRo
	 8dCk0K+QcC1ylPdwxqe0BnGC5ospHy11ucP/9hcVUD7yPATYdgEqafqOrlriLTfQ/xXdr
	 TPRnhJLzKTq1HD6KOUq7ViW6G8NHXH+RWq94We9TZJfGD6irS1Rx1EuA3dJUhe/G0Vmas
	 k2FXimLaKQXjQ6P0DOTpWSLNF511sRM0oqjI/AsTnp/QIEJ8rcJIV3Za1zyl54x1SBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
	b=oLqimeIAa+Ngtls4pSKQ1NeG1la3FDiQsI9YzMx6/PxmlORtdY/J+lXdE5wam66GZn5k
	 k3u4bZ+v50tNnFVa0tM0cgwL2oDPGHmb/yBVsBRv0/fB1DIN8f+xU5E03HsGymEmuxkF/
	 YcFvNJHBhfAnm4ynmm3MbaPNGwsd9YlPq8rRlXMIQ+rDx0yrs9XaW201WNat5hIRei9YU
	 dwMLzyOVHGkF5q7XgnoaqoB2HEnQwIscs0Pj7c8hbdxbrSIRy0GBYSveGAUIWbV1B63JX
	 Kmo9KxQ06cgkkANUXtyRxoEPXpCLD/hR2Ux7hVYZ0h89HpfrSpIs3wKuKdfTObpHAOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="Pp8fS2u/";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAF1606A321
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 15:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AAF1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Pp8fS2u/
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso5263505eec.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 07:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798126680; x=1798731480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
        b=Pp8fS2u/yKOM3Ms0QCRkIqfjTjAs7o9S1kUq6W+bA3niHliUCnI7FSmsd+16ivaB5f
         hO2ggd6MD9HTgk5ovRZd2JR4evzw0U5pMbXSwHJkPUTezSx27Y/2hQ3rSmkd3zvlYYh+
         R0/zpOqovhA4dd86tPwShzrUaMbM1ytA4nbg6061j6UuZUHHyYqg0YSuddFvFKBuY8Vx
         5UcaoDmUvcTG/oDzmSajWELIEV2Mx06wXMctjIcAdvXe7MchPTKEP5c2hZU5NU/FIHdN
         D2RflusvME/bheK/Fjtez+UGm2d2bEaxMt9p/MLhehqCrvC0/XfI23nuKqJKWNSw2Ev/
         OYZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126680; x=1798731480;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NsrpxTxlFj5SJmlDna2Z06fXkc40AujstmK7bxQap98=;
        b=Joz0tVtlqkxEqPKcmuBACUPz3uWIsKfsiBAZ6NpPHgX2o3p9AesjxTDi3Du4WWiWZ6
         nZRbxptUTi8YIQWK5d6Fq4SI1yG4zZBsYxGK+pRo1xu3JD0xakyZ77GqqnAWyKvNfrUO
         /BhDph3piJN7Mx6DDvlDk9IwMwVmC6v43Nt5cjDVuVGKqoL7bjZbHHQ1MDt29VA2xZkq
         ON1nOQi7y67hgvKBtnKEG4OfudEQwfhupvE9ZVp5I+S3ReJ/s0wkuxZNV/BjZ23yUlWK
         tbIfnbDy+IFw0UsBaigbxDpGJtNWbq38qRlbTZcvNs+/ZOpG3zyjcMtjsi5Vw0w3oRJB
         SmoA==
X-Forwarded-Encrypted: i=1; AL+hErEbxi9Zpt3g1iuUriGv0p4QKjPRkkn6DM/Rp3elRy6btjwx8iElqj3frF16LKayCrMJzDQTSJfDuXnQnu41@vger.kernel.org
X-Gm-Message-State: AB4q+uFWI/+n9BxWowSeCAKAM8+R1q0JAPhPMEZsmtJQ4bAptxACpWsK
	G0lnbMp+R+5d2EHuPM3OGDve9lbwV/mzey2H7/onnw8V29wN1PnoBcVACceru4NA3Gs=
X-Gm-Gg: AZFdTZdod6uIdViBjgUX8Ob/MLciNeK7HHNfPHtXWg2fun2ayI//37/Uy1uJrathFvc
	n/Cr4JoU0Ylatr0BrVis6ywQfmVkW1lKDlKpnW/f4ZpXTjQUFZvcivWyuHUPVLesRomU0gc4UGL
	QuBNrLxiwQrLa7IgFgY5Q/77/wmuRqIl72DxglkmmJaakoATt7dYsQHjPA4U+5lbyEQxavj7K4Y
	AA30xIWMJh6tvOFJ4+l6gA12ocIU1ho2FC1V0Pr15rfFA1Wyf5od90R0loWyWjZKmh8jOoMvbMV
	lJ7kVNYsu9SzuGvnT4shperXiPHawKFPNSfBGavnXQhbHSWwPot3NPFYbAvb507w7FbQTEVs7Ew
	Vm6+IJ+KukmZGMtRmmdNfEVya0kI1t3u2xsTtG0Cw4hzm8n0gsISDNLOaOJ1EgRKLbPSUSu7GSK
	ejiF7eafXdOh6POWEMeQBmfi2MSrCzOJUUiTV803ISY4eOyezrxBnUXpIOcBzKDmyPpGX1WccyS
	5wOagBUKL2Rl7b2tx3fKtWfvQXVDb3OFv6cg1EpD9xmMDPdhwjFvm3yMDmDQK/eIy9RmNfHQbo3
	3e7KJMi7ENSV6c3C2SfU7c18zDCFhi5dRctClyhjtVl453miyuqV5ycTC0w+ao0dVV/zkSqUxre
	PpDhFwGaQJzucAD7G+nyBiB5EXKaQs22aQ6xsc9El6bQc2kLZyWfikaPPeTlzjVCsifgLSUvG
X-Received: by 2002:a05:7301:e8e:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38b277e6468mr14813650eec.14.1798126680312;
        Thu, 24 Dec 2026 07:38:00 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm49752770c88.13.2026.12.24.07.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:37:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179807563564.84257.4255806979003968176@mail.gmail.com>
References: <179807563564.84257.4255806979003968176@mail.gmail.com>
Subject: Re: [PATCH v2] io_uring: defer request file release for task
 completions
Message-Id: <179812667938.142867.4495705420720438585.b4-ty@b4>
Date: Thu, 24 Dec 2026 08:37:59 -0700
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

On Thu, 24 Dec 2026 09:27:15 +0800, Ruofan Zhu wrote:
> __io_submit_flush_completions() holds ctx->uring_lock and calls
> io_req_put_file(req, true), which can invoke __fput_sync() and block in
> a file's ->release while still holding uring_lock.  For FUSE with
> writeback cache, fuse_release() waits for writeback and the FUSE daemon
> needs uring_lock to process the ring, creating an ABBA deadlock.
> 
> Keep the synchronous release for SQPOLL, where deferred task work would
> delay the release until after the completion is visible to userspace.
> For task submitters use deferred fput in the completion flush paths so
> ->release runs after uring_lock is dropped.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring: defer request file release for task completions
      commit: d8d90e5c1d36b6f92921781642adf3e9986d152a

Best regards,
-- 
Jens Axboe



