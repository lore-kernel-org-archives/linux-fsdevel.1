Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097083;
	b=A6MSM0PnQ175DRe+RIdOJTCck65mln5Kq1jQ7jXCJhCBQnFspdWIF4Jpad8SDGlU1Ixq
	 0eyKzs/iJ5npnamWpcm7zIjbkA1v4p1hzTsBQ+ou0YFD2RU/8uNUJBQXz3fYF8c0MmsPQ
	 PPKTUNTVb0nLJ1wz+TJRAeXce99vkE/5IxQEtHfRT5sboU7G0WvQAph9dRIZoRtInFy5e
	 WTgTSIJWoOW/8p6o5coFRZXCDLEcoJW/8sQaxji/kASKZoJZCBLtcGghQml4cZfoQVFlz
	 8fE5SrNYdB+ohcDbOojFrH0wpSl+ZvYum7/1/YUGvgfNx6bRSMeLqSsW/ihapxXDfKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oX0tRm+OO2nxM5wxIrjaL4WNxreV+obz/mGj1tglrfo=;
	b=Btvf1lFHvb/m9GxLqyUNdmLDsmNu4WYldQRMriyYe7mhGrpdVVUhw9T1C7ybgUKHvxgg
	 KOWbgrVcD3UHXvZKhdy1Axrmw+w8hs83J3YGacJRN2gYTsMy5S+Ejv79YW8cpXDe8q9td
	 eeBWvS7pLesyvE8hLS+NstPJSKG0OH3NeIPk2f19s6UEOtFbTYUG3my3IR0GR2xpqoBuX
	 YFUf8VvEvkeVdbsZxcZfYIsqc5PRv0LnKev4heTYtu5QsOH6Q+ArimxY7j/TpbYNomJFA
	 2VD64TCMzYuS5Da1K/YVeYCQWcHXmyqDrpZtJ0KES+ib6cFu7/VXynixGAOUPSrCKCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mg3C+gBE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F2C606A33A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 07:24:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F2C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mg3C+gBE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so16348575e9.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 23:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097082; x=1798701882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oX0tRm+OO2nxM5wxIrjaL4WNxreV+obz/mGj1tglrfo=;
        b=Mg3C+gBE4ow9fi0NMJ1yDc+phkNfkqfTXxw83b30Zldq4XcU0F0yye8oOzA3XUVGA0
         hr+y6NWlPvdoqCqLO9laSnRwNhUAEhXKAmdedgpkZ9H01k2WuPysh7YYP7/gv3lIKTB9
         Pep/WA7GNzdqK9OPcmYqEHMDYeoFcATrVIazv0QmyEERS4jIhXLMvl8paT79X0I4MsvA
         SR2h4+Paq8K9ao4m91GoKZDSkMbfBABIpKh77x2JoCXDalbJiSxS5XvncTVvwWyveydu
         AMyI8+UHGX6v41+Igru7j3VZfEQm8B0x5OFwUYGGdsJvsKrxZ+VkvBejy0JFB1zz+HDd
         ndiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097082; x=1798701882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oX0tRm+OO2nxM5wxIrjaL4WNxreV+obz/mGj1tglrfo=;
        b=N+tDVRgfE9A5fA6T5u9/1IDIahZpcn3JJH6NJH3/W3P3d3G/eHxKOj3on+l9ugwhDf
         08V3DfzwvwHAc+xzgfsHBlN8xTIEp0P9spIlXi5wTq1xbeJwesMOpq0Xu8XR2lIHzuZK
         gDome4IOSUy5Ui1SO22umo4RZR8CCxYncXH6CHOo3vXpdmqJPWQ2nBvMe6CkiSg1C0/G
         hAZnqq58Ylscv0hwEnbMm0NVf5PjKLpj3q4QlrFageLFOT7cNbr4IyqvU5mlAPoMJM2P
         Rwogd4cmSiqK/lRLvSuJwaDCf+23dHjH75blmY/xsB+Qh67eownVdIO9jmsO2uboJ55+
         uAQA==
X-Forwarded-Encrypted: i=1; AL+hErFGS2gyd66Wf1x8UNI+nUtNdQlEGn5kXrhD7L7CNY8lqbOiECRX5mi1kMnp/TLuJjStGVsvBMTna9jA4dev@vger.kernel.org
X-Gm-Message-State: AB4q+uHi8GHVcBpu57Dg8HxFXqBtr/ep0vdXf5RHEjXazDK26dZyWukU
	wVE5ZlJQzoyiwWmnXShzXl0+/2pd2XL6de+bl+kGdGwO/ete/LFa8l7t
