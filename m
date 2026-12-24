Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097087;
	b=v2DTCCZe6Rhl/6DQGj48msrNd4lLA6fg1M2cRZGIMdRjLSxqzwCM+DvNJ3CGdju6RHyP
	 JoWFjmnPwFMpVrdMtoFejQMnyBBRm3Gi/8AhZ3v+E0jMU9A/wynzCGntls4HEXmcp88Eg
	 yBeksp/DMNPRyxYsAYv+2rYd589Ltz682FRs6CpphCxPgrZwppRIYkan1rEsitm6dQ/8A
	 FlHS2y18w/V/hJQWmWAfzy6yFjzVEQZGUqj2xp5rD9YGLQqoH+QK1V932yonj0cJWwVwB
	 i43XX2rVpOg168pGHDOFw7eLbXNrKgeQBC0DhBnHnL1TqNc/stgGwkD2ohdDmOT8xsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pbG7XnfDPRtDNKe85Pfz2OPSpqaRsFdnSLIIM+4N0aY=;
	b=dqNR8LnC3qiVRGSk2hdRIiJ4GvHnWFNuRGuVqc0JRowr+2w5UlAujOjN/jXSJ0OaeU2g
	 03arDiI4uRrrT73/2U6oT/q5bX8p9Z9kR1OEhToy76K1Qv0RUC/nU8/E/NBPKzM4k/VVu
	 bzllUIy4RW6KpazThwRiULzdgbvjzM5YY+yrB4Zrn6STPzQ8+yl+EZVSOeGkBDBp+rxYY
	 c0cczQ6+wM3fBK6ow9ZVKx2trbKe4ZgPkWJNK3AdywSWkXgbYa7HyoZ0unF4c/C+2ptAb
	 43zysUSXfXvKPB4xBBI9zII+994liGW3fKz4UCDFBmvhdbfnwPPYON1IdjEhsRSJyIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2AbHxa8;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574F1606A32A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 07:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574F1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2AbHxa8
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso16014065e9.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 23:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097086; x=1798701886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbG7XnfDPRtDNKe85Pfz2OPSpqaRsFdnSLIIM+4N0aY=;
        b=m2AbHxa8SWOkrg7xwCInzTfk1lHnIK68/zp4GnhR0xkodanO0OSyjyBMFGGigCM0cW
         bfOv53oB4G6oj9wif7XuUb7WORDfTvGJrELNe44tKNZvnerCN2pWgAzY+fXh/lY3/Kfj
         Sw7u2JrQ85qlmlvJJV6J5r4gl1J1vau7FU9S/p60kl7S2rClRdxyMekZpwKgcIiPB4Cw
         PfobH8f/tImF/Fu8RhU05RoApd56jTa7TJHz9PpWTYAXDVeQ78wcFQm3Lw/S3i3NdafO
         R8AZmYlr2ehxXcDZOGp7pFgvrnhofnJgv9Zlbe0vtJHzsFMJFeVuP0OLhbZZGfsBdy0o
         7hlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097086; x=1798701886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbG7XnfDPRtDNKe85Pfz2OPSpqaRsFdnSLIIM+4N0aY=;
        b=uxgL8JeWd9DWo6NqI9oBGg+X5YV8Ia+/FKdO8lwCeX4T84mYHRuwHqAj7PyonlDq7j
         7Q0Ft1GZ49vbmmx38UocmKGk5SmBTt4SnVg8rxFUCB5vjceUS2CtQhs0IKWeTd8B2QXR
         zr44Nl7b+TR0CuxenfQ6iAC2foZJ/Vks+7dJ5PNEZY0Pp3a2MqfTsglUHLNtuaa8KuLv
         xJ/53pF3dsENqZbhbJ4IXFGrn/OUPIpW3eskUUKww5VXOe6LZulkYdy5QIsD1gQNz6Vj
         bXHcZCI4oCTdYoH9+XdpI8hDQMfHZ91zVgex1bnYJf+UVeslq5nj+5yP9rW+ke9ZwZ+S
         lO1w==
