Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097086;
	b=1pH7xyTV8G0gEbxsSPX+ZKlAnvGQK0Zok1Z6jrzYlQvps9PsqElvGpFAzVN7+j7MmShU
	 9/ujbreT+aIj0owmyk1QoTaV2iIp7swKx20UuSWZKZm/9qVw7TEZ07JCfNNlRUJO+qvE/
	 xxEadC1joik/+1qiPV+2BAzAjn4tagtyJPMHgXuq26xgVTFrfMRFP6uY5Y72X19PMZbNM
	 /L+raTIKGiiMiJWLDvCPbqRXjYTqjlyUrrXglbyN5WULoV1pe5dHknxyVRjo27tIdkV/3
	 jxrqcwTbCM5gycABbefqTSlCstX48nmE7lSChwM1rN9a0dzehCgS/JWxhDZ2Alwj9dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NGnwwhuODMNlQOuIPaZZNRZ8Td32s37Ht513H6xRD9c=;
	b=Ikp0JbLyIOHsqXNYNWwiwV5YhHx3LKynWCrtSy1AHp6lpfsipWhQ6pFUpRaGAwdtB2c8
	 r+Ac9ni57vncIZe9AorgL5y6eyi0Acvn6jj8yYA0+oSFQyhhKED9ewjgg87gjxWeQtPGs
	 AVIG8a+Y3Samsp4Ow07oCtVhOtHB9Ggy6Z5y57q1jXeLM0A10/rziaareVr/KfsNOWBlE
	 ltZdBpboxjgmJiNP2MbxWWa7TPqNiaaewk3QUPOkkK4+1zA1f7Q6Xif1l78qqJO5UZMe+
	 wLHNnRsnxtbjXKWuvqXZ+plrLv8MkjBQW4yr076r92mqdavjyOhkUgvRRGbxnpE7Mig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zc299UYR;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37F7606A683
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 07:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37F7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zc299UYR
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so19013815e9.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 23:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097084; x=1798701884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGnwwhuODMNlQOuIPaZZNRZ8Td32s37Ht513H6xRD9c=;
        b=Zc299UYRqoBzYarF4rXjs2BHHmxQcoe89fm2AaWe5JH0kaHsqn5Ed8HkELlIN7Itiq
         +K42KiuDfDy3Jm+1UzinyhfJCfJWboXqAAxGL6F1s1IN4Ul5+x4uo3a9oOJBrb8c0gKw
         gTLNuGQ8c4j1AlJ2jbgx5s91AyVuzFx19ijrmXc/uCH+7097kwdEzdkY0BJgBxxd/bti
         nb5kqtPQfjonEk0/4uQtae4rMJsvEte2G+uccpFQHc2F+DTJ0aE15aWzb56X9MbuL2e4
         IL1rAr/Lxzi1Cg9MHaTbaaGkGuF9Dk5nn8AdKQnoJTUETiwqP+Pj3zQ2HxiM6aE05CFS
         7Klg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097084; x=1798701884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGnwwhuODMNlQOuIPaZZNRZ8Td32s37Ht513H6xRD9c=;
        b=tBIvTEnfdiX/BQHKimVMtULapzUEviTvcjqgFut/5VTZEVkBHqvd4B2KWtQrV85iEy
         YKiQUZHs44VFUZRTQS3CR9+t0UsO+PbmJTY8pG1DObcD6n+GRt9sXU8mB57dfBL4u5Of
         hOjiD1IBgLgkHV76Ja5iyS1ys7XyKdXtCgdeNW59/+b/f+vL4g9Ez19R6PaMf4qVP0hp
         GiKkLdbOP3V+roHD+mAopGT2H9UIik02FcR+76ZfT+p+MGBNo9Y9WP2V7U/sUi8kXWZl
         L3y9d/r03BXKnL/y43GBXcJKRVDj0n2k4fSN+U2A6fxAyWktMuUQHbnvet+MViRx+6M1
         owrA==
X-Forwarded-Encrypted: i=1; AL+hErFF6ZLh7tCEfEHB+CoednKdpu7GoT+TSSwea8tNuNIM5m99F7NqoKHpdEoWq4IwGsuCj+0ke1MUrg/UBcmX@vger.kernel.org
X-Gm-Message-State: AB4q+uGDc5CwpDcxXrieGbn4N5wtbqsxHFTk0SpkLUdfG9tvRjzFUYwG
	hMW3kATC8Tyy0yYt0UpA8Pf3Q9JkisO1ktuMHjHzDuUGYbKDQ3s9FY0y