X-Gm-Gg: AZFdTZeCYm/af6s/zU59T9E+mkTID56SLCV0LAE9lLkQ6WB2KRe4CAkyDmsWbcg756O
	DMyJR4ghuUGfYZRxKa35k0RqVRl15xuBwwfX8JYUl2MTRfbQTBI0CpQALNcyE156FLxTQ+YQRg4
	49pNEHFmXkl8QSmQ01ndRkfBwVu4298HFx2TvYF23VOI51oJ+JzdvcMDGdPp/aq8+oDKrKAgRUy
	XSQzeSyBtWta0zniysGoaZSx3Bi3Rt9X9Fw6kC4/PFQSBW61wnPDSnVHpa5uyCGV0dmeB6AkTAh
	zcwB0UyWzIdoquwHr56Vd1Mx1vUmysXAAC4zDJer2WQ+Zul0cm7ARNt2kPobYZ3JAaVNfcE768v
	DXxnKBGmYAM7ppifu/IeQmzxQS7FytDJb5eQyyhBhkazR9kraNb98/8Rl3kydesNbpkP4a4Y90s
	NqoKGk5bpsMf5cBTDbZhMk4p8f5JfhNYzGyRUPzsIWKoK2XMPc93OGYwK5NgWtJejf3oLSqhKal
	FIfMOfFGRqMsSRlGzj4BlYaLg8/XJYhVt5FFgeawnLU4I/W8PDS+3OyQYvZEmOMGavGSoLeYT7S
	ov8jCZ8i7QnlD1mLta95LaHlKdNCuh+sFOQPQgpNarbmb7aMQ9CteSRI
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr145494015e9.24.1798097081823;
        Wed, 23 Dec 2026 23:24:41 -0800 (PST)
Received: from ubuntu-thinkpad-x1-carbon-6th.. ([105.235.133.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm410747495e9.14.2026.12.23.23.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:24:41 -0800 (PST)
From: Mohamed Lamine Karaoui <moharaka@gmail.com>
To: jack@suse.cz,
	brauner@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	W_Armin@gmx.de,
	HsuehBo@126.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mohamed Lamine Karaoui <moharaka@gmail.com>
Subject: [PATCH v2 1/3] fs/nls: use the unprefixed byteorder helpers in the UTF-16 helpers
Date: Thu, 24 Dec 2026 08:24:33 +0100
Message-Id: <20261224072435.2834522-2-moharaka@gmail.com>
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

put_utf16() and get_utf16() use the double-underscore variants
__cpu_to_le16(), __cpu_to_be16(), __le16_to_cpu() and __be16_to_cpu().
Those are the low-level names; in-kernel code normally uses
cpu_to_le16(), cpu_to_be16(), le16_to_cpu() and be16_to_cpu().

Switch to the unprefixed forms. No functional change.

Signed-off-by: Mohamed Lamine Karaoui <moharaka@gmail.com>
---
 fs/nls/nls_base.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/nls/nls_base.c b/fs/nls/nls_base.c
index a5c3a9f1b8dc..2fb3f37a8a89 100644
--- a/fs/nls/nls_base.c
+++ b/fs/nls/nls_base.c
@@ -124,10 +124,10 @@ static inline void put_utf16(wchar_t *s, unsigned c, enum utf16_endian endian)
 		*s = (wchar_t) c;
 		break;
 	case UTF16_LITTLE_ENDIAN:
-		*s = __cpu_to_le16(c);
+		*s = cpu_to_le16(c);
 		break;
 	case UTF16_BIG_ENDIAN:
-		*s = __cpu_to_be16(c);
+		*s = cpu_to_be16(c);
 		break;
 	}
 }
@@ -180,9 +180,9 @@ static inline unsigned long get_utf16(unsigned c, enum utf16_endian endian)
 	default:
 		return c;
 	case UTF16_LITTLE_ENDIAN:
-		return __le16_to_cpu(c);
+		return le16_to_cpu(c);
 	case UTF16_BIG_ENDIAN:
-		return __be16_to_cpu(c);
+		return be16_to_cpu(c);
 	}
 }
 
-- 
2.34.1

