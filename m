Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947406;
	b=njoaANz8rJLf34FLmUC8H4KDAvEZUpa4mIKvvv3qicd7/ON/OE2Gyvb/WeU3CUgrPQcT
	 V6NEgwAIAp9UiFcx1dxk9LPWfqTKCmUGJuyuhBFyC5yLxJrKt1DkOtw1nnGhDKJJJrVHG
	 IkRm0vn3urREZeETkXlAhod0NnB3x1HEtyXJYWx6p4Fztz3iY/SBV1VctGQi8o995s3yG
	 poaQc6yAJuQIyQNmLaGrtsin31jotJgAYRGDIWADwKpY3M9aQ4jvpNKzV7bTs62os1NPu
	 LSANwMOVFgg2l9HCtBvsx7QvCyg0ZdywllPY0tEPKLeQbcuoGe3GXyTbro0iYMW7iVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xgwBEbylDOwfR7ceCYipB+ruqoSTVwGs19PJY3XmHAI=;
	b=S4mB+HGpd4TiP/NeCvTuYGzEVDg6hpG4gfOtaePoKn81b4GXp5QJmYQLLBjOTChgsvV4
	 Z50us/zacpJvRq+Qfg7ZLWLgaxxie32grZniPAF6uTk8vcAkjFMFKVzkODghpJ4jPJP/z
	 GxFUs+ukGMnd/Il2/sWzEnoJ9b7lamd1DgnbK5bpeqtwPUvvCdIOFQ/LqVgksHgvvmGKq
	 bIV8ehsX1/tPZVt9EvN1/5mU+ef7kGAqqMS8viBRU16eyWxHtbPFITFv7NCK9KuuOwQJF
	 gYfRxIg7nL4Ap0/MvQQ/VBxYV66y7UC4ROT1s47tWcBHCPwUhviivNa+TAUdT6j1VVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vy7SclWB;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8CD606A333
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 13:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8CD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vy7SclWB
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso7857285e9.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 05:50:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947405; x=1798552205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xgwBEbylDOwfR7ceCYipB+ruqoSTVwGs19PJY3XmHAI=;
        b=Vy7SclWByx96b4Haynmq3NfCStwQFYIFxblV69s3Pk69NXG+sF/8ZyCUPA8Naat55+
         LZ7UMggPGY0apnCPx8QzrY9vHAbSsNOuWLE5yPdcYsQCIutV8it021BQ4EyeQdcagSkP
         DSYhUAvj3PNdY5pT7KvKYD25/QPIv5c042F9SBCIscwGyFaVFUMPhOcoMs4XKKf7tKI9
         11M2BO68Is2qLNnSnGMSXakiCZJUuMAxq9wV2nlX2Yal1yajj8vK9xvNbDAwvQILLYjo
         PRSWGbobepKVFe6hIU2cSuX/1RrYzWRzX6tQbK0YJwiChMSmR+8ddrGKo7KaiaMaioHy
         f1IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947405; x=1798552205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xgwBEbylDOwfR7ceCYipB+ruqoSTVwGs19PJY3XmHAI=;
        b=B9TFSps3TmOY2j4St5L6W7R8olyKCyLYH9S47Sl0510ZKIBiLPWZhDYLNrx5ez/gWZ
         8TdZG26KSCz2YcY2RhiwzwIrhP/8AOfvcZv2P8PnCA4Yl3avq2Ilig/KsIes3Waf5k49
         2x4uKxGheqMHLJeFu1/tSwaxJrN2sXLedhrkOCcWVNqGzMXFHQ3jtszfOSIlgAXgESbY
         OCCPB3+hgJYMm0+A2/NO+h5/w3E+DSiQiSmxuODCpxBoaVvEmHQW+UQ3NTYxJOoGSmyG
         QQyElS0hZnwM/l6L2wI4Kyg+jq2oFcSir7iAPoDgWPkXSJr8mWq/OsKqZaCtv1J8yIZC
         J1bA==
X-Forwarded-Encrypted: i=1; AL+hErHGPvxudWsQuNfnFcDRZyN9pWG5Wrq207xh2I2SNjaLXngJldyTgPfhZFyFk1Cgp/DVarR4MHXIcOBTmyBl@vger.kernel.org
X-Gm-Message-State: AB4q+uFb9nQ+r7nYcBJimyntgEH8J6sex2dq2Bi1mRwFycT0Idzuon0B
	uLY/GsjCGDHsG8s3vRGfcYKkHhctQ9nofFj301pB2K8iDIAYYfqr0m8GMgEmizHY
