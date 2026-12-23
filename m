Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024726;
	b=WZsTmYUDxVsECX2/M67eG9mbRe0gAI/3odnJ4RN/F3OwGGSv9keYIxMUgtHw1hdTvAKy
	 LeqZtA7zK0zD0ZT1OsZ64xJrC/TDcWiCW5e7VbSn0tgT4nL/j16Hbf9HM8hAovk7Kb9Zr
	 qapbhBDdpV0WbLSj/YX3aYxhlZg5dExrcvKxD4JhcNQah5aDf4nSQX8ufsK4jYRVPaiBj
	 NYmrn1u628KhkGxs+VfxqTa3FvL4mH2T9UH6ES3lPS7RyZRQ84lnOie7rC71fnhk9uERD
	 I05jGcj0buz/JuZqyFHtkrUIrZkJ/fZrCyc0L9883yhBdPYBQz5cr1qRPiuEIHhl6+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bvdyErM8PZ4c4G4iSBILve8rJKEWT5W6pU8twTv29mQ=;
	b=meLrdskagLeQwZ1EGMoVeojFZ+f6BRi2zKygdQI9CCahHZ5C9FCrzXf1kNL+YmqsbXR7
	 OAHSufrx/bYYVoBaYB3HOh70L1PAu1y+WXmUB2BbjMmoCIreNR6LgoP7Ba4BAQ3VI4GQG
	 0YGDkAPfaoY0Y5arAS3G0GIw0jSaXGQP+I4R8t+Pkkf+VGgPgLEA3kdtfRoraA0c7qXkc
	 BqP7d0vf0H3SgvXQhtYHfF+2J7FSjMUkbu6cW4qc8nbXgXzGuRd97/1O7wShWybi5djFM
	 4iYME9YkyftByraCssV6a1BYDRPWwkHnXYybdrKe1UBwBvoz5l/u7oRBbs5r0S5Y0Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eeMfpi/y";
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D565606A333
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 11:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D565606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeMfpi/y
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so1581345a12.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 03:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024726; x=1798629526; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bvdyErM8PZ4c4G4iSBILve8rJKEWT5W6pU8twTv29mQ=;
        b=eeMfpi/yCMN/ZuJ0fv8RDsXY9pjKQwS8PvG4DCIVTg6gzAkwsjhRW2isPIiTQosclS
         0Eyj8j9/YaXx8UMyp3VYwYm78vRCJTvP3qMXUN+ocEk0crgu/CA+6damXTmY0Vne0pbB
         lm2dnsZThn4t+BJ2a84JT2iC+n+k5U9RGUoSCpWmKOaGDqiVzq+cr8U2JCVZS++bmUXw
         f6iCF4+KAFXFUYMKR4FazaF1Dlk6U9Bsn07SlNGdjC4+bAcjPwQ7OTx8GA4UFkvb9Ry8
         T1P/EJAS/YR54re6EB6A1P8c38gKTzSXo/7cTwap+SSvgtMQ3JJl6cpyUdXIV6IQRG+x
         MSXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024726; x=1798629526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bvdyErM8PZ4c4G4iSBILve8rJKEWT5W6pU8twTv29mQ=;
        b=pMk+dVPacHsCAnt/HpKkkLawskEH7+APwwhFjwOyCwxo36bgNbAJEqQnnR7frW37pp
         yU1FDzsL2Qo0GhmAmVg3LBx5uUJLYxPS5WlZxjHkeAyRVMBISL3ZKuOJku2NoxtHSZFz
         BaQNURa0FN9wucMRJyI1AYvj1YTigQNkj9iGtxfFAqnB0lWWs9v67COhfkj1VtjvsTyq
         g7QZSsHoAuH+CTw5vcUJZhub308t8GiCrQ44kY3J/8fQeg3Kro9b7vzjuXsmd6++qVR9
         A+G6qxcAkvRNvySk4c3DSRcucmalhUxgAHeE1egwSylXGXiJYXtB5yIiDM86E7Am7yyM
         GZFA==
