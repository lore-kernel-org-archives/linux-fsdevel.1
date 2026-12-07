Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648598;
	b=Kjd9HM4LjWhUDgJKvdnEbyHRbEtzq2OzGCY4Tvzo8RxhCa09stA3CEUh2WP/aOX1l0vI
	 l9hiic9zIH3MANe9gQsEdH9KHwgI4XE8jDOa3ypz8eZuLDdDlFh/J849W/romvWVKVBJL
	 wyLjfJ++WFdmodyFdUjuf0t/0M2E7744dzSleh+6Ca+/fuwShNnuhrC6loRpM9oAOcUEy
	 86EtIM2R+lrzl5v/W13TydcQLXbNmg1gBTZx9pqVJyqcm7Q+IV/8RfKpFzX9wvxYRKVBR
	 Xav/IlZ2E2wd1pHMB+ScBuFGrd3T8qXobQKAVsNGBBbmT22ypDCc5rkZdMCflWWe0AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1KB2JjGsamT6rtNWr+he6fuIEmypeXgDyhSUzmAdN+k=;
	b=KUtpkm9N9fWUjVq4ErIRfqLcxn4VrgmMWCk2eYRK6kuT++mp5lM6vd8ODVlLl4PZH9iG
	 dGp+U0uFPQbjATLhN3Q6DiOPVvomdCVAtZPLO7aH1Y1EIPvRSiNcB4MdhaW6KXjqc2iN0
	 oqG50tjfySBkPzZNI7u1hUfgUITsbaNveHLPCK7TLwdQiVmDFsXs8PcIP2ugRysnHI905
	 EFx7CjU1zSjTMg86LcAwUq0lHLWVH48XoTO0egqc3kNWRSwrzUQtr56nx8dMBsgdZ03FK
	 aIlLWMKo0UPildpNqzLBUEQr8BoMyQ5m5d65sJ6xKI1qyHuvM5rA/B24idS4o9K7QSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6vBCTLI;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475FB606A330
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 13:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 475FB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6vBCTLI
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94a7c04671bso335713085a.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 05:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796648597; x=1797253397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KB2JjGsamT6rtNWr+he6fuIEmypeXgDyhSUzmAdN+k=;
        b=K6vBCTLISJCt6huaZ8l0q1WyYxvnoFf35mrwksSMcBcAyBkNO+PkSdmHfnbDliJeOH
         DbbUQLj3YXfFvBKspZs6ZDa7TCsTEJgGaeQK+RfMbOLfDSflDWIDZEZrqW2u7DNW3Tso
         opMJA4MAqS9RUuoLJ0RrIYR8XtOxF/keyzDKB+zB4I01Jvq3lCA5xsnpHzw27qfJvkWE
         4+Dx8sOkc7LqEw26f9UQQkGQMmvIJbzLaTUheqsuiDY6D6zrMvsfoQuSDp0SixDncVaj
         fX2AAW/5qF5Eo3LRxEML+SjE7Fl3u6YVZGHOeCMQ5GvZlXoiTYvSujQnU/WLhZMAuS+R
         8b4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648597; x=1797253397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1KB2JjGsamT6rtNWr+he6fuIEmypeXgDyhSUzmAdN+k=;
        b=U7z8+14TB2v/ZoCPHO8JFrSSELtViHrTQsJ8iM6SJVN3R+3pu+HGR6vK8EMSSVyx21
         4KgPJPq5vEOZ/Vyl9zFsMYixRmfDV22PtyOrYo+n1Jdi0Q35KMJMCqlY5atEn82ulqtG
         BpW6bC5MdK0s5CeMfrlP/B7v4TdQapTw6UAABVcnxZH4JfWYXFOfQ2nNojkDCz1t9pZ9
         gALlTcexxn0HEGm6iWzcWKJR0idhDz/GOt+TupotcmW0Hz/3CztIdha8n0gK5J5En/qG
         Ur7hRngmowmQZQnEbkjDOPzkvQWIxXaToO/5+6oP+1CNzs2BFrb9UxUrlKrS61nWBKHX
         fReQ==
X-Forwarded-Encrypted: i=1; AL+hErECWCcX+T/6y5R6LDHw/EZuN1N8JbCgkHOmLksF/2E1Tfl5u3utQV7M/NT5uIDodF8k3ohJTcXG4NxxBf+Y@vger.kernel.org
X-Gm-Message-State: APuU4Z9j9vnwNqwFk2mzQBetgF1XLQPpdzJR7QQ7ZMs2lHtrmZ7l+8h9
	Z3hMhOf/rBp5otBR3f+8KkOik/JjOV/7tSFKNTqjqnucPzipcsxeHMaB
X-Gm-Gg: AZFdTZfZebup2ggkZAo9oUSq/tDVKEoI9Ybis8Gvvu5s2kEzOAlcghcaSPdk0VEoLf/
	gUHYIz6wyfSoZxDP36hKO1HbBfPP/Kb3iQgEezusf/EqG9Flx00UIjyKZtjE9ljoXgbgMKhCro4
	y1qRCkz1327S+P+uvTqLcrtzDEjHGPF4noeoOhxcvm+rpniuh/oR8avBmRiFnxf+AB4cVQzoly5
	J92K9pQAQyYjGV2IK9GTFWEVNfBRkmt5iQ+UCyqOKdNwlJG/TBaQ1S9H+01AGpe9VU9xO2xiA0h
	kfnmTwYA/czAgjvjbAMGC6guXcQu+j3Jh2vobn9O0nAjRERBuRfVfXCHmUDpCN7AzbIlEwo3j55
	yjbCDBb5dHQ1avXPFsGH+toCgxRW6XIYm2ok6nxvZ7HRn9OheZ254c3vDSPbgvbAtal9ws4FwM6
	cwctUJFlv4cZ8IrKKZrPdNypuTqFyKP9Gqjns7dzETVzSF2NCn+kzyUOxdAq0GtQ/CXgcXrlKif
	bEv6m4TF8ex1HpxQRysvUjbHHom+SR1UG/vwiPSOFYCMGFJLMdxlGi8TJtdzwUS+fCadFYLz0op
	PzszN2lLQ0lCLVt3boHDBdhS
X-Received: by 2002:a05:620a:4405:b0:949:959f:e213 with SMTP id af79cd13be357-94a82e0f6a4mr1331883485a.37.1796648597144;
        Mon, 07 Dec 2026 05:03:17 -0800 (PST)
Received: from Gentoo ([145.63.172.185])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4eba7asm926861685a.28.2026.12.07.05.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:03:16 -0800 (PST)
From: Bhaskar Chowdhury <unixbhaskar@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org
Cc: Bhaskar Chowdhury <unixbhaskar@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] Added FS_STACK help section
Date: Mon,  7 Dec 2026 18:26:31 +0530
Message-ID: <5e78b1430cb79b08489ae56364f73a2105a16c4e.1796648184.git.unixbhaskar@gmail.com>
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
 fs/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/Kconfig b/fs/Kconfig
index a6a51462303c..7a29ad91dd27 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -26,6 +26,8 @@ config FS_IOMAP
 # Stackable filesystems
 config FS_STACK
 	bool
+	help
+	  A stackable filesystem is a file system that does not store data itself.

 config BUFFER_HEAD
 	bool
--
2.56.1