X-Forwarded-Encrypted: i=1; AL+hErHPZ9UShmP2p64tbe1jLQbWpIJcCddp9IvI+go5mU9cgSOLlNAeSjSgzeFEQ/+Th7FzwRY7BIkQzysbQsaT@vger.kernel.org
X-Gm-Message-State: AB4q+uGqzC+IOJbf1soQYFAWPOnXQMirCrD8hkBMfCThluVGZDfE+Uv3
	Wdf1yYLFQtEpvxIOGdVnFN2hh/M7jk4my5H//y/n1mABg18RsNAIY07j
X-Gm-Gg: AZFdTZdmQFiq89xL3pt7Fjp6AyxtSB9BJghsr3Km22rVcpVUnaGv5CE+rpfUQtl2I2+
	+lQoSwakPsUtKrPs3X2rqgILMOx2uyiqVHDtQPMQr+mQM0SiG9JQooXC0CO9KpEj//j+dhfTzD8
	Yaii69S7/BEIkervcyZf/wepJ8x2mB2GZWZZQBXqkru+ZNDYIxTOjhTfH96KMnocQyOivCVDOPS
	0bgmvsoUl6zwaLLZkpyanUov1WCogDe2p1ITGyzMQEOcyVAnrHuJi7TRXJMahp/kT+LKfN9Gvn4
	cXuM3TFUEoorQeyiXdRzZqZp3Dap7zVdDyURIUuu7L766rdIhYP8tZHG8O6iSwam5/c2sRMK+jH
	JFZGe5nxX0BbCcRIRYMZP5PuVDQtkF3VJeWzLYX4Ogeuyq/pKyUGyXr/5Hh6XF2e2/ySIzTcvDP
	4uIRxV4XSlTBVfr3hRSz67xWtL/kS49JSyJpH0booQgtTyTCSg3PddqmgKrMOYn3g3sbiVuyalG
	PVLnl958lMz07VxuyVB3LYc26qgSqHIXxZ0k7Qp9WgYWQLSHj5EpXTAdDUA8uwdemfRd5hR+sOH
	0vCY3Ck+yVZ5zflq6Rh34IMNSWqMXYw7hUPaDvJw8pXhrqUOJtCyKDaY
X-Received: by 2002:a05:600c:4e0c:b0:4bd:d38b:41fb with SMTP id 5b1f17b1804b1-4bdd38b448cmr132874535e9.30.1798097085626;
        Wed, 23 Dec 2026 23:24:45 -0800 (PST)
Received: from ubuntu-thinkpad-x1-carbon-6th.. ([105.235.133.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm410747495e9.14.2026.12.23.23.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:24:44 -0800 (PST)
From: Mohamed Lamine Karaoui <moharaka@gmail.com>
To: jack@suse.cz,
	brauner@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	W_Armin@gmx.de,
	HsuehBo@126.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mohamed Lamine Karaoui <moharaka@gmail.com>
Subject: [PATCH v2 3/3] fs/nls: make the get_utf16() types mirror put_utf16()
Date: Thu, 24 Dec 2026 08:24:35 +0100
Message-Id: <20261224072435.2834522-4-moharaka@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224072435.2834522-1-moharaka@gmail.com>
References: <20261224072435.2834522-1-moharaka@gmail.com>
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

put_utf16() takes a CPU-endian unsigned value and stores the
converted result through a wchar_t pointer. get_utf16() is its
counterpart, but takes an unsigned value and returns unsigned long,
although its input is always a wchar_t element and the result is a
single UTF-16 code unit.

Make get_utf16() take a wchar_t. For now, keep the unsigned long to
avoid being intrusive to the calling function, which uses an unsigned
long. A proper fix would be to make the underlying function use a uint32_t.

Signed-off-by: Mohamed Lamine Karaoui <moharaka@gmail.com>
---
 fs/nls/nls_base.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nls/nls_base.c b/fs/nls/nls_base.c
index e1b013df6ab6..3fc40ad0ded4 100644
--- a/fs/nls/nls_base.c
+++ b/fs/nls/nls_base.c
@@ -174,7 +174,7 @@ int utf8s_to_utf16s(const u8 *s, int inlen, enum utf16_endian endian,
 }
 EXPORT_SYMBOL(utf8s_to_utf16s);
 
-static inline unsigned long get_utf16(unsigned c, enum utf16_endian endian)
+static inline unsigned long get_utf16(wchar_t c, enum utf16_endian endian)
 {
 	switch (endian) {
 	default:
-- 
2.34.1