X-Forwarded-Encrypted: i=1; AL+hErHBL9IcmFQ0GItR+UoNgBKUJusjGoptHdSR8EBNE5x+RfN6a0ORFqIzuft6XE5/qsKUZ4fHuanwHJTXMY47@vger.kernel.org
X-Gm-Message-State: AB4q+uHguX0FhdsxVgwW7FfVs0XkuaxYvuCfVkt+jf16FNW95RsCyBoq
	O7oElAm0WwbaTXPBG6gcUbsgCeyslKLrfjNFp0CBlTq5cq4B2gFgMpIWBOACk6jH
X-Gm-Gg: AZFdTZc6OZ53B3gU00Bk7tl56hZrcUoCmI1imnCd3C+vihdxsYczoLxdtZ8N4TwwGQh
	Vvq1LcGRv5Kzm3Mh7M3s0YMXlg4pMYYb7ONBrqx92vsFi2VAAHzFYXKVZgzP9Pq5Ke8XBFUerpZ
	dnEAjRBvvrheM3MZkY+xjiH5HOgWG8CB04Ha+K75o3OUHg/Z2O68UQL8alBHKjKXlkogACf8o2x
	iFcNYFoXIjPJrHTPZtfGJqMV35FGDuyY8WCv3WJee4Fl2v+qXJrY/MLCK1eBSBcRiYLbsCmzMWQ
	XPF6KVeUb4Hq6xj6OURadg80YUnw8mDqWF+HTylIOX5GOSitkrS5zhwrFEhXrQeblTxNUbBmd2G
	PlWptmG3pcey60tWOPPGelA54XE3zH6dNH0JGBXmk1yoDlzsgv8QcoLq7DiiBQmpnYK9NCcl6Dx
	01/b2rLXC1E3RL+tYRCF+l5DVDSHuvQxWZ5lwYIJbstltTHsnqXwHrlmO9BKvJbpb8fJd0aPecP
	WWR/eVTJo9RJGhtUoBfdob4Q2Nz4PNBHz8+MBVfcrupY2QdYPsl082pT3aNiCL9iZjf/SrUQt8G
	XjmOC2uCfAkWB3cdawExr93QI9fSs7DoQ4JW071ghjRxmZ8Hx6k4rjnBWaWULKtDMx7EKdh8dqP
	UmZFOOVdAR2TS1ofoooglXOf0fGWBK3c4CX7zke1JJeV1uor4xvNrmFGh2+sL5et0T4pKbB+e/R
	7L87r97Y0XpP1TTNTBDTylc3Uegt9sXSA4zzU=
X-Received: by 2002:a05:6a20:7f92:b0:423:eb8c:fd37 with SMTP id adf61e73a8af0-430e04d5b36mr5155094637.59.1798024725745;
        Wed, 23 Dec 2026 03:18:45 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153851sm11599793a12.19.2026.12.23.03.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:18:45 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: jack@suse.cz
Cc: jack@suse.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] udf: don't let a stale metadata buffer overwrite expanded file data
Date: Wed, 23 Dec 2026 19:18:41 +0800
Message-ID: <20261223111841.2524892-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <do3w2kv2vbyhbwivuenxawlkqxzzuqpy3awd4b7ameimenuo5k@6zasrnoiii2y>
References: <20260926023512.3035718-1-matthias.goergens@gmail.com> <do3w2kv2vbyhbwivuenxawlkqxzzuqpy3awd4b7ameimenuo5k@6zasrnoiii2y>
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

Hi Jan,

It looks like this fix never went to Linus. I can't find it in mainline
(204d9a62039b), in your for_linus or for_next branches, or in linux-next
(20261221).

The bug is still there. On 204d9a62039b my reproducer corrupts the files
in 100 of 100 runs, and in none with the patch, which still applies
cleanly. Could you pick it up?

7.3 and 7.4 have been released with the bug since then, and 62333e480d12
was also backported to 7.2.6 and 6.18.52, so I think the Cc: stable is
needed after all.

Matthias
