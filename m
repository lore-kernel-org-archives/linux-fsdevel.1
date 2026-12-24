Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097081;
	b=q+o9pe39CUMuelfgyJhwnWKRbkcRwChT1kZpGcM5RVy1b5ae+VRWQnXpcwaajwhquMa9
	 LybbKmicRFHNgHuV+nZbX7eyH1/k8HsPUCo9He2RAQV3RJ97iDw9twN5rLTfnESSOCSAj
	 cMU6+TYXlcBQrgeGQXjzqf1CmSl8LEXYVxbl6znBjOv9EKEfE9xhw2G8m+8V/tZip/Xty
	 VTzQLtl4s3lhityC2qLAkGkfEyG0ldc9FYVWAOqHvRuJlW/xD4Z6DSGgy3X6bKR22l2HA
	 dotrB1P2StTLGvUgYhFOM2uOHaznEYGmDhhEGtf6upumVRaj0DeEyEEQcdNSVHgpAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z1U7gZcnQvCzDuGus3bPmxTvVAl5E6FZ0FK2Is+Ekpg=;
	b=Sxz89+i5n8LKeS8KvKa9Zh8HnvPaKtc2XGylD2NFiEcmQ40ALppiS4IOVo7d6MLKElre
	 FgMRTcmV3kxnNoXH5qbVSZyw9J+vUASchp83xxXKEW2UqvCdC2XqAYuoohB8/fbUoJG3o
	 ASjZDHipMBJbs2dFjPKhLaB4+71GQ+Ra4+6wcvUhgCauDv0xR6J2Janu/9v+7+41n8MDg
	 oigqIl47ZcKmLKeF5ZPWLHkwTwH0rGqgxWKScY3HC1aolhV8uMF+CN3nFT5m4VfIFBKF/
	 B8Gl0Qqxa3Ds931vuM3Y2SXg9q9Pm99Clb/+3GJJeesWOe29C9HnB4LZbDakYHKRzaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxgVPXUO;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86ABD606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 07:24:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86ABD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxgVPXUO
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so17827855e9.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 23:24:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097080; x=1798701880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z1U7gZcnQvCzDuGus3bPmxTvVAl5E6FZ0FK2Is+Ekpg=;
        b=RxgVPXUOqaZzusROOOfd0jLYdM2PbUo3SZToXMiKLErtRrsW8FRjMle6h1GK7ER2E2
         XyCZd3lbD5/OgY5CA91lzLGPMIYvtz+MEOqiR/OxDbPjlUJN4LJlT7n4dyd6QSrG8gE/
         4ivKhGKIOow79EvFMqkbZx/2k0R7gghgtt5ba8Ko/QkDUoXjV1HQiyWsk1byENRMW5uI
         TpE/L1ms9+DfofG9odK2z2FZufmnugVbiRoNXmzwNQrPPgHeJz2xZEvoO4JMGl84uoMF
         MoHt2xU1GE3Uj9tjVIBejgxY/bNC9l1ep9+XKGmmB4g0HU3vnFYx3DmulxM5Lwpy0F1C
         0KRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097080; x=1798701880;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z1U7gZcnQvCzDuGus3bPmxTvVAl5E6FZ0FK2Is+Ekpg=;
        b=FfA98i0KxAZH3cmr3z9XhKeuAMdUr4Hr/zCfhvmVLRLaaJqIiUVwoESDJF/30i1q70
         e3alwwylc3TmyDJDy0iKkgZYjFPOCntwlNiM138h9bn4jvBWMN+SexkUd33wyhgvu+aC
         atuDUDMWviMaQNHp+Szgi5B+qLPFatp75Mles7qnHEl5WfeeQiSrcw5FMxuBcxXvvT4L
         A3eCYV8kGYc4rTBvXnCnyBqcwpO5Glq7sP3G/13v8nb4SRFXoKDQdRM4GqcsOqhY+KyV
         nkU+VB2kACdWT6Erx16t0CgcasS0XIsgOPz18rbZtOK13ZgZntRGhcYb6H1ULH2UGJY7
         HfqA==
X-Forwarded-Encrypted: i=1; AL+hErFcc4CTUoqOAaqevqvXHKpsehgVnTUuRNuTuBhL3YjHeRI05cmseoX28QlFh6A6tsM+pkGtk+9zg8BnaZf/@vger.kernel.org
X-Gm-Message-State: AB4q+uHotEoOQs1gf4aGMubFvDiLdYsIsXdEluRdFhwjMdXGTMZxPRtR
	wvXZkopQJ7DLCy+3nUTPIk7FiwmXHLOj35M4wDIqkaWU6/lGKHmYUBTj
