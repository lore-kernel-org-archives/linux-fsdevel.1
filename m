Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322718;
	b=z5aiG4zAIosH1CbcfFAFu4yYG9wdHenK+iYEpPQpnY4FaNTLr8DzDkSOOEQcjQNFFRu6
	 jYjHDHCptOeKgfSrcxGMDoIJHy5/sxa0MsEnCW3Cm6bmGowu9ytkmam6/tQhVmE3v8Oql
	 dhy8EDZbEmb7aEXUOBj1/lhVs0jnO+YfJZQFTa5k5t3NVjtGUcDS7ErzDhT7UXkN00KfW
	 ad0lNnCM4yJg2aSzxcOfcZm5M7KI7LHkePrWnEyQQ1bo7JTsNNbhKCsXk8aea/qXEt9ok
	 T1y2DoJPl4plro1vc5aBQPL3RvGGptj/BPt0Seit8MWXZl/unER3FKcAgG8im/J/voQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=inme9VoR90A3SmgjQRnJiGLZDOVvpskZgo7DZs890g0=;
	b=ybSo9eov5scoN3H3dWLKtKKSk6lMmT7iOj9nPTDuI+c578jWocbUYTIxG2T284BrJUPl
	 r/iJyZS08ZM6Y1cYFyggWszKH//8oNgESRy1JSSKtNljEmDiTDJtHcbA9sD9gkRfBGrsU
	 EQEHK6yK5Ged1UuTsUDYtr+bpwndC7aCy+w2nF+VdntfpyM6i5hPbCHbOzaBtI1us+J/A
	 9hLaTI/Pbg4Zfb0mLp7Uc6yXp6v6UpLJdfpUs6uHQORgmYYCUQnRksWuOk6KECwGdCH/7
	 A0PsqNYIfWanf6zHObxwJodN2piRC6LFYwlpodWcaH5YVtO/Pij/LopxBbsXn4K0qLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyzsym6Q;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3A9606A322
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 18:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyzsym6Q
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f9938cso107155c88.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 10:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322717; x=1796927517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inme9VoR90A3SmgjQRnJiGLZDOVvpskZgo7DZs890g0=;
        b=dyzsym6QRJ51QTGJu6tfhKH4bC+U1kD/fUWr1YJUxrZBjZEROtGavIfLHLEQ2FqlJw
         0sMoroxNEMCYnbrKhFj+xLzBbFMvtv5IwiwesuRoIBNFj0LmIqic9Opq18uVGnTjBUA9
         q8CN0QHK/+edVFTg1v6i+GmbkIV5StRq9qPN0r+emRYFzmkFxE0Jq447sGm52vOb4/fL
         9wkCY9VF5r84SP0bqfCOkMi7OnTqqwfPJGzWSXNVRBtkKjpHMlxhpR0IF9GuSgY7R986
         PBdMMWhjVoOUb/tyQ8xhgDV4bn2mLLV5nD5jQwxVmH+vla0awvYQxR2w2qGPIpB6efzV
         sWEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322717; x=1796927517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=inme9VoR90A3SmgjQRnJiGLZDOVvpskZgo7DZs890g0=;
        b=plitiuulcdO1MA2cBWTXwEuo61T1WWbN2sv2cWBz9sjosnpAR2ts2NV1ISalCA8ZlO
         DG/a+pfk72gKv4esd81pbm7/c/JrQC8NBoUep0oH/9vXAUWeawHzcsNLXAm8LTF7YQFv
         drYlY+KXF74OUbqpLFwVdXTFwVkVE9B6vBxLueNkaBfpxFUsDFtyHzqKSrlocJaZX8BG
         Yl1afsTu2H7JJTX+pZh4eFIe3l6pRGj6h2vzDT6WaX1Vqa5p32QBJKJ8i8c6iIoC/zrF
         CEKkyGqHThl/rfzKJNqi2YVpqsEb0AnZMlRHFPh/346ceH76INadH8Ex4+9W14M4SvOO
         pyuw==
X-Forwarded-Encrypted: i=1; AL+hErFRNWaoivbz4Y5ycP4A0Lg1vgN+ajqlIpXU+1c0JxK/43gKZ0MppB7cOI+Hlkd2tR+2G2Hzo0awflPxe+11@vger.kernel.org
X-Gm-Message-State: APuU4Z+aJc2XxRS7Vu6g/8TnuwVIfYiao8ch9RChoSzsZ5vRqSUSzdZM
	afnrYhsjZCxpYkS5Xug1pIUlSuZyEX6q8kWvkjVhwQ49Us+E+5G4EgPY
X-Gm-Gg: AZFdTZfmjbX9ovCrcrcTFcWM94c6VH574mFS/6n8ynWblkKRo1b4PGN4s8Hg26HHA9k
	ODwrGVwiYj7bOBR/2iNjpeFjsaUs2DLctMBezXiGTU48WgQfItgfnI3Epa17dA7eri9jEpfTS7J
	ALMmMwYaBJ7vbgq+fqLmkPev2R99GV+UKwdxxafXzJZs8Qpsxefkjas227iY6YCoJrmyC7E/G1X
	fQT6y97DGCNMYJ+Mr/Ss/QjBMwbtLpTXXKQQ+z05AKfwegt0Y5hqyNfSJh8KtSPH6JZSRKEBg0t
	4ZDxEkSLtUygdB94oc5jl32BJKolBvvXEoFrLiKgOxscPt/eiQ9ySgXMIVzouMpdQBq1CInL2j7
	5brcdALO1RgyPt26ujsa4s6kmf7b5EMoRl1g2cZIfhyKpv+pOfdhOE3xIOlAbnkKGOFFdrL2PHq
	n/HGe5ilPziYp1OF1jVhAFZaqLr7VqGzr086PrFT11/x2TkK99JkQgFe0wmDcTjKGHZYmAFZSbr
	9ranPfXCJhmfu14MlLwoO0NU48ca9rgWb6S1M83Luuzhq/VTtBl2p+VfHkwtTGFMC486zHBKCjK
	rvd4LI6TSa971ng7o/NaDeEjv52kiI5Fm7OPl1AA0+pGxQpwfRjx5t4w8sEq5twCxjB17tv3AjB
	F+SVARPtonFj/sO5xZOVYl+/wk+5U/Js5
X-Received: by 2002:a05:701b:4588:10b0:195:76af:b810 with SMTP id a92af1059eb24-1b5972b4691mr19601528c88.25.1796322717546;
        Thu, 03 Dec 2026 10:31:57 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm95971474c88.11.2026.12.03.10.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:31:56 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in xas_find_marked()
Date: Thu,  3 Dec 2026 10:31:55 -0800
Message-ID: <20261203183155.4079893-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
References: <20261124213424.2224554-1-heyheyco@gmail.com> <20261126190847.3064508-1-heyheyco@gmail.com> <20261127222110.3755894-1-heyheyco@gmail.com> <20261128191203.6d8a42b8a55809048367f903@linux-foundation.org> <20261129235255.848478-1-heyheyco@gmail.com> <20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 2 Dec 2026 17:06:44 -0800 Andrew Morton wrote:
> The bug is legit and your patch (after fixing the Sashiko thing) fixes
> it.

Thanks for reproducing this, including with a tmpfs page-cache XArray.
