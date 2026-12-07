Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648592;
	b=ZB2YKLUW7gOe6UCJQFfcAQ7Eia8nyDOghVQDYYfrh7hg/hndjvaI+ELA8VACFio9TaFP
	 t+VVJBklIHQFCWf5NrJvxuK5yyAlm/J2/zQ8ZKb0fybvOUoPM94i1PQig0SFonTJDyJDb
	 hKVGWH7/QanwdMaTE6189BzsTIUVdx0du43vBtsyVNDwPYSb4FVxxn5L2nMCYguhYdYGK
	 8Dh8PDbydxKooZzrBvB/faDHJ6hpfTvF/KK/YmIPEFAjjM0Ko6goEmvPbaBEKHKgvEXGz
	 FrjlXPypwiJw05DM0jBr+WonviNNkxZeAUkhqqbZcMWd21LNNu9WKTDrxyg6Veu31rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rJuRl1SrCpC/AG+9D92tFJwEvc1HMEdqJ7FNbBrL0QA=;
	b=k1qDRgWB+jTI7dxiY2QG83GsO1r9GkfisYs91ZHCPiNK1wkWEaLPdNVckk+NDPLQbcRb
	 TUkO0nug9fv7GFc3TkqrBJpJrvGg54Pqs0npOeLJpuFUZjI+AOuonykFTpOaKsWQkcIgf
	 biXmVyLgpSTEh9aWazvbP/7lZSRvzbUoOWSE8CjKwlmr4O/JMyE5J2QqMKr/ZE3s9voi1
	 zqFNx6yChlN6w1NqLxAYfiyaoz/Hc7oZPkg4qne+IXT9cDEGhzQQcv9vKEIe0/oKD9uxt
	 1y6TPFTxI5+hYHF2Cq5pY6BVfdWmJH0tyuyq2JHicut90cqVfl5eIkB28GfCHdv4Q1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8Wbutjg;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85B9606A321
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 13:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85B9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8Wbutjg
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949657a20d7so317599485a.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 05:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648591; x=1797253391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJuRl1SrCpC/AG+9D92tFJwEvc1HMEdqJ7FNbBrL0QA=;
        b=j8Wbutjg5pAfq2Y8fELODthfBxJtzX5mD8ZWQXJpK6nREz3QJI1D7xE7tTCEjFKG6r
         HPGW4IxjYhhR7oHnls50Cql+5sYufIoq8xTk8RCc8XLHFw8Qel/dGWyor6jlN6BNvgWw
         HDk3M2UWCs7SI/9HM1zfiO/uJKpveH+gPoVrY0+U9LocmK5R40DDIWwY9wDAtY9eFs9S
         qd0uYCv2Le2fi88nUBRCUVrqdL9aYZy0IpO5KezYXGHklzFgpg5MVLZTCrfFcUzJf0WH
         8tupf/qZ2aHzTyLKd2bm86UwlLcKneOhAMECl1hMV6gMYkzQ7tGKjLl4CN+Z3FpFe7AN
         b5rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648591; x=1797253391;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJuRl1SrCpC/AG+9D92tFJwEvc1HMEdqJ7FNbBrL0QA=;
        b=DAM4zQQSq73l7lfO504G8ZbfyGXeGe08NPzAKIGHLkHdUOACUTM4oUZsQumEAUriqR
         Px2GCIpW+t4Xl2ihUX0bk3jLSUoV/rzt2rOzRf2SKrKQmn/AVdOXgRi3/CyhMrZHGQ2E
         4VBxzLknSbatA0CiwTWdDXaPd3ga+OtnNU6hQxlCNDj6X5+Xz5Xby5v48yjJ4aT6Dehs
         BX06Iha8rnqO3dvbaeZNj97shER1Iz8h6/QgTJMbKqCbDMl9FlP9birkWgr5OIEE3a0w
         V+CNDjfl9ArlA7EY8+wMfoPsIDSPZP1g6HUKQmqtpJvuglz6+A/g+v3vqxFjQhrZ7Df7
         I1iQ==
X-Forwarded-Encrypted: i=1; AL+hErFuw8qt/Hsk17TMrfHaTepSLElkbxD3H5H2IY/aO/pBTVzMly8gSn13KjMKoU8wuAy88P83ev9kiGcrXR/a@vger.kernel.org
X-Gm-Message-State: APuU4Z/15J4X+Tg7hwUwGkeRWfsyn2geCl1TlndhjMAvVKXE4jNpfs5C
	H368OohYAlcrGAQH3JxcsYKhwNGX9BhZwaH91DumDv8A5++qRNhloAI/
X-Gm-Gg: AZFdTZcd1BV3G2yisNv5lpcmuHChPAdbFV5KE3pnBGGHkvNcTGavmPpullCqzyn/zi9
	WqbRsxLwICMrZhUFhUX/ebLUMF+eC6EfwjfLJPWmOGup4Cw8MCI81SqxrqlkhmOYtzr09F8aREc
	Dg078YFhKzt6VlHYnnxgOy3p3pUWocnTOg9Ob+bxh6FPjtGowaepNEwPTDtX+jUkE0S6MDk0/ni
	d+vmu61aOIOJ873247ooRT8v8+Ksh53MSSP26sHnoIs0NUjG5SSdlSP24MVSCalQBH22mL+mwnT
	C6QKBQDp3vDwk6ZNLdvh5sr2WTl0lUy4qjQVTYuz3G1g4JtMe1Hl5X47mvlwG6210zdBn+s93Yq
	Ip1w7Kua+8wd2uOyGOw1BMs8j40p8kJtW0OhNb3TgcrEXs/5thWCShlNWYWFnqX1+x6R8jBlrdl
	nFMFOCDlkMuBnQJ82Mq92XXNVtASbzd/rVyZsNUrw9QxkatYpw9d0dAlcVdPL178uAbTcFNRrAN
	S/YAuRhcmF/GHZS54J8wBBfRsC8L3ECGHGkOMjSex+rFKk9WIM2QcYB9GNLPSCIeNe41vaQGa/0
	rTK4NAGKVo4CeLdl5R0pTaOU
X-Received: by 2002:a05:620a:450f:b0:949:3c50:12e with SMTP id af79cd13be357-94a8268d93fmr1505054285a.12.1796648590688;
        Mon, 07 Dec 2026 05:03:10 -0800 (PST)
Received: from Gentoo ([145.63.172.185])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4eba7asm926861685a.28.2026.12.07.05.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:03:10 -0800 (PST)
From: Bhaskar Chowdhury <unixbhaskar@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Cc: Bhaskar Chowdhury <unixbhaskar@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] fs: Kconfig : help sections added for various variable
Date: Mon,  7 Dec 2026 18:26:29 +0530
Message-ID: <cover.1796648184.git.unixbhaskar@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This is an actual human being with flesh and blood. Mistakes are all mine.

Anyway, saw that Kconfig missing the help sections of these variables,hence added.

Bhaskar Chowdhury (3):
  Added FS_IOMAP help section
  Added FS_STACK help section
  Added BUFFER_HEAD help section

 fs/Kconfig | 10 ++++++++++
 1 file changed, 10 insertions(+)

--
2.56.1

