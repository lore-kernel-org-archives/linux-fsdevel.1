Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648595;
	b=4Futx4ef1gk3uSWlcb+83kBlofz9fBSdqX8EqG07hO10SKGsZT3qKOBdoJKO7Z/uk/99
	 ApzldaV9+/KpD0ivYiJ6IVDXAhrNHWXDBDd7+rY9iEfR0skmGlNU81mLlg2aF6GJO21pS
	 luaAlrS//8R68iQL1BkuzeT+NNy03vF/C7F8ZG9rnXJyJFA1vU+It6059UEV2AL6/AGLs
	 Kb2oc4e97TF2fMzriMqzxaFgiCe8/ay4Wco/hrheUzEMMeJWOMBdfLvU6mNgqlXJYkpVM
	 CvYqD6MSMsySOZTHcOKmcjfWrmz7iDFrL2peDxPsOpHXfcrp5uQyUIYNAryZWgWO6zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6vz9zUsYaXGtYR6GAuNI/1T4IMAF7wh8UALdnjhYV8E=;
	b=jRZc+e6CZJiv8RSKnfK0ytdldrjHaJI0A3+2dhDrR8YniyJFN07pMf0iE5WR8GVMCjBq
	 ekjmf4WNXtvJPj+nft4B2D3AC3bslGFh7K2YKCfkbQEK4KxcYBB8cbXJHh3LlA5F2JZDw
	 MC5DjAhRCMRecpjIZGTs//qw7LYx3QWfqQiYpwB65efTsm34OSHn67mIODjhkXhFQEimP
	 UpPnW1LysbTEwOpuGUAlHwdX8OwHa3TJMTjitNDiGdjdwHS1NaPSg17t6uTRn2qyhn26j
	 yX7nFhopfdQ422Df6KKMXCLqtAsoX1hKgwP4bFIzAK88/pe0gGPsj0DI/rweC68fihg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbRiEJue;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BAA606A335
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 13:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BAA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbRiEJue
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d360ca878so25434191cf.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 05:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648594; x=1797253394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6vz9zUsYaXGtYR6GAuNI/1T4IMAF7wh8UALdnjhYV8E=;
        b=PbRiEJues2WCpUQgSeh4rZsdJMGBX2cplDHRlYAxURQPZ4zDOfrSz9Z+AHok7W/25G
         TtRLoZCEBSnmsa5MuO738Nxk0gGBK6SEJenNwlf6vEB/o33dD1Ym7HF3Ux0yRgXKbhfj
         NY9sZro8PG3RCGGCwqsFsSnPQXhp33FGm4YGi03RjLXpfOuJbgelwgmtenrT/Xv1YGSD
         Ntwhc8Wxq+0ZMwZ1f2TaMsMobNpKj/R5kWFjX0rMgYFQ9ZZ2MaeXr1jEvTy6nfJfoTSE
         /Aaamk9xfW2zCGbv+N/ZXfQ4NBKGeenPuEP1F5l3jmFl86xv5xElTZ40U1gOq2s6zDL3
         O5og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648594; x=1797253394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6vz9zUsYaXGtYR6GAuNI/1T4IMAF7wh8UALdnjhYV8E=;
        b=0VlcNtA9OKs1lMPi5oWxoy31MoRqdUmQF7j+An+DnItmMzZTDfR3X5G39IXer9/sIP
         ZeM5H0NhRtNGAdjH5L2kcfAhI10+dFTzssPITgXWNDeny+rpyhpbDUluJWKBeqO7DZ8n
         Wt4ocJlvCvrFT4/i+X0FBFXOYMZylkAuzQmxOQRLn/nxUrBaaYf4S2t0Di3csT4ueocs
         nbfV7g9OkThh4Y+SDGpDArGCKFsApS3o4Lye2OoIftpFPisU8uWuCelau4HoxJlD0LMj
         vRsLZ28SlcLSRSqDP5vBcCKTaYPjlaZA+WevBnmc6rg2z8NBNBXqfiz9ZuZ3fm2RFr6q
         KI+A==
X-Forwarded-Encrypted: i=1; AL+hErES1CTxe+Io+QyAS/lHaSHUf9zlu5jPA1CwH0G9q1xj1L+e77VBstlGr3lgkOsG6BN7UOlzMMLOY/OIZe+7@vger.kernel.org
X-Gm-Message-State: APuU4Z8BgPEG8dWtNQu3gPxPQcGBptA+FVCf6hobQJa0WAQj3h/5ySFZ
	gL5132ePJ+3SHqMqI6tB+DmletOjbJjwWTiWhb37cJVejQi8pF5GI6IR
X-Gm-Gg: AZFdTZcBQW0+JtaxFygVUl/gC4CIw2dqud2/LmOP1f6Halxk1AGJecAYvK/4dt3unPP
	Whm6GJ8UVZiEoyn1OW1Nd9zSwHed5Zoem6GGtbh1YwcrfbxtP/m7QsdT6GJsjy+/dSWbbVb6RZp
	bvYhoa5X77TjPcXr1cBZYB1W0pI4R1pnky4AEkGFJBnjxY2x5ql+UAYHQdILA2pehtuMx/+DjDX
	taiEsnHiekP3l1pMUzZ6LxlCSjQfBGOAajONOUCFDeXHdi+MOuRZaWRxE30HnFE2jN2aie5MOAW
	fD6JdPs93ge0rm4tg/4dWsU0miFb48teqRPVHQgobNHsLjmKXxR0uGAeVNfy3Xq7/jRm+Byo8vI
	wyR15kCAlLIviosSEFR3BuYzY6LiJNGYP76Gb9/LGU0cpZqGzyWN0YAPMkCLgbiITgIwprEF2Rp
	J/J1N8eQu5APfydDXep3WOIrfVG7PPrx9uEM7q8KGxC83ONZemDkfYJLnP1yoQL6MgyN7Rh5bcD
	J1EP2B0kpSCtX/3ecppKSyohXaJ7g8j6hO5XJWV+eVCZiobTjBnqLuHqOMTNSINX3QCykE5H672
	H+m98c2vU315t/w2eBNp6zJj
X-Received: by 2002:a05:622a:58cf:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e38d623e8mr142119931cf.35.1796648593841;
        Mon, 07 Dec 2026 05:03:13 -0800 (PST)
Received: from Gentoo ([145.63.172.185])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4eba7asm926861685a.28.2026.12.07.05.03.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:03:13 -0800 (PST)
From: Bhaskar Chowdhury <unixbhaskar@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Cc: Bhaskar Chowdhury <unixbhaskar@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] Added FS_IOMAP help section
Date: Mon,  7 Dec 2026 18:26:30 +0530
Message-ID: <faa973ce04dbf9c511c5885ae22e2fd8f3647d60.1796648184.git.unixbhaskar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796648184.git.unixbhaskar@gmail.com>
References: <cover.1796648184.git.unixbhaskar@gmail.com>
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

Rudimentary verbiage of the purpose of this variable.

Signed-off-by: Bhaskar Chowdhury <unixbhaskar@gmail.com>
---
 fs/Kconfig | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/Kconfig b/fs/Kconfig
index 54cab974f849..a6a51462303c 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -17,6 +17,11 @@ config VALIDATE_FS_PARSER

 config FS_IOMAP
 	bool
+        help
+	  iomap is a filesystem library for handling common file operations.
+	  iomap only handles mapping and I/O.
+	  Filesystems must still call out to the VFS to check input parameters
+	  and file state before initiating an I/O operations.

 # Stackable filesystems
 config FS_STACK
--
2.56.1