X-Gm-Gg: AZFdTZeomZ4GxJP8pKB3Hp9mSYVayxwvhXQ+XC+UVCFiCNM9JnvvZUaaM4TICpWXWuN
	H3Aj/ABa+pZ6IShp9G+AFziILK7UOwrvuaVHP/YoGJadJ4cBlQ82+lZ2qhN3AqUb7WIzMxaPtzZ
	T2EDQ0C8L669S+1wByj3+5DjY7ByRFSCiwT4EAU/RC3SnqQsZP8XHHDVtWGMaQucO1gOOeCAVBQ
	/ASVrw9Lk9Or4u2aYM/hbarLg2VnljT42VazJLwfarhuGK8T7J8FWtS4PAS0454o5yj814U5PFk
	0asUoYO3AJEjNVe1D9L7la5c50+Ig1kl3Lc2s+WVKHpgxSCSSaLXJVDvs331MKY/dfpSBnX2UXV
	KN5R16g5//Bs9RfiHEnD2waha/+jhaAju2E2c1pg9jzjPg1Sn18qJIHI0JXvkSKroIjSzWefFGQ
	LfGjardhE3ucC53Tnnlvu7kDXxVigTLoovyl3Kubzzgy9w2z1qDatN0nqD3ChUg3fVJj9sPnt8Z
	/ZP/lbLzL1XPYE7EOx4LvNr16akK1FQ2WZ5GrSUegesIkzNdEXs1n8mLo3agJL/V/JKabSxxAkW
	0SRPRsm9zSHb7jpgj55ONVXvguPB/gE6PM5Kois+Tq2oxoFqA58WYbD3
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr140368915e9.5.1798097083937;
        Wed, 23 Dec 2026 23:24:43 -0800 (PST)
Received: from ubuntu-thinkpad-x1-carbon-6th.. ([105.235.133.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm410747495e9.14.2026.12.23.23.24.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:24:42 -0800 (PST)
From: Mohamed Lamine Karaoui <moharaka@gmail.com>
To: jack@suse.cz,
	brauner@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	W_Armin@gmx.de,
	HsuehBo@126.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mohamed Lamine Karaoui <moharaka@gmail.com>
Subject: [PATCH v2 2/3] fs/nls: annotate endianness conversions in the UTF-16 helpers
Date: Thu, 24 Dec 2026 08:24:34 +0100
Message-Id: <20261224072435.2834522-3-moharaka@gmail.com>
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

put_utf16() and get_utf16() convert between CPU-endian values and
wchar_t units holding little- or big-endian UTF-16 data. wchar_t and
the unsigned argument are plain integer types, so sparse reports:

  fs/nls/nls_base.c:127:20: warning: incorrect type in assignment (different base types)
  fs/nls/nls_base.c:130:20: warning: incorrect type in assignment (different base types)
  fs/nls/nls_base.c:183:24: warning: cast to restricted __le16
  fs/nls/nls_base.c:185:24: warning: cast to restricted __be16

Add __force casts to document that the wire-endian value is
intentionally stored in, or read from, a wchar_t. No functional
change.

Signed-off-by: Mohamed Lamine Karaoui <moharaka@gmail.com>
---
 fs/nls/nls_base.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/nls/nls_base.c b/fs/nls/nls_base.c
index 2fb3f37a8a89..e1b013df6ab6 100644
--- a/fs/nls/nls_base.c
+++ b/fs/nls/nls_base.c
@@ -124,10 +124,10 @@ static inline void put_utf16(wchar_t *s, unsigned c, enum utf16_endian endian)
 		*s = (wchar_t) c;
 		break;
 	case UTF16_LITTLE_ENDIAN:
-		*s = cpu_to_le16(c);
+		*s = (__force wchar_t)cpu_to_le16(c);
 		break;
 	case UTF16_BIG_ENDIAN:
-		*s = cpu_to_be16(c);
+		*s = (__force wchar_t)cpu_to_be16(c);
 		break;
 	}
 }
@@ -180,9 +180,9 @@ static inline unsigned long get_utf16(unsigned c, enum utf16_endian endian)
 	default:
 		return c;
 	case UTF16_LITTLE_ENDIAN:
-		return le16_to_cpu(c);
+		return le16_to_cpu((__force __le16)c);
 	case UTF16_BIG_ENDIAN:
-		return be16_to_cpu(c);
+		return be16_to_cpu((__force __be16)c);
 	}
 }
 
-- 
2.34.1