X-Gm-Gg: AZFdTZcnJI9nHkD6Dvi8sihQvFgMZ02WunIMUn7jg59HR8e+LqHyc2DJDq+zyfmyNuQ
	XBXuJFDOrE6wVzI3wKv6WWZHbxwZksH6kGhKXMwPeBNDVEqu7UAB81ENqW+k3pWQ4O4qulvaENH
	+cyZNxz2xx7+h2+Z1r3gjb3mjXIrE5xdYbKabdm4eZxcy1sMbV626x0mypCv905p1s9mpme+q/z
	rIoLVhEDOPF3lto48aLK27rBK/mA1qIutDZV+pFPmgd8HXyuDdCIyj8Vxhcv/aY+168LczPJ2xt
	mfl1TSF3kv40AimLJy+mQ8Bls75L7FJXH0tiZavXCVVzUWfYc8aJ82bnfNZBNzP+k20kWdLGBn0
	QSI9cPhieWNnQA+MzrBmPoV6jYj7fMRJqSqzVyMzJLC5daT/TVP/DDJTjCKHo/HFlQ6K4geGDrE
	tNlLjYEphJvSpboWXBY1O0AaPyc/ZsYD6AjZ17Uc29K+QZfrChGUIMGz8FUPTfJv7LGR2nnpBCf
	2qKo/ckbiCrmBlA+62Fe7BUSUoJxLWj45QO7/TblkpJf0VsKMFccP1UohTcmIJeBI+T5NjYAZdg
	OOwOqv4LzJ6Q90Z3Movrm3UknykR5soz3pu5pZ7lFzkmii9ObyvBlHdX6A==
X-Received: by 2002:a05:600c:3ba3:b0:4bd:af3c:990e with SMTP id 5b1f17b1804b1-4bdcf85ebc3mr39609595e9.4.1797947404659;
        Tue, 22 Dec 2026 05:50:04 -0800 (PST)
Received: from ubuntu-thinkpad-x1-carbon-6th.. ([105.235.133.119])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm24657762f8f.16.2026.12.22.05.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:50:03 -0800 (PST)
From: Mohamed Lamine Karaoui <moharaka@gmail.com>
To: jack@suse.cz,
	brauner@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	W_Armin@gmx.de,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mohamed Lamine Karaoui <moharaka@gmail.com>
Subject: [PATCH] fs/nls: annotate wchar_t stores in put_utf16()
Date: Tue, 22 Dec 2026 14:49:59 +0100
Message-Id: <20261222134959.2148853-1-moharaka@gmail.com>
X-Mailer: git-send-email 2.34.1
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

put_utf16() stores the result of __cpu_to_le16()/__cpu_to_be16()
into a wchar_t, which is a plain integer type, so sparse reports:

  fs/nls/nls_base.c:127:20: warning: incorrect type in assignment (different base types)
  fs/nls/nls_base.c:130:20: warning: incorrect type in assignment (different base types)

Add __force casts to document that the wire-endian value is
intentionally stored in a wchar_t. No functional change.

Signed-off-by: Mohamed Lamine Karaoui <moharaka@gmail.com>
---

This complements the get_utf16() annotation sent earlier:
https://lore.kernel.org/r/20251112083324.60209-1-HsuehBo@126.com

 fs/nls/nls_base.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nls/nls_base.c b/fs/nls/nls_base.c
index a5c3a9f1b8dc..29e3abaec0fc 100644
--- a/fs/nls/nls_base.c
+++ b/fs/nls/nls_base.c
@@ -124,10 +124,10 @@ static inline void put_utf16(wchar_t *s, unsigned c, enum utf16_endian endian)
 		*s = (wchar_t) c;
 		break;
 	case UTF16_LITTLE_ENDIAN:
-		*s = __cpu_to_le16(c);
+		*s = (__force wchar_t)__cpu_to_le16(c);
 		break;
 	case UTF16_BIG_ENDIAN:
-		*s = __cpu_to_be16(c);
+		*s = (__force wchar_t)__cpu_to_be16(c);
 		break;
 	}
 }
-- 
2.34.1