X-Gm-Gg: AZFdTZf7HyQGoay/RrwERvQq4wluOsG/MWcQ9U1YE4/L7hqLy+IZS7Im5odExbGST97
	B23cinmPLQ7wz/HeRF69uAbcRvl5+2Jp+jIrq2PaNORiNwSmsnjFVibhMcGmGVOIMQZP0Rol0o+
	JVLB2Wxd/IiQk8YS6hnod8Sju+hDQKiunIr5Ox2/iuTthcLj/NqtZXAo0mq2z/oz4I4j2rPDn9E
	TRwwoCLC2ZsS7j8604d+cuGKKKrBZI4URzSA7d0RItem6fLnNZqqjaar57rkaT9VERUD4bOc1tD
	4NCX+Bb//s03biGzGd9be0EYxlY7Umz2WYW3DM11WHnVbGCkFcRp3OtTVfbFZpwgEvMp8agiqoD
	GI5G6bsITT0Xr9l2ziqAyB9oeip2pY8M2EXWJ6yutkzLDyJtLkblGx42bxbBZUTUtryFrAExsKg
	DBIi/WYcVdd2EjripsnBNaaEQHpNfnCGAyluE+05HDloN8G2T3S4h91S8aEXCk86NOUJLOigIrp
	OxUeRQLJJrNjEOcGIK7L97fqtXnGyWTz2ylpc25IlVv3zB1u89ipNOh1gUj+7FdtFtI+NozMVUd
	Hm3oePeWJX/zN767jHeespKf11dZ+Pc1oLLU0hNpJY4w8rMlWjQQY5oX
X-Received: by 2002:a05:600c:4e87:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bdcf8bffccmr141336995e9.33.1798097079673;
        Wed, 23 Dec 2026 23:24:39 -0800 (PST)
Received: from ubuntu-thinkpad-x1-carbon-6th.. ([105.235.133.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm410747495e9.14.2026.12.23.23.24.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:24:39 -0800 (PST)
From: Mohamed Lamine Karaoui <moharaka@gmail.com>
To: jack@suse.cz,
	brauner@kernel.org
Cc: andriy.shevchenko@linux.intel.com,
	W_Armin@gmx.de,
	HsuehBo@126.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mohamed Lamine Karaoui <moharaka@gmail.com>
Subject: [PATCH v2 0/3] fs/nls: clean up and annotate the UTF-16 helpers
Date: Thu, 24 Dec 2026 08:24:32 +0100
Message-Id: <20261224072435.2834522-1-moharaka@gmail.com>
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

This series cleans up put_utf16() and get_utf16() in fs/nls/nls_base.c.
It started as a single sparse annotation patch and was split up after
review of v1:

  https://lore.kernel.org/all/20261222134959.2148853-1-moharaka@gmail.com/

The review raised two points. First, why the double-underscore byteorder
macros are used; they date from when put_utf16() was introduced
(0720a06a7518) and the unprefixed forms are the usual in-kernel names.
Second, that get_utf16() takes an unsigned and returns unsigned long
while put_utf16() stores a wchar_t, so the two helpers are not
symmetric.

  1/3 switches to the unprefixed byteorder helpers
  2/3 adds the __force annotations that silence the remaining sparse
      warnings in both helpers
  3/3 makes the get_utf16() argument types mirror put_utf16()

Changes since v1:
  - split the change into three patches, as discussed in the v1 thread
  - use the unprefixed byteorder helpers (new)
  - annotate get_utf16() as well as put_utf16() (new)
  - make the get_utf16() types consistent (new)

Note that patch 2/3 overlaps with the get_utf16() annotation Hsueh Bo
posted earlier:

  https://lore.kernel.org/r/20251112083324.60209-1-HsuehBo@126.com

If that patch is applied first, I will drop the overlapping hunk and
rebase.

Tested with "make C=2 fs/nls/nls_base.o" after each patch; all patches 
produce identical object code.

Mohamed Lamine Karaoui (3):
  fs/nls: use the unprefixed byteorder helpers in the UTF-16 helpers
  fs/nls: annotate endianness conversions in the UTF-16 helpers
  fs/nls: make the get_utf16() types mirror put_utf16()

 fs/nls/nls_base.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

-- 
2.34.1

